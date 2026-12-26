extends Node3D

@export var breathing_rate: float = 1.8

@onready var _torso: Node3D = $Torso
@onready var _head: Node3D = $Head
@onready var _upper_arm_l: Node3D = $UpperArmL
@onready var _upper_arm_r: Node3D = $UpperArmR
@onready var _forearm_l: Node3D = $ForearmL
@onready var _forearm_r: Node3D = $ForearmR
@onready var _thigh_l: Node3D = $ThighL
@onready var _thigh_r: Node3D = $ThighR
@onready var _shin_l: Node3D = $ShinL
@onready var _shin_r: Node3D = $ShinR

var _time: float = 0.0
var _motion_intensity: float = 0.0
var _is_running: bool = false
var _is_airborne: bool = false


func set_motion_intensity(value: float) -> void:
	_motion_intensity = clampf(value, 0.0, 1.0)


func set_motion_state(intensity: float, running: bool, airborne: bool) -> void:
	_motion_intensity = clampf(intensity, 0.0, 1.0)
	_is_running = running
	_is_airborne = airborne


func _process(delta: float) -> void:
	_time += delta
	var breath := sin(_time * breathing_rate) * 0.018
	_torso.position.y = 1.41 + breath
	_torso.scale.y = 1.0 + breath * 0.65

	var idle_sway := sin(_time * 0.82) * 0.045
	_head.rotation.y = idle_sway
	_head.rotation.x = sin(_time * 0.63) * 0.025

	var stride_rate := 8.5 if _is_running else 5.8
	var stride_amplitude := lerpf(0.12, 0.72, _motion_intensity)
	if _is_running:
		stride_amplitude = lerpf(0.2, 0.95, _motion_intensity)
	var stride := sin(_time * stride_rate) * stride_amplitude
	var idle_arm := sin(_time * 0.9) * 0.035
	var idle_leg := sin(_time * 0.7) * 0.018
	var jump_pose := 1.0 if _is_airborne else 0.0

	_torso.rotation.x = lerpf(_torso.rotation.x, -0.16 if _is_running else 0.0, 1.0 - exp(-9.0 * delta))
	if jump_pose > 0.5:
		_torso.rotation.x = lerpf(_torso.rotation.x, -0.1, 1.0 - exp(-12.0 * delta))

	_upper_arm_l.rotation.x = -0.04 + idle_arm + stride * 0.62 - jump_pose * 0.82
	_upper_arm_r.rotation.x = 0.04 - idle_arm - stride * 0.62 - jump_pose * 0.82
	_upper_arm_l.rotation.z = lerpf(_upper_arm_l.rotation.z, -0.10, 0.12)
	_upper_arm_r.rotation.z = lerpf(_upper_arm_r.rotation.z, 0.10, 0.12)
	_forearm_l.rotation.x = -0.12 - stride * 0.22 - jump_pose * 0.22
	_forearm_r.rotation.x = -0.12 + stride * 0.22 - jump_pose * 0.22
	_thigh_l.rotation.x = stride * 0.72 + idle_leg + jump_pose * 0.38
	_thigh_r.rotation.x = -stride * 0.72 - idle_leg + jump_pose * 0.38
	_shin_l.rotation.x = maxf(0.0, -stride) * 0.62 - jump_pose * 0.18
	_shin_r.rotation.x = maxf(0.0, stride) * 0.62 - jump_pose * 0.18
