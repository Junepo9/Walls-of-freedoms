# Changelog

All notable changes to this project are documented here.

## [0.1.1] - 2026-12-26

### Fixed
- Replaced the flat modern-grey building treatment with warm plaster facades, darker stone bases, procedural narrow arched windows, timber-beam accents, pitched tiled roofs, ridge caps, and chimneys.
- Kept the street canyon footprint, varied building heights, anchorable collision bodies, and distant giant-wall/tower silhouettes.
- Expanded right-side camera orbit to yaw and pitch, with a vertical look range from 45 degrees down to 75 degrees up while retaining SpringArm3D collision and smoothed follow.
- Set walking speed to 3.5 m/s and running speed to 8.0 m/s, with a 0.65 joystick magnitude run threshold.
- Added forward torso lean and a gradual camera FOV increase while running.
- Strengthened idle breathing and head sway, visible walk/run arm and leg swings, and a dedicated airborne pose; the visual node paths are resolved explicitly.

### Performance and scope
- Retained the Compatibility renderer, shared procedural shader materials, batched distant towers, and shadowless directional light.
- No external binary assets, grappling mechanics, enemies, combat, or franchise-specific character assets.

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
