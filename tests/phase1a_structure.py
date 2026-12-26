#!/usr/bin/env python3
"""Structural regression checks for the Phase 1A.3 Android project."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REQUIRED_FILES = [
    "scenes/character.tscn", "scenes/building.tscn", "scenes/game.tscn",
    "scripts/character_visual.gd", "scripts/player_controller.gd", "scripts/game.gd",
    "tests/character_joint_test.gd", "shaders/toon.gdshader", "shaders/outline.gdshader",
    "assets/materials/plaster_warm.tres", "assets/materials/stone_base_warm.tres",
    "assets/materials/roof_terracotta.tres", "assets/materials/timber_dark.tres",
    "assets/materials/window_glass_warm.tres",
]


def read(path: str) -> str:
    return (ROOT / path).read_text(encoding="utf-8")


def main() -> None:
    missing = [path for path in REQUIRED_FILES if not (ROOT / path).is_file()]
    assert not missing, f"Missing Phase 1A.3 files: {missing}"
    project = read("project.godot")
    assert 'run/main_scene="res://scenes/game.tscn"' in project
    assert 'renderer/rendering_method.mobile="gl_compatibility"' in project

    character = read("scenes/character.tscn")
    for node in (
        '[node name="Pelvis" type="Node3D" parent="Visual"]',
        '[node name="Torso" type="Node3D" parent="Visual/Pelvis"]',
        '[node name="ShoulderL" type="Node3D" parent="Visual/Pelvis/Torso"]',
        '[node name="ElbowL" type="Node3D" parent="Visual/Pelvis/Torso/ShoulderL"]',
        '[node name="HipL" type="Node3D" parent="Visual/Pelvis"]',
        '[node name="UpperLegL" type="Node3D" parent="Visual/Pelvis/HipL"]',
        '[node name="KneeL" type="Node3D" parent="Visual/Pelvis/HipL/UpperLegL"]',
        '[node name="FootL" type="Node3D" parent="Visual/Pelvis/HipL/UpperLegL/KneeL"]',
    ):
        assert node in character, f"Joint hierarchy missing: {node}"
    assert character.count('position = Vector3(0, -0.025, 0.055)') == 2, "Both boot toes must point +Z"

    for token in (
        '[sub_resource type="CylinderMesh" id="PelvisMesh"]',
        '[sub_resource type="CylinderMesh" id="TorsoMesh"]',
        '[sub_resource type="CylinderMesh" id="WaistMesh"]',
        '[sub_resource type="SphereMesh" id="HeadMesh"]',
        '[sub_resource type="SphereMesh" id="HairTuftMesh"]',
        '[sub_resource type="CylinderMesh" id="UpperArmMesh"]',
        '[sub_resource type="CylinderMesh" id="UpperLegMesh"]',
        '[sub_resource type="CylinderMesh" id="LowerLegMesh"]',
        '[node name="Neck" type="MeshInstance3D"',
        '[node name="BootUpperL" type="MeshInstance3D"',
    ):
        assert token in character, f"Humanoid proportion mesh missing: {token}"
    assert '[sub_resource type="CapsuleMesh"' not in character, "Old capsule-stack meshes must be removed"
    assert 'material_override = ExtResource("4_jacket")' in character
    assert 'material_override = ExtResource("3_pants")' in character
    assert character.count('mesh = SubResource("CanisterMesh")') == 2
    assert character.count('mesh = SubResource("UtilityPodMesh")') == 2

    visual = read("scripts/character_visual.gd")
    for token in (
        "rotation = Vector3.ZERO",
        "_shoulder_l.rotation.x = -stride",
        "_shoulder_r.rotation.x = stride * 0.62",
        "_upper_leg_l.rotation.x = stride",
        "_upper_leg_r.rotation.x = opposite_stride",
        "_torso.rotation.x = (0.16 * _motion_intensity if _is_running else 0.0)",
        "jump",
    ):
        assert token in visual, f"Articulation convention missing: {token}"

    test = read("tests/character_joint_test.gd")
    for token in (
        "forward_foot_seen", "backward_knee_bend_seen", "opposite_arm_phase_seen",
        "elbows_fold_forward", "run_peak > walk_peak * 1.5",
        "Joystick below 45% must select WALK", "Joystick at or above 45% must select RUN",
        "Joystick outer ring must normalize to full magnitude 1.0",
        "Chest must taper from broader shoulders toward the waist",
        "CHARACTER_JOINT_TEST_OK",
    ):
        assert token in test, f"Joint/movement regression assertion missing: {token}"

    building = read("scenes/building.tscn")
    for node in (
        "BuildingBody", "StoneBase", "RoofSlopeLeft", "RoofSlopeRight",
        "RoofRidge", "Chimney", "WindowFrameStreetLeftNear",
        "WindowFrameStreetRightNear", "WindowFrameStreetLeftGround",
        "WindowFrameStreetRightGround", "WindowFrameStreetLeftGroundFar",
        "WindowFrameStreetRightGroundFar", "TimberFacadeBeamUpper",
        "TimberFacadeBeamLower", "WindowFrameArchLeft", "WindowGlassArchLeft",
        "WindowFrameArchStreetLeftGround", "WindowGlassArchStreetRightGroundFar",
    ):
        assert f'name="{node}"' in building, f"District node missing: {node}"
    assert '[sub_resource type="BoxMesh" id="WindowFrameMesh"]' in building
    assert '[sub_resource type="BoxMesh" id="WindowGlassMesh"]' in building
    assert '[sub_resource type="SphereMesh" id="WindowFrameArchMesh"]' in building
    assert '[sub_resource type="SphereMesh" id="WindowGlassArchMesh"]' in building
    assert '[sub_resource type="CapsuleMesh" id="WindowFrameMesh"]' not in building
    assert building.count('mesh = SubResource("WindowFrameArchMesh")') == 10
    assert building.count('mesh = SubResource("WindowGlassArchMesh")') == 10
    timber = building.split('[sub_resource type="BoxMesh" id="TimberBeamMesh"]', 1)[1].split("\n\n", 1)[0]
    assert "Vector3(14.4, 0.24, 0.22)" in timber, "Timber should be horizontal, not vertical"
    for material in ("plaster_warm", "stone_base_warm", "roof_terracotta",
                     "timber_dark", "window_glass_warm"):
        assert f"res://assets/materials/{material}.tres" in building

    checks = {
        "Warm Ochre Plaster": ("plaster_warm.tres", "Color(0.78, 0.62, 0.42, 1)"),
        "Weathered Dark Stone Base": ("stone_base_warm.tres", "Color(0.35, 0.33, 0.30, 1)"),
        "Terracotta Roof Tiles": ("roof_terracotta.tres", "Color(0.45, 0.20, 0.15, 1)"),
        "Dark Oak Timber": ("timber_dark.tres", "Color(0.22, 0.12, 0.065, 1)"),
    }
    for name, (path, color) in checks.items():
        source = read(f"assets/materials/{path}")
        assert f'resource_name = "{name}"' in source and color in source
    print("BUILDING_MATERIALS_OK: " + ", ".join(checks))

    game = read("scripts/game.gd")
    for token in ("MovementModeLabel", "WALK", "RUN", "get_movement_mode"):
        assert token in game, f"Run HUD missing: {token}"
    assert "SprintButton" not in game and "_sprint_button" not in game, "Sprint button must be removed"
    assert "stick * 36.0" in game, "HUD knob must reach the outer joystick ring"

    controller = read("scripts/player_controller.gd")
    for token in (
        "walk_speed: float = 3.0", "run_speed: float = 8.0",
        "run_threshold: float = 0.45", "func get_movement_mode",
        "/ 36.0).limit_length(1.0)", "distance_to(_joystick_center(viewport_size)) <= 72.0",
        "return Vector2(104.0, viewport_size.y - 106.0)",
        "atan2(move_direction.x, move_direction.z)",
    ):
        assert token in controller, f"Movement/facing setting missing: {token}"
    for token in ("sprint_enabled", "sprint_area", "set_sprint_enabled"):
        assert token not in controller, f"Removed sprint-button logic returned: {token}"
    print("PHASE1A3_STRUCTURE_OK")


if __name__ == "__main__":
    main()
