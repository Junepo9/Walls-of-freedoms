# Developer State

## Current baseline
- Repository: https://github.com/Junepo9/Walls-of-freedoms
- Branch: `main`
- Baseline version: `0.1.4`
- Baseline code commit: `a2698952ee57ff8f4e6a645c58b74668497ef963`
- Bootstrap documentation commits: `964b56375474a711e237859c93148ea93821362f` (PROJECT_RULES.md) and `b8bbe51ce08adc7fb80b5c0382b96b62c513a8a9` (DEV_STATE.md).
- Bootstrap Android workflow #83 passed on `b8bbe51ce08adc7fb80b5c0382b96b62c513a8a9`: https://github.com/Junepo9/Walls-of-freedoms/actions/runs/51945392921. This was a docs-only baseline APK build, not a Phase 1A.4 build.
- Engine: Godot 4.8; Android target; Compatibility renderer.
- Completed: Phase 0 foundation and Phase 1A blockout/control/character progression through Phase 1A.3.

## Current implementation
- Primitive/procedural cadet scene in `scenes/character.tscn`.
- Character hierarchy and procedural gait in `scripts/character_visual.gd`; player/camera/input in `scripts/player_controller.gd`.
- Character local forward is +Z.
- Joystick auto-run threshold is 0.45: WALK <45% at 3.0 m/s; RUN >=45% at 8.0 m/s.
- No SPRINT button; JUMP retained; camera yaw/pitch orbit retained.
- Existing CI runs articulated character regression, structural/material checks, headless scene smoke, and Android APK export.

## Phase 1A.4 objective
Replace the blocky procedural cadet visual with an original, slim anime-style rigged GLB at `assets/characters/cadet.glb`, while preserving CharacterBody3D, collision, player controller, camera, HUD, joystick movement, jump, and +Z facing.

Required appearance: brown short jacket, white trousers, dark boots, dark hair, compact hip/thigh equipment boxes and twin canisters. No franchise marks or copied character design. Target approximately 1.75 m with feet at y=0. Target 8k–15k triangles and conservative materials/draw calls for Huawei Enjoy 9S.

## Asset pipeline status
- Blocked before model generation. Image-to-3D, Remesher, and Rigging editors were opened; they are interactive local-file editors. The reference-image generation attempt was blocked because the connected Scenario Free team requires a payment method to unlock its included Creative Units (no generation was charged). The remesher consumes a triangulated OBJ; rigging consumes an unrigged humanoid GLB in T/A-pose and exports a rigged GLB.
- No generated reference image, GLB, OBJ, rigged model, triangle-count report, or animation mapping has been committed or verified yet.
- Integration must wait for the actual exported rigged GLB. Do not substitute a guessed URL or claim pipeline completion.
- Once the model is supplied, verify its axis/scale/origin, skeleton names and joint placement, skin weights, material count, triangle count, and animation clips/test animation. Preserve procedural gait if clips are absent, by mapping the existing gait to imported skeleton bones only after validating bone names and transforms.

## Next actions
1. Generate an original full-body A-pose cadet reference and save the actual image file.
2. Generate a colored GLB with Image to 3D Model.
3. Export a triangulated OBJ for Remesher, reduce to approximately 8k–15k triangles, then convert/import the optimized result back to GLB if required.
4. Rig the optimized A-pose GLB with 3D Model Rigging; export the final rigged GLB.
5. Add `assets/characters/cadet.glb` and an asset provenance entry; integrate it into `scenes/character.tscn`.
6. Preserve +Z facing and the existing gait contract; map actual animation clips if present, otherwise bind procedural gait only after confirming imported skeleton bone names.
7. Add asset validation (triangle/material/skeleton/import checks), run character regression and headless scene smoke, bump to v0.1.5, and require Android APK Build PASS.
8. Update this file with actual commit, CI run, artifact, asset stats, and remaining device-test status.

## Verification policy
- No physical Huawei Enjoy 9S test has been performed by the developer.
- CI success does not establish Android device frame rate, visual quality, or input behavior.
