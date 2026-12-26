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


func set_motion_intensity(value: float) -> void:
	_motion_intensity = clampf(value, 0.0, 1.0)


func _process(delta: float) -> void:
	_time += delta
	var breath := sin(_time * breathing_rate) * 0.012
	_torso.position.y = 1.41 + breath
	_torso.scale.y = 1.0 + breath * 0.45

	var idle_sway := sin(_time * 0.82) * 0.035
	_head.rotation.y = idle_sway
	_head.rotation.x = sin(_time * 0.63) * 0.012

	var stride := sin(_time * 10.5) * _motion_intensity
	_upper_arm_l.rotation.x = 0.035 + stride * 0.42
	_upper_arm_r.rotation.x = -0.035 - stride * 0.42
	_forearm_l.rotation.x = -0.08 - stride * 0.16
	_forearm_r.rotation.x = -0.08 + stride * 0.16
	_thigh_l.rotation.x = stride * 0.48
	_thigh_r.rotation.x = -stride * 0.48
	_shin_l.rotation.x = maxf(0.0, -stride) * 0.34
	_shin_r.rotation.x = maxf(0.0, stride) * 0.34
