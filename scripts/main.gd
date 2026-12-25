extends Control

@onready var start_overlay: PanelContainer = $StartOverlay

func _ready() -> void:
	start_overlay.visible = true
	print("PHASE0_OK")
