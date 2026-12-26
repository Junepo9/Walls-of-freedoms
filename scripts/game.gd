extends Node3D

const CHARACTER_SCENE: PackedScene = preload("res://scenes/character.tscn")
const BUILDING_SCENE: PackedScene = preload("res://scenes/building.tscn")
const GROUND_MATERIAL: ShaderMaterial = preload("res://assets/materials/ground.tres")
const DISTANT_STONE_MATERIAL: ShaderMaterial = preload("res://assets/materials/distant_stone.tres")

var _player: CharacterBody3D
var _camera_pivot: Node3D
var _hud: Control
var _joystick_base: Panel
var _joystick_knob: Panel
var _jump_button: Button
var _sprint_button: Button
var _mode_label: Label


func _ready() -> void:
	_setup_environment()
	_build_ground()
	_build_street()
	_spawn_player()
	_setup_camera()
	_setup_touch_hud()
	get_viewport().size_changed.connect(_layout_touch_hud)
	_layout_touch_hud()
	print("PHASE0_OK")
	print("PHASE1A_OK")


func _process(_delta: float) -> void:
	if is_instance_valid(_player) and is_instance_valid(_joystick_base) and is_instance_valid(_joystick_knob):
		var stick: Vector2 = _player.call("get_joystick_direction")
		_joystick_knob.position = _joystick_base.position + Vector2(36.0, 36.0) + stick * 29.0
		if is_instance_valid(_mode_label):
			var mode: String = _player.call("get_movement_mode")
			var speed: float = _player.call("get_selected_move_speed")
			_mode_label.text = "%s  •  %.1f m/s" % [mode, speed]


func _setup_environment() -> void:
	var world := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.50, 0.58, 0.64)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.63, 0.66, 0.69)
	environment.ambient_light_energy = 0.72
	environment.fog_enabled = true
	environment.fog_light_color = Color(0.57, 0.63, 0.67)
	environment.fog_density = 0.0018
	world.environment = environment
	add_child(world)

	var sun := DirectionalLight3D.new()
	sun.name = "OvercastKeyLight"
	sun.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	sun.light_color = Color(0.86, 0.89, 0.94)
	sun.light_energy = 0.78
	sun.shadow_enabled = false
	add_child(sun)


func _build_ground() -> void:
	var ground_body := StaticBody3D.new()
	ground_body.name = "Ground"
	ground_body.position.y = -0.5
	ground_body.collision_layer = 1
	ground_body.collision_mask = 1
	add_child(ground_body)

	var floor_mesh := PlaneMesh.new()
	floor_mesh.size = Vector2(220.0, 240.0)
	var floor_instance := MeshInstance3D.new()
	floor_instance.name = "GroundVisual"
	floor_instance.position.y = 0.5
	floor_instance.mesh = floor_mesh
	floor_instance.material_override = GROUND_MATERIAL
	ground_body.add_child(floor_instance)

	var floor_shape := BoxShape3D.new()
	floor_shape.size = Vector3(220.0, 1.0, 240.0)
	var collision := CollisionShape3D.new()
	collision.shape = floor_shape
	ground_body.add_child(collision)


func _build_street() -> void:
	var heights: Array[float] = [30.0, 42.0, 55.0, 36.0, 48.0]
	var widths: Array[float] = [14.0, 16.0, 13.0, 17.0, 15.0]
	var street_positions: Array[float] = [24.0, 3.0, -18.0, -39.0, -60.0]

	for index in range(5):
		for side: float in [-1.0, 1.0]:
			var building := BUILDING_SCENE.instantiate() as Node3D
			building.position = Vector3(side * 17.5, 0.0, street_positions[index])
			building.scale = Vector3(widths[index] / 16.0, heights[index] / 32.0, 1.0)
			add_child(building)

	_build_background_silhouette()


func _build_background_silhouette() -> void:
	var tower_mesh := BoxMesh.new()
	tower_mesh.size = Vector3(12.0, 42.0, 12.0)
	var multimesh := MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.mesh = tower_mesh
	multimesh.instance_count = 3

	var tower_locations: Array[Vector3] = [
		Vector3(-39.0, 20.0, -82.0),
		Vector3(0.0, 27.0, -88.0),
		Vector3(39.0, 18.0, -82.0),
	]
	var tower_heights: Array[float] = [40.0, 54.0, 36.0]
	for index in range(3):
		var stretch: float = tower_heights[index] / 42.0
		var basis: Basis = Basis().scaled(Vector3(1.0, stretch, 1.0))
		var origin: Vector3 = tower_locations[index]
		origin.y = tower_heights[index] * 0.5
		multimesh.set_instance_transform(index, Transform3D(basis, origin))

	var skyline := MultiMeshInstance3D.new()
	skyline.name = "DistantTowerSilhouette"
	skyline.multimesh = multimesh
	skyline.material_override = DISTANT_STONE_MATERIAL
	add_child(skyline)

	var far_wall_mesh := BoxMesh.new()
	far_wall_mesh.size = Vector3(112.0, 22.0, 4.0)
	var far_wall := MeshInstance3D.new()
	far_wall.name = "DistantWallSilhouette"
	far_wall.position = Vector3(0.0, 11.0, -112.0)
	far_wall.mesh = far_wall_mesh
	far_wall.material_override = DISTANT_STONE_MATERIAL
	add_child(far_wall)


func _spawn_player() -> void:
	_player = CHARACTER_SCENE.instantiate() as CharacterBody3D
	_player.name = "Player"
	_player.position = Vector3(0.0, 0.05, 38.0)
	add_child(_player)


func _setup_camera() -> void:
	_camera_pivot = Node3D.new()
	_camera_pivot.name = "CameraPivot"
	add_child(_camera_pivot)

	var spring_arm := SpringArm3D.new()
	spring_arm.name = "SpringArm3D"
	spring_arm.spring_length = 6.0
	spring_arm.margin = 0.5
	spring_arm.collision_mask = 1
	var camera_sweep := SphereShape3D.new()
	camera_sweep.radius = 0.30
	spring_arm.shape = camera_sweep
	_camera_pivot.add_child(spring_arm)

	var camera := Camera3D.new()
	camera.name = "FollowCamera"
	camera.current = true
	camera.fov = 68.0
	camera.near = 0.05
	spring_arm.add_child(camera)

	_player.call("configure_camera", _camera_pivot)
	print("CAMERA_SPRING_ARM_READY mask=%d margin=%.2f length=%.1f" % [spring_arm.collision_mask, spring_arm.margin, spring_arm.spring_length])


func _setup_touch_hud() -> void:
	var layer := CanvasLayer.new()
	layer.name = "TouchHUD"
	add_child(layer)

	_hud = Control.new()
	_hud.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_hud.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(_hud)

	var hint := Label.new()
	hint.name = "MovementHint"
	hint.text = "Phase 1A.2c — Cadet movement\nLeft: move  •  RUN: sprint toggle  •  Right: camera orbit"
	hint.position = Vector2(26.0, 20.0)
	hint.size = Vector2(620.0, 64.0)
	hint.add_theme_color_override("font_color", Color(0.93, 0.95, 0.97, 0.94))
	hint.add_theme_font_size_override("font_size", 19)
	_hud.add_child(hint)

	_mode_label = Label.new()
	_mode_label.name = "MovementModeLabel"
	_mode_label.position = Vector2(28.0, 86.0)
	_mode_label.size = Vector2(320.0, 36.0)
	_mode_label.text = "WALK  •  3.0 m/s"
	_mode_label.add_theme_color_override("font_color", Color(0.98, 0.91, 0.72))
	_mode_label.add_theme_font_size_override("font_size", 24)
	_hud.add_child(_mode_label)

	_joystick_base = Panel.new()
	_joystick_base.name = "JoystickBase"
	_joystick_base.size = Vector2(144.0, 144.0)
	_joystick_base.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var base_style := StyleBoxFlat.new()
	base_style.bg_color = Color(0.055, 0.075, 0.095, 0.48)
	base_style.border_color = Color(0.78, 0.84, 0.88, 0.55)
	base_style.set_border_width_all(2)
	base_style.set_corner_radius_all(72)
	_joystick_base.add_theme_stylebox_override("panel", base_style)
	_hud.add_child(_joystick_base)

	_joystick_knob = Panel.new()
	_joystick_knob.name = "JoystickKnob"
	_joystick_knob.size = Vector2(72.0, 72.0)
	_joystick_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var knob_style := StyleBoxFlat.new()
	knob_style.bg_color = Color(0.73, 0.80, 0.85, 0.78)
	knob_style.set_corner_radius_all(36)
	_joystick_knob.add_theme_stylebox_override("panel", knob_style)
	_hud.add_child(_joystick_knob)

	_jump_button = Button.new()
	_jump_button.name = "JumpButton"
	_jump_button.text = "JUMP"
	_jump_button.size = Vector2(142.0, 76.0)
	_jump_button.focus_mode = Control.FOCUS_NONE
	_jump_button.add_theme_font_size_override("font_size", 22)
	_jump_button.add_theme_color_override("font_color", Color(0.96, 0.97, 0.98))
	var button_style := StyleBoxFlat.new()
	button_style.bg_color = Color(0.18, 0.27, 0.33, 0.88)
	button_style.border_color = Color(0.78, 0.85, 0.89, 0.72)
	button_style.set_border_width_all(2)
	button_style.set_corner_radius_all(16)
	_jump_button.add_theme_stylebox_override("normal", button_style)
	_jump_button.add_theme_stylebox_override("hover", button_style)
	_jump_button.add_theme_stylebox_override("pressed", button_style)
	_jump_button.pressed.connect(Callable(_player, "request_jump"))
	_hud.add_child(_jump_button)

	_sprint_button = Button.new()
	_sprint_button.name = "SprintButton"
	_sprint_button.text = "SPRINT: OFF"
	_sprint_button.size = Vector2(142.0, 76.0)
	_sprint_button.toggle_mode = true
	_sprint_button.focus_mode = Control.FOCUS_NONE
	_sprint_button.add_theme_font_size_override("font_size", 18)
	_sprint_button.add_theme_color_override("font_color", Color(0.98, 0.94, 0.84))
	var sprint_style := StyleBoxFlat.new()
	sprint_style.bg_color = Color(0.30, 0.25, 0.14, 0.90)
	sprint_style.border_color = Color(0.87, 0.77, 0.53, 0.82)
	sprint_style.set_border_width_all(2)
	sprint_style.set_corner_radius_all(16)
	_sprint_button.add_theme_stylebox_override("normal", sprint_style)
	_sprint_button.add_theme_stylebox_override("hover", sprint_style)
	_sprint_button.add_theme_stylebox_override("pressed", sprint_style)
	_sprint_button.toggled.connect(_on_sprint_toggled)
	_hud.add_child(_sprint_button)


func _layout_touch_hud() -> void:
	if _hud == null:
		return
	var size := get_viewport().get_visible_rect().size
	_hud.size = size
	_joystick_base.position = Vector2(32.0, size.y - 178.0)
	_joystick_knob.position = _joystick_base.position + Vector2(36.0, 36.0)
	_jump_button.position = Vector2(size.x - 174.0, size.y - 112.0)
	_sprint_button.position = Vector2(size.x - 330.0, size.y - 112.0)


func _on_sprint_toggled(enabled: bool) -> void:
	_player.call("set_sprint_enabled", enabled)
	_sprint_button.text = "SPRINT: ON" if enabled else "SPRINT: OFF"
