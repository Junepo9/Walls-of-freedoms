# Walls of Freedom

**An unofficial fan tribute inspired by Attack on Titan**

**Current version:** 0.1.1 — Phase 1A.1 visual and control fixes.

Walls of Freedom is an Android-only Godot 4.8 project. Phase 1A.1 refines the original character animation, camera orbit, walk/run feel, and old-district architecture. The project is still a blockout; it is not a complete game.

**Repository:** https://github.com/Junepo9/Walls-of-freedoms

## Requirements

- Godot **4.8-stable**
- Android target using the Compatibility renderer.
- Landscape 1280×720 design viewport with touch controls.

## Phase 1A.1 controls

- **Left virtual joystick:** walk at 3.5 m/s; push beyond 65% deflection to run at 8 m/s.
- **Right-side drag:** orbit the follow camera horizontally and vertically.
- **JUMP button:** jump.
- **Desktop preview:** WASD or arrow keys to move, Shift to run, right mouse drag to orbit, and Space to jump.

The scene contains ten primary buildings with warm plaster, stone bases, timber accents, pitched tiled roofs and chimneys, plus a distant giant-wall and tower silhouette, a reusable humanoid scene, and a simple collision-safe follow camera. The environment uses primitive meshes and procedural shader materials rather than downloaded binary art assets. The target is a modest draw-call budget (approximately 60 by scene construction); actual FPS and renderer behavior still need to be measured on the Huawei test phone.

## Android APK builds

The `Android APK Build` workflow runs on pushes to `main`, version tags (`v*`), and manual dispatch. The Phase 1A.1 structure and control checks and Godot headless scene-startup check run before the APK export.

A successful run uploads `walls-of-freedom-v0.1.1-apk`, containing `walls-of-freedom-v0.1.1.apk`. Version-tag builds also attach the APK to a GitHub Release.

The tester only needs the APK; Godot Editor and Android Studio are not required on the phone. This is a debug-signed APK intended for testing, not store distribution.

## Disclaimer

Walls of Freedom is an **unofficial, non-commercial fan project** made for learning and tribute purposes only. It is not affiliated with, endorsed by, sponsored by, or connected to Kodansha, Hajime Isayama, Wit Studio, MAPPA, or any other rights holder associated with Attack on Titan.

The project takes **mechanics-only inspiration** from broad ideas in the referenced work. It does not use or reproduce official artwork, logos, character designs, names, music, video, dialogue, story text, game files, or other official assets. All project assets and presentation materials are original or intended to be independently created.

All underlying intellectual property and related rights remain with their respective owners. This project makes no claim of ownership over any third-party property and is not intended for commercial use, monetization, or paid distribution.

The project is **takedown-ready**. If a relevant rights holder raises a concern or requests removal, the project maintainers will promptly review the request and remove or modify the affected project materials and/or suspend distribution as appropriate.

## Project links

- Repository: https://github.com/Junepo9/Walls-of-freedoms
- Changelog: [CHANGELOG.md](CHANGELOG.md)

## Current scope

Phase 1A.1 remains a procedural art and movement blockout: walking, running, jumping, and two-axis camera orbit. No grappling or combat systems, and no enemies are included.
