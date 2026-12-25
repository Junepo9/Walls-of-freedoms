# Walls of Freedom

**An unofficial fan tribute inspired by Attack on Titan**

**Project status:** Phase 0 foundation only. No gameplay has been implemented.

Walls of Freedom is an Android-only Godot project. This repository currently contains the project foundation, a simple start-screen placeholder, and a GitHub Actions smoke test.

**Repository:** https://github.com/Junepo9/Walls-of-freedoms

## Requirements

- Godot **4.8-stable**
- Android target; configured with the Compatibility renderer and touch input support.

## Phase 0 verification

The main scene prints `PHASE0_OK` when it starts. GitHub Actions runs the Godot 4.8 headless import/startup smoke test and exports an Android debug APK using the built-in Android export templates. The export workflow caches those templates between runs.

## Android APK builds

The `Android APK Build` workflow runs on pushes to `main`, version tags (`v*`), and manual dispatch. Successful runs publish the debug APK as an Actions artifact named `walls-of-freedom-debug-apk`. Version-tag builds also attach the APK to a GitHub Release.

The tester only needs the APK from the workflow run or Release; the Godot editor and Android Studio are not required on the phone. The APK uses a debug signing key and is intended for testing, not store distribution.

## Disclaimer

Walls of Freedom is an **unofficial, non-commercial fan project** made for learning and tribute purposes only. It is not affiliated with, endorsed by, sponsored by, or connected to Kodansha, Hajime Isayama, Wit Studio, MAPPA, or any other rights holder associated with Attack on Titan.

The project takes **mechanics-only inspiration** from broad ideas in the referenced work. It does not use or reproduce official artwork, logos, character designs, names, music, video, dialogue, story text, game files, or other official assets. All project assets and presentation materials are original or intended to be independently created.

All underlying intellectual property and related rights remain with their respective owners. This project makes no claim of ownership over any third-party property and is not intended for commercial use, monetization, or paid distribution.

The project is **takedown-ready**. If a relevant rights holder raises a concern or requests removal, the project maintainers will promptly review the request and remove or modify the affected project materials and/or suspend distribution as appropriate.

## Project links

- Repository: https://github.com/Junepo9/Walls-of-freedoms
- Changelog: [CHANGELOG.md](CHANGELOG.md)

## Current scope

Phase 0 only: project identity, placeholder start screen, and automated smoke verification. No gameplay, combat, movement systems, or franchise-specific characters or creatures are included.
