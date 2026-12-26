# Walls of Freedom

**An unofficial fan tribute inspired by Attack on Titan**

**Current version:** 0.1.2 — articulated character, camera collision, and warm district visual pass.

Walls of Freedom is an Android-only Godot 4.8 project. Phase 1A.2b replaces the loose primitive animation with a true procedural joint hierarchy, tightens camera collision, and applies direct warm StandardMaterial3D assignments to the old-district buildings. The project remains a small playable blockout, not a complete game.

**Repository:** https://github.com/Junepo9/Walls-of-freedoms

## Requirements

- Godot 4.8-stable
- Android target using the Compatibility renderer.
- Landscape 1280×720 design viewport with touch controls.

## Controls

- **Left virtual joystick:** walk at 3.5 m/s; push beyond 65% deflection to run at 8 m/s.
- **Right-side drag:** orbit the follow camera horizontally and vertically.
- **JUMP button:** jump.
- **Desktop preview:** WASD or arrow keys to move, Shift to run, right mouse drag to orbit, and Space to jump.

## Phase 1A.2b implementation

The cadet uses a real transform hierarchy: pelvis → torso → head; torso → shoulders → elbows → hands; pelvis → hip pivots → upper legs → knees → lower legs → feet. Limb meshes are offset below their pivots, and the gait runs in physics processing. Idle keeps the legs planted; walk and run use opposite arm/leg phases; running bends the elbows and lifts the knees; jumping tucks both knees. Only the torso leans. The Visual root remains unrotated, and a dedicated GDScript regression test checks those invariants.

The ten-building street canyon uses direct StandardMaterial3D surface overrides: warm ochre plaster, weathered dark stone, terracotta roof tiles, dark oak timber, and dark window glass. Facades have visible stone bases, timber beams, paired arched windows, pitched roof slopes, ridge caps, and chimneys.

The follow camera uses a 6 m SpringArm3D with a 0.5 m sweep margin, building collision mask, player exclusion, and a 0.05 m near plane. A periodic overlap query warns if the camera enters an anchorable building collider.

All geometry and materials are procedural/original. No paid 3D service, downloaded model, copyrighted franchise asset, or cloud export is required.

## Android APK builds

The Android APK Build workflow runs on pushes to main, version tags (v*), and manual dispatch. It imports the project, validates structure and material assignments, runs the articulated-character physics regression test, performs a headless scene startup test, then exports the debug APK.

A successful run uploads walls-of-freedom-v0.1.2-apk, containing walls-of-freedom-v0.1.2.apk. Version-tag builds also attach the APK to a GitHub Release.

The tester only needs the APK; Godot Editor and Android Studio are not required on the phone. This is a debug-signed APK intended for testing, not store distribution.

## Disclaimer

Walls of Freedom is an **unofficial, non-commercial fan project** made for learning and tribute purposes only. It is not affiliated with, endorsed by, sponsored by, or connected to Kodansha, Hajime Isayama, Wit Studio, MAPPA, or any other rights holder associated with Attack on Titan.

The project takes **mechanics-only inspiration** from broad ideas in the referenced work. It does not use or reproduce official artwork, logos, character designs, names, music, video, dialogue, story text, game files, or other official assets. All project assets and presentation materials are original or intended to be independently created.

All underlying intellectual property and related rights remain with their respective owners. This project makes no claim of ownership over any third-party property and is not intended for commercial use, monetization, or paid distribution.

The project is **takedown-ready**. If a relevant rights holder raises a concern or requests removal, the project maintainers will promptly review the request and remove or modify the affected project materials and/or suspend distribution as appropriate.

## Project links

- Repository: https://github.com/Junepo9/Walls-of-freedoms
- Changelog: CHANGELOG.md
