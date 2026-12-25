# Attack on Titan Fan Game

## Phase 0 — Project foundation

**Status:** Phase 0 foundation only. No gameplay has been implemented.

This repository contains the initial Android-only Godot project structure and a CI smoke test. The current scene is a neutral placeholder used only to verify that the project opens and runs.

### Requirements

- Godot **4.8-stable**
- Android target; the project is configured with the Compatibility renderer and touch input support.

### Phase 0 verification

The main scene prints `PHASE0_OK` when it starts. GitHub Actions downloads the official Godot 4.8-stable Linux build and runs the headless import and startup checks.

See [CHANGELOG.md](CHANGELOG.md) for version history.
