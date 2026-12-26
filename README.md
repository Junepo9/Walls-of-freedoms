# Walls of Freedom

**An unofficial fan tribute inspired by Attack on Titan**

**Current version:** 0.1.4 — slim articulated humanoid proportions and joystick-only auto-run.

Walls of Freedom is an Android-only Godot 4.8 project. Phase 1A.3 replaces the rounded capsule-stack silhouette with a slim, tapered humanoid while preserving the articulated gait and +Z rig convention. The project remains a small playable blockout, not a complete game.

**Repository:** https://github.com/Junepo9/Walls-of-freedoms

## Requirements

- Godot 4.8-stable
- Android target using the Compatibility renderer.
- Landscape 1280×720 design viewport with touch controls.

## Controls

- **Left virtual joystick:** WALK at 3.0 m/s below 45% deflection; RUN at 8.0 m/s from 45% through full deflection. The knob reaches the outer ring at magnitude 1.0.
- **Right-side drag:** orbit the follow camera horizontally and vertically.
- **JUMP button:** jump.
- **Desktop preview:** WASD or arrow keys to move, Shift to run, right mouse drag to orbit, and Space to jump.

## Phase 1A.3 implementation

The cadet keeps the same anatomical joint pivots, local +Z forward axis, shoulder counter-swing, forward elbow fold, backward knee hinge, and tucked jump pose. The updated mesh proportions separate a broad tapered chest, narrow waist, shaped pelvis, small head, neck, tapered jacket sleeves, white trouser legs, tall boots, and compact hip/thigh gear. The gait and animation equations are unchanged; only the meshes and their offsets have been re-proportioned.

The ten-building street canyon uses direct StandardMaterial3D surface overrides: warm ochre plaster, weathered dark stone, terracotta roof tiles, dark oak timber, and dark window glass. Facades have visible stone bases, timber beams, paired arched windows, pitched roof slopes, ridge caps, and chimneys.

The follow camera retains its 6 m SpringArm3D, 0.5 m sweep margin, building collision mask, player exclusion, and 0.05 m near plane. Walking is 3.0 m/s; running is 8.0 m/s with a longer, faster stride, stronger knee lift, forward torso lean, and a subtle FOV increase. The HUD displays WALK/RUN and the selected speed. The left joystick alone selects the mode at 45% magnitude; JUMP remains a separate button.

All geometry and materials are procedural/original. No paid 3D service, downloaded model, copyrighted franchise asset, or cloud export is required.

## Android APK builds

The Android APK Build workflow runs on pushes to main, version tags (v*), and manual dispatch. It imports the project, validates structure and material assignments, runs the articulated-character physics regression test, performs a headless scene startup test, then exports the debug APK.

A successful run uploads walls-of-freedom-v0.1.4-apk, containing walls-of-freedom-v0.1.4.apk. Version-tag builds also attach the APK to a GitHub Release.

The tester only needs the APK; Godot Editor and Android Studio are not required on the phone. This is a debug-signed APK intended for testing, not store distribution.

## Disclaimer

Walls of Freedom is an **unofficial, non-commercial fan project** made for learning and tribute purposes only. It is not affiliated with, endorsed by, sponsored by, or connected to Kodansha, Hajime Isayama, Wit Studio, MAPPA, or any other rights holder associated with Attack on Titan.

The project takes **mechanics-only inspiration** from broad ideas in the referenced work. It does not use or reproduce official artwork, logos, character designs, names, music, video, dialogue, story text, game files, or other official assets. All project assets and presentation materials are original or intended to be independently created.

All underlying intellectual property and related rights remain with their respective owners. This project makes no claim of ownership over any third-party property and is not intended for commercial use, monetization, or paid distribution.

The project is **takedown-ready**. If a relevant rights holder raises a concern or requests removal, the project maintainers will promptly review the request and remove or modify the affected project materials and/or suspend distribution as appropriate.

## Project links

- Repository: https://github.com/Junepo9/Walls-of-freedoms
- Changelog: CHANGELOG.md
