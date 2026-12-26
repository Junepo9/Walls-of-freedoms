# Changelog

All notable changes to this project are documented here.

## [0.1.0] - 2026-12-26

### Added
- Original procedural low-poly humanoid assembled from Godot primitive meshes.
- Reusable character visual scene with subtle idle breathing and a simple locomotion cycle.
- Lightweight toon shading, shared inverted-hull outline material, and procedural window pattern.
- Reusable anchorable building scene and a ten-building street-canyon blockout with distant skyline.
- Touch joystick, jump control, camera orbit drag, spring-arm camera collision, walking and running.
- Phase 1A headless structural and scene-startup checks in the Android build workflow.

### Performance and scope
- Compatibility renderer, 1280×720 landscape layout, one shadowless directional light, low-density fog, and batched distant towers.
- All 3D art is procedural and uses original primitive geometry; no external binary art assets are required.
- Walking and jumping only. No grappling, equipment mechanics, combat, or enemies.

## [0.0.2] - 2026-12-26

### Changed
- Renamed the app identity to Walls of Freedom.
- Added the unofficial, non-commercial fan-project disclaimer to the README and start screen.
- Updated project links to the renamed `Walls-of-freedoms` repository URL.
- Added the Android APK build workflow.

### Scope
- Phase 0 foundation, with no gameplay systems or franchise-specific content.

## [0.0.1] - 2026-12-26

### Added
- Initial Godot 4.8 Android project foundation.
- Compatibility renderer and touch input configuration.
- Neutral placeholder main scene and startup confirmation.
- Godot 4.8 headless CI smoke workflow.

### Scope
- Phase 0 only; no gameplay systems or game content.
