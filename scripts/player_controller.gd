extends CharacterBody3D
@export var walk_speed: float = 3.0
@export var run_speed: float = 8.0
@export var jump_velocity: float = 5.2
@export var gravity_strength: float = 18.0
@export var acceleration: float = 20.0
@export var orbit_sensitivity: float = 0.0042
@export var run_threshold: float = 0.48

var _camera_pivot: Node3D
var _spring_arm: SpringArm3D
var _follow_camera: Camera3D
var _camera_yaw: float = 0.0
var _camera_pitch: float = -0.18
var _joystick_direction: Vector2 = Vector2.ZERO
var _joystick_finger: int = -1
var _orbit_finger: int = -1
var _mouse_orbit: bool = false
var _mouse_joystick: bool = false
var _jump_requested: bool = false
var _visual: Node3D
var _is_running: bool = false
var _sprint_enabled: bool = false
var _camera_debug_timer: float = 0.0

func _ready() -> void:
	_visual = get_node("Visual") as Node3D

func configure_camera(pivot: Node3D) -> void:
	_camera_pivot = pivot
	_spring_arm = pivot.get_node("SpringArm3D") as SpringArm3D
	_follow_camera = _spring_arm.get_node("FollowCamera") as Camera3D
	_spring_arm.add_excluded_object(get_rid())

func request_jump() -> void:
	_jump_requested = true

func set_sprint_enabled(enabled: bool) -> void:
	_sprint_enabled = enabled

func get_joystick_direction() -> Vector2:
	return _joystick_direction

func get_movement_mode() -> String:
	return "RUN" if _is_run_requested() else "WALK"

func get_selected_move_speed() -> float:
	return run_speed if _is_run_requested() else walk_speed

func _is_run_requested() -> bool:
	return _sprint_enabled or _joystick_direction.length() >= run_threshold or Input.is_key_pressed(KEY_SHIFT)

func _input(event: InputEvent) -> void:
	var viewport_size := get_viewport().get_visible_rect().size
	var jump_area := Rect2(Vector2(viewport_size.x - 192.0, viewport_size.y - 132.0), Vector2(192.0, 132.0))
	var sprint_area := Rect2(Vector2(viewport_size.x - 350.0, viewport_size.y - 132.0), Vector2(158.0, 132.0))
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			if jump_area.has_point(touch.position) or sprint_area.has_point(touch.position):
				return
			if touch.position.x < viewport_size.x * 0.47 and touch.position.y > viewport_size.y * 0.52 and touch.position.distance_to(_joystick_center(viewport_size)) < 180.0:
				_joystick_finger = touch.index
				_update_joystick(touch.position, viewport_size)
			elif touch.position.x > viewport_size.x * 0.50:
				_orbit_finger = touch.index
		else:
			if touch.index == _joystick_finger:
				_joystick_finger = -1
				_joystick_direction = Vector2.ZERO
			if touch.index == _orbit_finger:
				_orbit_finger = -1
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if drag.index == _joystick_finger:
			_update_joystick(drag.position, viewport_size)
		elif drag.index == _orbit_finger:
			_apply_orbit(drag.relative)
	elif event is InputEventKey:
		var key_event := event as InputEventKey
		if key_event.pressed and not key_event.echo and key_event.keycode == KEY_SPACE:
			request_jump()
	elif event is InputEventMouseButton:
		var mouse_button := event as InputEventMouseButton
		if mouse_button.button_index == MOUSE_BUTTON_RIGHT:
			_mouse_orbit = mouse_button.pressed
		elif mouse_button.button_index == MOUSE_BUTTON_LEFT:
			if mouse_button.pressed and mouse_button.position.distance_to(_joystick_center(viewport_size)) < 180.0:
				_mouse_joystick = true
				_update_joystick(mouse_button.position, viewport_size)
			elif not mouse_button.pressed:
				_mouse_joystick = false
				_joystick_direction = Vector2.ZERO
	elif event is InputEventMouseMotion:
		var mouse_motion := event as InputEventMouseMotion
		if _mouse_orbit:
			_apply_orbit(mouse_motion.relative)
		elif _mouse_joystick:
			_update_joystick(mouse_motion.position, viewport_size)

func _physics_process(delta: float) -> void:
	var input_vector := _read_movement_input()
	var forward := Vector3(-sin(_camera_yaw), 0.0, -cos(_camera_yaw))
	var right := Vector3(cos(_camera_yaw), 0.0, -sin(_camera_yaw))
	var move_direction := right * input_vector.x + forward * -input_vector.y
	if move_direction.length_squared() > 1.0:
		move_direction = move_direction.normalized()
	var running := _is_run_requested()
	var moving := move_direction.length_squared() > 0.001
	_is_running = running and moving
	var target_speed := run_speed if running else walk_speed
	var target_velocity := move_direction * target_speed
	var horizontal_velocity := Vector3(velocity.x, 0.0, velocity.z)
	horizontal_velocity = horizontal_velocity.move_toward(target_velocity, acceleration * delta)
	velocity.x = horizontal_velocity.x
	velocity.z = horizontal_velocity.z
	if not is_on_floor():
		velocity.y -= gravity_strength * delta
	elif velocity.y < 0.0:
		velocity.y = 0.0
	if _jump_requested and is_on_floor():
		velocity.y = jump_velocity
	_jump_requested = false
	if moving:
		# The cadet rig's authored forward axis is +Z.
		var target_yaw := atan2(move_direction.x, move_direction.z)
		rotation.y = lerp_angle(rotation.y, target_yaw, minf(1.0, delta * 12.0))
	move_and_slide()
	var horizontal_speed := Vector2(velocity.x, velocity.z).length()
	var reference_speed := run_speed if running else walk_speed
	_visual.call("set_motion_state", clampf(horizontal_speed / reference_speed, 0.0, 1.0), _is_running, not is_on_floor())

func _process(delta: float) -> void:
	if _camera_pivot == null:
		return
	var target_position := global_position + Vector3.UP * 1.38
	var blend := 1.0 - exp(-8.0 * delta)
	_camera_pivot.global_position = _camera_pivot.global_position.lerp(target_position, blend)
	_camera_pivot.rotation.y = _camera_yaw
	if _spring_arm != null:
		_spring_arm.rotation.x = _camera_pitch
	if _follow_camera != null:
		var target_fov := 72.0 if _is_running else 68.0
		_follow_camera.fov = lerpf(_follow_camera.fov, target_fov, 1.0 - exp(-5.0 * delta))
		_debug_camera_clearance(delta)

func _read_movement_input() -> Vector2:
	var keyboard := Vector2.ZERO
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		keyboard.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		keyboard.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		keyboard.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		keyboard.y += 1.0
	if _joystick_direction.length() > 0.08:
		return _joystick_direction
	return keyboard.limit_length(1.0)

func _joystick_center(viewport_size: Vector2) -> Vector2:
	return Vector2(104.0, viewport_size.y - 104.0)

func _update_joystick(position: Vector2, viewport_size: Vector2) -> void:
	_joystick_direction = ((position - _joystick_center(viewport_size)) / 68.0).limit_length(1.0)

func _apply_orbit(relative_motion: Vector2) -> void:
	_camera_yaw -= relative_motion.x * orbit_sensitivity
	_camera_pitch = clampf(_camera_pitch - relative_motion.y * orbit_sensitivity, deg_to_rad(-45.0), deg_to_rad(75.0))

func _debug_camera_clearance(delta: float) -> void:
	_camera_debug_timer -= delta
	if _camera_debug_timer > 0.0 or _follow_camera == null:
		return
	_camera_debug_timer = 0.75
	var sphere := SphereShape3D.new()
	sphere.radius = 0.16
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = sphere
	query.transform = Transform3D(Basis.IDENTITY, _follow_camera.global_position)
	query.collision_mask = 1
	query.collide_with_bodies = true
	query.exclude = [get_rid()]
	for overlap in get_world_3d().direct_space_state.intersect_shape(query, 8):
		var collider := overlap.get("collider") as Node
		if collider != null and collider.is_in_group("anchorable"):
			push_warning("CAMERA_INSIDE_BUILDING_COLLIDER: %s" % collider.name)
			return
