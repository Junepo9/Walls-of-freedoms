extends Node3D

@export var breathing_rate: float = 1.8

@onready var _pelvis: Node3D = $Pelvis
@onready var _torso: Node3D = $Pelvis/Torso
@onready var _head: Node3D = $Pelvis/Torso/Head
@onready var _shoulder_l: Node3D = $Pelvis/Torso/ShoulderL
@onready var _shoulder_r: Node3D = $Pelvis/Torso/ShoulderR
@onready var _elbow_l: Node3D = $Pelvis/Torso/ShoulderL/ElbowL
@onready var _elbow_r: Node3D = $Pelvis/Torso/ShoulderR/ElbowR
@onready var _upper_leg_l: Node3D = $Pelvis/HipL/UpperLegL
@onready var _upper_leg_r: Node3D = $Pelvis/HipR/UpperLegR
@onready var _knee_l: Node3D = $Pelvis/HipL/UpperLegL/KneeL
@onready var _knee_r: Node3D = $Pelvis/HipR/UpperLegR/KneeR
@onready var _foot_l: Node3D = $Pelvis/HipL/UpperLegL/KneeL/FootL
@onready var _foot_r: Node3D = $Pelvis/HipR/UpperLegR/KneeR/FootR

var _time: float = 0.0
var _motion_intensity: float = 0.0
var _is_running: bool = false
var _is_airborne: bool = false
var is_running: bool = false

func set_motion_intensity(value: float) -> void:
	_motion_intensity = clampf(value, 0.0, 1.0)

func set_motion_state(intensity: float, running: bool, airborne: bool) -> void:
	_motion_intensity = clampf(intensity, 0.0, 1.0)
	_is_running = running
	_is_airborne = airborne
	is_running = running

func _physics_process(delta: float) -> void:
	_time += delta
	var moving := _motion_intensity > 0.025 and not _is_airborne
	var frequency := 10.5 if _is_running else 6.4
	var stride_limit := 0.88 if _is_running else 0.27
	var stride := sin(_time * frequency) * stride_limit * _motion_intensity if moving else 0.0
	var opposite_stride := -stride
	var breathing := sin(_time * breathing_rate) * 0.012
	var idle_sway := sin(_time * 0.8) * 0.025
	var jump := 1.0 if _is_airborne else 0.0

	# Visual stays unrotated. Parent CharacterBody yaw points the local +Z facing axis.
	rotation = Vector3.ZERO
	position = Vector3.ZERO
	_pelvis.position.y = 0.99 + absf(stride) * (0.11 if _is_running else 0.015)
	_torso.position.y = 0.42 + breathing
	_torso.rotation.x = (0.16 * _motion_intensity if _is_running else 0.0) + 0.04 * jump
	_torso.scale = Vector3(1.0, 1.0 + breathing * 0.5, 1.0)
	_head.rotation = Vector3(idle_sway * 0.35, idle_sway, 0.0)

	# Arms counter-swing against the same-side legs; negative elbow X folds forward (+Z).
	_shoulder_l.rotation.x = -stride * 0.62 - 0.34 * jump
	_shoulder_r.rotation.x = stride * 0.62 - 0.34 * jump
	_shoulder_l.rotation.z = -0.10
	_shoulder_r.rotation.z = 0.10
	var elbow_bend := -0.56 if _is_running else -0.08
	_elbow_l.rotation.x = elbow_bend - 0.14 * jump
	_elbow_r.rotation.x = elbow_bend - 0.14 * jump

	# Negative hip X moves the foot forward (+Z); positive knee X folds the shin backward (-Z).
	_upper_leg_l.rotation.x = stride - 0.30 * jump
	_upper_leg_r.rotation.x = opposite_stride - 0.30 * jump
	_knee_l.rotation.x = maxf(0.0, -stride) * (0.88 if _is_running else 0.20) + 0.50 * jump
	_knee_r.rotation.x = maxf(0.0, stride) * (0.88 if _is_running else 0.20) + 0.50 * jump
	_foot_l.rotation.x = -_knee_l.rotation.x * 0.35
	_foot_r.rotation.x = -_knee_r.rotation.x * 0.35

func get_joint_debug_state() -> Dictionary:
	return {
		"visual_rotation": rotation,
		"torso_rotation": _torso.rotation,
		"shoulder_l_rotation": _shoulder_l.rotation,
		"shoulder_r_rotation": _shoulder_r.rotation,
		"elbow_l_rotation": _elbow_l.rotation,
		"elbow_r_rotation": _elbow_r.rotation,
		"upper_leg_l_rotation": _upper_leg_l.rotation,
		"upper_leg_r_rotation": _upper_leg_r.rotation,
		"knee_l_rotation": _knee_l.rotation,
		"knee_r_rotation": _knee_r.rotation,
	}
