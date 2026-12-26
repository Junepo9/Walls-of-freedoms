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
	var upper_l := visual.get_node("Pelvis/HipL/UpperLegL") as Node3D
	var upper_r := visual.get_node("Pelvis/HipR/UpperLegR") as Node3D
	var knee_l := visual.get_node("Pelvis/HipL/UpperLegL/KneeL") as Node3D
	var knee_r := visual.get_node("Pelvis/HipR/UpperLegR/KneeR") as Node3D

	visual.call("set_motion_state", 0.0, false, false)
	for _frame in range(8):
		await physics_frame
	var idle_leg_max: float = maxf(absf(upper_l.rotation.x), absf(upper_r.rotation.x))
	var idle_knee_max: float = maxf(absf(knee_l.rotation.x), absf(knee_r.rotation.x))
	_expect(idle_leg_max < 0.025, "Idle upper legs must stay planted")
	_expect(idle_knee_max < 0.025, "Idle knees must stay planted")
	_expect(visual.rotation.length() < 0.01, "Visual root must not wobble in idle")

	visual.call("set_motion_state", 1.0, true, false)
	var max_leg_angle := 0.0
	var max_knee_angle := 0.0
	var max_pelvis_bob := 0.0
	var opposite_phase_seen := false
	for _frame in range(48):
		await physics_frame
		max_leg_angle = maxf(max_leg_angle, maxf(absf(upper_l.rotation.x), absf(upper_r.rotation.x)))
		max_knee_angle = maxf(max_knee_angle, maxf(absf(knee_l.rotation.x), absf(knee_r.rotation.x)))
		max_pelvis_bob = maxf(max_pelvis_bob, absf(pelvis.position.y - 0.99))
		if absf(upper_l.rotation.x) > 0.25 and absf(upper_r.rotation.x) > 0.25 and upper_l.rotation.x * upper_r.rotation.x < 0.0:
			opposite_phase_seen = true
		_expect(visual.rotation.length() < 0.01, "Visual root rotation must remain zero during run")
	_expect(max_leg_angle > 0.55, "Running upper-leg pivots must have a strong stride")
	_expect(opposite_phase_seen, "Running upper legs must swing with opposite signs")
	_expect(max_knee_angle > 0.25, "Running lower-leg knees must bend")
	_expect(max_pelvis_bob > 0.05, "Running gait must produce a visible pelvis bob")

	visual.call("set_motion_state", 0.0, false, true)
	for _frame in range(4):
		await physics_frame
	_expect(knee_l.rotation.x > 0.2 and knee_r.rotation.x > 0.2, "Jump pose must tuck both knees")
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
