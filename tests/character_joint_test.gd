extends SceneTree

const CHARACTER_SCENE: PackedScene = preload("res://scenes/character.tscn")


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	var character := CHARACTER_SCENE.instantiate() as CharacterBody3D
	root.add_child(character)
	await process_frame
	character.set_physics_process(false)

	var visual := character.get_node("Visual") as Node3D
	var pelvis := visual.get_node("Pelvis") as Node3D
	var shoulder_l := visual.get_node("Pelvis/Torso/ShoulderL") as Node3D
	var shoulder_r := visual.get_node("Pelvis/Torso/ShoulderR") as Node3D
	var elbow_l := visual.get_node("Pelvis/Torso/ShoulderL/ElbowL") as Node3D
	var elbow_r := visual.get_node("Pelvis/Torso/ShoulderR/ElbowR") as Node3D
	var hand_l := elbow_l.get_node("Hand") as Node3D
	var hand_r := elbow_r.get_node("Hand") as Node3D
	var torso := visual.get_node("Pelvis/Torso") as Node3D
	var upper_l := visual.get_node("Pelvis/HipL/UpperLegL") as Node3D
	var upper_r := visual.get_node("Pelvis/HipR/UpperLegR") as Node3D
	var knee_l := visual.get_node("Pelvis/HipL/UpperLegL/KneeL") as Node3D
	var knee_r := visual.get_node("Pelvis/HipR/UpperLegR/KneeR") as Node3D
	var foot_l := visual.get_node("Pelvis/HipL/UpperLegL/KneeL/FootL") as Node3D
	var pelvis_mesh := visual.get_node("Pelvis/PelvisMesh") as MeshInstance3D
	var chest_mesh := visual.get_node("Pelvis/Torso/TorsoMesh") as MeshInstance3D
	var waist_mesh := visual.get_node("Pelvis/Torso/WaistMesh") as MeshInstance3D
	var face_mesh := visual.get_node("Pelvis/Torso/Head/Face") as MeshInstance3D
	var hair_tuft_l := visual.get_node("Pelvis/Torso/Head/HairTuftL") as MeshInstance3D
	var arm_mesh_l := visual.get_node("Pelvis/Torso/ShoulderL/UpperArmL") as MeshInstance3D
	var thigh_mesh_l := visual.get_node("Pelvis/HipL/UpperLegL/UpperLegMesh") as MeshInstance3D
	var calf_mesh_l := visual.get_node("Pelvis/HipL/UpperLegL/KneeL/LowerLegL") as MeshInstance3D
	var boot_mesh_l := visual.get_node("Pelvis/HipL/UpperLegL/KneeL/FootL/BootUpperL") as MeshInstance3D
	var gas_tank_l := visual.get_node("Pelvis/GasTankL") as MeshInstance3D
	var utility_pod_l := visual.get_node("Pelvis/HipL/UpperLegL/UtilityPodL") as MeshInstance3D

	_expect(pelvis_mesh.mesh is CylinderMesh, "Pelvis must be a distinct tapered hip form")
	_expect(chest_mesh.mesh is CylinderMesh and waist_mesh.mesh is CylinderMesh,
		"Chest and waist must be separate tapered torso sections")
	var chest_shape := chest_mesh.mesh as CylinderMesh
	_expect(chest_shape.top_radius > chest_shape.bottom_radius,
		"Chest must taper from broader shoulders toward the waist")
	_expect(face_mesh.mesh is SphereMesh and hair_tuft_l.mesh is SphereMesh,
		"Head and hair tufts must use separate human-like primitive forms")
	_expect(arm_mesh_l.mesh is CylinderMesh and thigh_mesh_l.mesh is CylinderMesh
		and calf_mesh_l.mesh is CylinderMesh,
		"Arms, thighs, and calves must use tapered segments")
	var thigh_shape := thigh_mesh_l.mesh as CylinderMesh
	var calf_shape := calf_mesh_l.mesh as CylinderMesh
	_expect(thigh_shape.top_radius > thigh_shape.bottom_radius
		and calf_shape.top_radius > calf_shape.bottom_radius,
		"White trouser legs must taper toward the knees and ankles")
	_expect(boot_mesh_l.mesh is CylinderMesh, "Boot upper must be distinct from the foot")
	_expect(gas_tank_l.mesh is CylinderMesh and utility_pod_l.mesh is BoxMesh,
		"ODM gas canister and thigh pod must remain compact and mounted")
	_expect(absf(shoulder_l.position.x) > 0.20 and absf(upper_l.get_parent().position.x) > 0.10,
		"Shoulders and hips must retain anatomical pivot spacing")

	var viewport_size := character.get_viewport().get_visible_rect().size
	var joystick_center: Vector2 = character.call("_joystick_center", viewport_size)
	character.call("_update_joystick", joystick_center + Vector2(36.0 * 0.449, 0.0), viewport_size)
	_expect(character.call("get_movement_mode") == "WALK", "Joystick below 45% must select WALK")
	character.call("_update_joystick", joystick_center + Vector2(36.0 * 0.451, 0.0), viewport_size)
	_expect(character.call("get_movement_mode") == "RUN", "Joystick at or above 45% must select RUN")
	character.call("_update_joystick", joystick_center + Vector2(36.0, 0.0), viewport_size)
	var full_joystick: Vector2 = character.call("get_joystick_direction")
	_expect(is_equal_approx(full_joystick.length(), 1.0), "Joystick outer ring must normalize to full magnitude 1.0")
	character.call("_update_joystick", joystick_center, viewport_size)

	# The cadet's local forward axis is +Z and follows the CharacterBody yaw.
	character.rotation.y = 0.0
	_expect(visual.global_basis.z.normalized().dot(Vector3(0, 0, 1)) > 0.99,
		"Visual must face +Z at zero body yaw")
	character.rotation.y = PI * 0.5
	_expect(visual.global_basis.z.normalized().dot(Vector3.RIGHT) > 0.99,
		"Visual +Z must rotate with the movement-facing body yaw")
	character.rotation.y = 0.0

	visual.call("set_motion_state", 0.0, false, false)
	for _frame in range(8):
		await physics_frame
	var idle_leg_max: float = maxf(absf(upper_l.rotation.x), absf(upper_r.rotation.x))
	var idle_knee_max: float = maxf(absf(knee_l.rotation.x), absf(knee_r.rotation.x))
	_expect(idle_leg_max < 0.025, "Idle upper legs must stay planted")
	_expect(idle_knee_max < 0.025, "Idle knees must stay planted")
	_expect(visual.rotation.length() < 0.01, "Visual root must not wobble in idle")
	var neutral_foot_z := visual.to_local(foot_l.global_position).z

	# Walk must remain a distinct, small gait.
	visual.call("set_motion_state", 1.0, false, false)
	var walk_peak := 0.0
	for _frame in range(36):
		await physics_frame
		walk_peak = maxf(walk_peak, maxf(absf(upper_l.rotation.x), absf(upper_r.rotation.x)))
	_expect(walk_peak > 0.15 and walk_peak < 0.50, "Walk stride must be visibly smaller than run")

	# Running checks both the leg travel direction and joint hinge directions.
	visual.call("set_motion_state", 1.0, true, false)
	var run_peak := 0.0
	var max_knee_angle := 0.0
	var max_pelvis_bob := 0.0
	var forward_foot_seen := false
	var backward_knee_bend_seen := false
	var opposite_arm_phase_seen := false
	var elbows_fold_forward := false
	for _frame in range(60):
		await physics_frame
		run_peak = maxf(run_peak, maxf(absf(upper_l.rotation.x), absf(upper_r.rotation.x)))
		max_knee_angle = maxf(max_knee_angle, maxf(absf(knee_l.rotation.x), absf(knee_r.rotation.x)))
		max_pelvis_bob = maxf(max_pelvis_bob, absf(pelvis.position.y - 0.99))
		var foot_z := visual.to_local(foot_l.global_position).z
		if upper_l.rotation.x < -0.25 and foot_z > neutral_foot_z + 0.06:
			forward_foot_seen = true
		var shin_direction := knee_l.basis * Vector3(0.0, -0.4, 0.0)
		if knee_l.rotation.x > 0.20 and shin_direction.z < -0.03:
			backward_knee_bend_seen = true
		if absf(upper_l.rotation.x) > 0.25 and absf(shoulder_l.rotation.x) > 0.15:
			if upper_l.rotation.x * shoulder_l.rotation.x < 0.0:
				opposite_arm_phase_seen = true
		var forearm_forward := visual.global_basis.inverse() * (hand_l.global_position - elbow_l.global_position)
		if elbow_l.rotation.x < -0.20 and forearm_forward.z > 0.03:
			elbows_fold_forward = true
		_expect(visual.rotation.length() < 0.01, "Visual root rotation must remain zero during run")
	_expect(run_peak > walk_peak * 1.5, "Run stride must exceed walk stride by a clear margin")
	_expect(forward_foot_seen, "Forward upper-leg swing must move the foot toward local +Z")
	_expect(backward_knee_bend_seen, "Knee must fold the shin backward toward local -Z")
	_expect(opposite_arm_phase_seen, "Each shoulder must swing opposite its same-side upper leg")
	_expect(elbows_fold_forward, "Run elbows must fold forward, not backward")
	_expect(max_knee_angle > 0.25, "Running lower-leg knees must bend")
	_expect(max_pelvis_bob > 0.05, "Running gait must produce a visible pelvis bob")
	_expect(torso.rotation.x > 0.08, "Running torso must lean forward toward local +Z")

	visual.call("set_motion_state", 0.0, false, true)
	for _frame in range(4):
		await physics_frame
	_expect(upper_l.rotation.x < 0.0 and upper_r.rotation.x < 0.0,
		"Jump pose must tuck thighs forward")
	_expect(knee_l.rotation.x > 0.2 and knee_r.rotation.x > 0.2,
		"Jump pose must tuck both knees backward under the thighs")
	_expect(shoulder_l.rotation.x < 0.0 and shoulder_r.rotation.x < 0.0,
		"Jump arms must raise and reach forward")
	_expect(elbow_l.rotation.x < 0.0 and elbow_r.rotation.x < 0.0,
		"Jump elbows must not fold backward")
	_expect(visual.rotation.length() < 0.01, "Jump pose must not rotate the Visual root")

	if _failures == 0:
		print("CHARACTER_JOINT_TEST_OK")
		quit(0)
	else:
		push_error("CHARACTER_JOINT_TEST_FAILED: %d assertion(s)" % _failures)
		quit(1)


var _failures: int = 0


func _expect(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		push_error(message)
