# Project Rules

## Engine and target
- Godot 4.8, Android-only primary target, Compatibility renderer (`gl_compatibility`).
- Optimize for Huawei Enjoy 9S-class hardware: keep geometry, materials, draw calls, overdraw, shadows, and texture memory conservative.
- Preserve the existing Android export workflow and headless validation gates.

## Character and controls
- Character authored forward axis is local +Z.
- WALK below 45% left-joystick magnitude at 3.0 m/s.
- RUN at or above 45% left-joystick magnitude at 8.0 m/s.
- No SPRINT button or sprint-toggle logic.
- Keep JUMP.
- Camera supports yaw and pitch orbit.
- Preserve the proven anatomical pivots and procedural gait unless a replacement rig has been verified against the regression tests.

## Asset rights and pipeline
- Use original assets or assets with a verified compatible CC0/other permissive license; record provenance and license.
- No Attack on Titan copyrighted art, logos, symbols, character likenesses, music, names, dialogue, or game files.
- No paid Meshy/Tripo services or paid asset dependencies.
- Generated reference/model assets must be original and tracked in an asset register with source, generation method, modifications, path, and rights status.
- Do not integrate an unverified or inaccessible binary asset. Check orientation, scale, skeleton, materials, animation clips, triangle count, and Android import.

## Engineering and delivery
- Use Conventional Commits.
- Bump project version and CHANGELOG for each phase release.
- Preserve the project structure and existing functionality.
- Update regression/structural tests when scene nodes, mesh resources, or animation bindings change.
- Android APK Build must PASS before declaring a phase complete.
- Distinguish CI/headless verification from physical-device testing. Never claim device testing unless it was actually performed.
- End phase handoffs with a HANDOFF BLOCK containing workflow URL, APK artifact, and tester checklist.
