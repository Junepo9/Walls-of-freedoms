## [0.1.4] - 2026-12-26

### Humanoid proportions
- Replaced the capsule-stack silhouette with a slim low-poly humanoid using tapered chest, waist, pelvis, upper-arm, forearm, thigh, and calf meshes.
- Added a distinct neck, smaller shaped head, hair cap and side tufts, articulated hands, tall dark boot uppers, and clearer hip/leg separation.
- Reduced ODM gas canisters and thigh utility pods and tucked them close to the hips and outer thighs.
- Preserved all anatomical joint pivots, the local +Z forward axis, the proven walk/run/jump animation equations, and gait regression coverage.

### Joystick walk/run control
- Removed the SPRINT toggle and its touch-region handling completely.
- Set joystick auto-run to WALK below 45% magnitude and RUN from 45% to 100%; the virtual stick reaches magnitude 1.0 at its visible travel limit.
- Kept the WALK/RUN speed HUD and JUMP button. Walk remains 3.0 m/s and run remains 8.0 m/s.

### Building windows
- Replaced capsule/pill windows with rectangular glass panes and shallow arched caps.
- Recessed window frame and glass geometry to sit flush with street-facing and side facades.

### Build
- Bumped Android app version to 0.1.4 / version code 7 and updated the APK artifact name.
- Kept Godot 4.8, Android Compatibility renderer, and original procedural assets.

## [0.1.3] - 2026-12-26

### Character facing and gait
- Standardized the procedural cadet's forward axis to local +Z and aligned CharacterBody yaw with the movement direction.
- Counter-swung each shoulder against its same-side upper leg; corrected elbow flexion to fold the forearm forward.
- Kept knee flexion behind the thigh, corrected the jump thighs to tuck forward, and changed running torso lean to the forward direction.
- Turned boot toes toward +Z and kept the Visual root fixed without whole-body wobble.
- Added direction-aware physics regression checks for forward foot travel, backward knee hinge, opposite arm phase, forward elbow fold, jump pose, facing, and walk/run stride separation.

### Walk/run input and HUD
- Set walk speed to 3.0 m/s and run speed to 8.0 m/s.
- Lowered the auto-run joystick threshold to 0.48 and added an explicit SPRINT toggle beside JUMP.
- Added a live WALK/RUN mode and selected speed display; running uses a faster, longer stride, stronger knee lift, bent elbows, forward torso lean, and a small FOV increase.

### District timber and windows
- Replaced protruding vertical timber poles with flush horizontal facade and side-wall beams.
- Narrowed the arched window meshes and added ground-floor street-facing window pairs on both sides.

### Performance and scope
- Retained Godot 4.8, Android Compatibility renderer, and procedural low-poly assets for the Huawei 9S target.
- No downloaded models, paid services, copyrighted franchise assets, combat, or enemies.

# Changelog

All notable changes to this project are documented here.

## [0.1.2] - 2026-12-26

### Character rig and animation
- Rebuilt the original procedural cadet as a real joint-pivot hierarchy: pelvis, torso, head, shoulders, elbows, hands, hips, upper legs, knees, lower legs, and feet.
- Offset limb meshes below their pivots so rotations articulate around shoulders, elbows, hips, and knees.
- Moved gait animation into physics processing: planted idle, alternating walk/run limbs, bent run elbows, knee lift, pelvis bob, torso-only lean, and tucked jump pose.
- Kept the Visual root at zero rotation and added a GDScript physics regression test for idle stability, opposite upper-leg stride, knee bending, and root-wobble rejection.
- No paid asset downloads or cloud-generated model dependencies.

### Camera and district visuals
- Set SpringArm3D to a 6.0 m swept camera, 0.5 m margin, collision mask 1, player RID exclusion, and a 0.05 m camera near plane.
- Added a camera-overlap debug query that warns if the camera enters an anchorable building collider.
- Replaced shader-only building surfaces with direct StandardMaterial3D assignments: warm ochre plaster, dark stone base, terracotta roof, dark timber, and warm dark window glass.
- Added visible stone plinths, timber facade beams, paired arched windows, pitched roof slopes, ridge caps, and chimneys.
- Added CI checks for joint hierarchy, articulation physics, building material names/colors/assignments, and camera collision settings.

### Performance and scope
- Retained Godot 4.8, Android Compatibility renderer, original low-poly procedural meshes, and existing walk/run speeds (3.5 / 8.0 m/s).
- No external binary assets, paid services, weapons, combat, or enemies.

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
- All 3D art is procedural and uses original primitive meshes; no external binary art assets are required.
- Walking and jumping only. No grappling, equipment mechanics, combat, or enemies.

## [0.0.2] - 2026-12-26

### Changed
- Renamed the app identity to Walls of Freedom.
- Added the unofficial, non-commercial fan-project disclaimer to the README and start screen.
- Updated project links to the renamed Walls-of-freedoms repository URL.
- Added the Android APK build workflow.

### Scope
- Phase 0 foundation, with no gameplay systems or game content.

## [0.0.1] - 2026-12-26

### Added
- Initial Godot 4.8 Android project foundation.
- Compatibility renderer and touch input configuration.
- Neutral placeholder main scene and startup confirmation.
- Godot 4.8 headless CI smoke workflow.

### Scope
- Phase 0 only; no gameplay systems or game content.
