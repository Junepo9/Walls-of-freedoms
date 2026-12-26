#!/usr/bin/env python3
"""Structural checks for the Phase 1A.2b Android project."""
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
    assert not missing, f"Missing Phase 1A.2b files: {missing}"
    project = read("project.godot")
    assert 'run/main_scene="res://scenes/game.tscn"' in project
    assert 'renderer/rendering_method.mobile="gl_compatibility"' in project

    character = read("scenes/character.tscn")
    expected = [
        '[node name="Pelvis" type="Node3D" parent="Visual"]',
        '[node name="Torso" type="Node3D" parent="Visual/Pelvis"]',
        '[node name="Head" type="Node3D" parent="Visual/Pelvis/Torso"]',
        '[node name="ShoulderL" type="Node3D" parent="Visual/Pelvis/Torso"]',
        '[node name="ElbowL" type="Node3D" parent="Visual/Pelvis/Torso/ShoulderL"]',
        '[node name="ShoulderR" type="Node3D" parent="Visual/Pelvis/Torso"]',
        '[node name="ElbowR" type="Node3D" parent="Visual/Pelvis/Torso/ShoulderR"]',
        '[node name="HipL" type="Node3D" parent="Visual/Pelvis"]',
        '[node name="UpperLegL" type="Node3D" parent="Visual/Pelvis/HipL"]',
        '[node name="KneeL" type="Node3D" parent="Visual/Pelvis/HipL/UpperLegL"]',
        '[node name="HipR" type="Node3D" parent="Visual/Pelvis"]',
        '[node name="UpperLegR" type="Node3D" parent="Visual/Pelvis/HipR"]',
        '[node name="KneeR" type="Node3D" parent="Visual/Pelvis/HipR/UpperLegR"]',
        '[node name="FootL" type="Node3D" parent="Visual/Pelvis/HipL/UpperLegL/KneeL"]',
        '[node name="FootR" type="Node3D" parent="Visual/Pelvis/HipR/UpperLegR/KneeR"]',
    ]
    for node in expected:
        assert node in character, f"Joint hierarchy missing: {node}"

    visual = read("scripts/character_visual.gd")
    for token in ("func _physics_process(delta: float)", "rotation = Vector3.ZERO",
                  "_upper_leg_l.rotation.x = stride", "_upper_leg_r.rotation.x = opposite_stride",
                  "maxf(0.0, -stride)", "jump := 1.0 if _is_airborne else 0.0"):
        assert token in visual, f"Character animation invariant missing: {token}"
    test = read("tests/character_joint_test.gd")
    for token in ("idle_leg_max < 0.025", "max_leg_angle > 0.55",
                  "opposite_phase_seen", "max_knee_angle > 0.25",
                  "visual.rotation.length() < 0.01", "CHARACTER_JOINT_TEST_OK"):
        assert token in test, f"Joint regression assertion missing: {token}"

    building = read("scenes/building.tscn")
    for node in ("BuildingBody", "StoneBase", "RoofSlopeLeft", "RoofSlopeRight",
                 "RoofRidge", "Chimney", "WindowFrameLeft", "WindowGlassLeft",
                 "WindowFrameRight", "WindowGlassRight", "TimberBeamLeft", "TimberBeamRight",
                 "WindowFrameStreetLeftNear", "WindowFrameStreetRightNear",
                 "TimberSideBeamLeftNear", "TimberSideBeamRightNear"):
        assert f'name="{node}"' in building, f"Visible district detail missing: {node}"
    for material in ("plaster_warm", "stone_base_warm", "roof_terracotta",
                     "timber_dark", "window_glass_warm"):
        assert f"res://assets/materials/{material}.tres" in building
    assert 'surface_material_override/0 = ExtResource("1_plaster")' in building
    assert 'surface_material_override/0 = ExtResource("2_stone")' in building
    assert 'surface_material_override/0 = ExtResource("3_roof")' in building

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
    for token in ("spring_arm.spring_length = 6.0", "spring_arm.margin = 0.5",
                  "spring_arm.collision_mask = 1", "camera_sweep.radius = 0.30",
                  "camera.near = 0.05"):
        assert token in game, f"Camera setting missing: {token}"
    controller = read("scripts/player_controller.gd")
    for token in ("walk_speed: float = 3.5", "run_speed: float = 8.0",
                  "run_threshold: float = 0.65", "_spring_arm.add_excluded_object(get_rid())",
                  "intersect_shape(query, 8)", "CAMERA_INSIDE_BUILDING_COLLIDER"):
        assert token in controller, f"Camera/movement setting missing: {token}"
    print("PHASE1A2B_STRUCTURE_OK")


if __name__ == "__main__":
    main()
