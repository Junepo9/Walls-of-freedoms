#!/usr/bin/env python3
"""Structural checks for the Phase 1A Godot project layout."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

REQUIRED_FILES = [
    "scenes/character.tscn",
    "scenes/building.tscn",
    "scenes/game.tscn",
    "scripts/character_visual.gd",
    "scripts/player_controller.gd",
    "scripts/game.gd",
    "shaders/toon.gdshader",
    "shaders/outline.gdshader",
    "assets/materials/skin.tres",
    "assets/materials/hair.tres",
    "assets/materials/jacket.tres",
    "assets/materials/pants.tres",
    "assets/materials/boots.tres",
    "assets/materials/gear.tres",
    "assets/materials/building_wall.tres",
    "assets/materials/building_roof.tres",
    "assets/materials/distant_stone.tres",
    "assets/materials/ground.tres",
]


def read(path: str) -> str:
    return (ROOT / path).read_text(encoding="utf-8")


def main() -> None:
    missing = [path for path in REQUIRED_FILES if not (ROOT / path).is_file()]
    assert not missing, f"Missing required Phase 1A files: {missing}"

    project = read("project.godot")
    assert 'run/main_scene="res://scenes/game.tscn"' in project
    assert 'renderer/rendering_method.mobile="gl_compatibility"' in project
    assert "window/size/viewport_width=1280" in project
    assert "window/size/viewport_height=720" in project

    character = read("scenes/character.tscn")
    for node_name in (
        "Visual", "Hips", "Torso", "Head", "UpperArmL", "UpperArmR",
        "ForearmL", "ForearmR", "ThighL", "ThighR", "ShinL", "ShinR",
        "GasTankL", "GasTankR", "UtilityPodL", "UtilityPodR",
    ):
        assert f'name="{node_name}"' in character, f"Character node missing: {node_name}"

    building = read("scenes/building.tscn")
    assert '[node name="Building" type="StaticBody3D"' in building
    assert '"anchorable"' in building
    assert "size = Vector3(18.0, 37.0, 16.5)" in building
    assert "position = Vector3(0, 18.5, 0)" in building
    for roof_part in ("RoofSlopeLeft", "RoofSlopeRight", "RoofRidge", "Chimney"):
        assert f'name="{roof_part}"' in building, f"Building detail missing: {roof_part}"

    game = read("scenes/game.tscn")
    assert 'path="res://scripts/game.gd"' in game
    game_script = read("scripts/game.gd")
    assert "PHASE1A_OK" in game_script
    assert "range(5)" in game_script
    assert "spring_arm.shape = camera_sweep" in game_script
    assert "camera_sweep.radius = 0.28" in game_script
    assert "spring_arm.spring_length = 6.4" in game_script

    controller = read("scripts/player_controller.gd")
    for token in ("move_and_slide()", "SpringArm3D", "request_jump", "InputEventScreenDrag"):
        assert token in controller, f"Controller behavior missing: {token}"

    assert "walk_speed: float = 3.5" in controller
    assert "run_speed: float = 8.0" in controller
    assert "run_threshold: float = 0.65" in controller
    assert "deg_to_rad(-45.0)" in controller and "deg_to_rad(75.0)" in controller
    assert "set_motion_state" in controller
    assert "set_motion_state" in read("scripts/character_visual.gd")
    for limb in ("$UpperArmL", "$UpperArmR", "$ThighL", "$ThighR", "$ShinL", "$ShinR"):
        assert limb in read("scripts/character_visual.gd"), f"Animation path missing: {limb}"
    assert "is_running" in read("scripts/character_visual.gd")

    toon = read("shaders/toon.gdshader")
    outline = read("shaders/outline.gdshader")
    assert "diffuse_toon" in toon and "specular_disabled" in toon
    assert "stone_base" in toon and "timber_beams" in toon and "roof_tiles" in toon
    assert "cull_front" in outline and "VERTEX += NORMAL" in outline

    print("PHASE1A_STRUCTURE_OK")


if __name__ == "__main__":
    main()
