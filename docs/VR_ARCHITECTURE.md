# DELTARUNE VR architecture (Quest 3)

## Goal

A native, standalone Meta Quest 3 experience built from the original DELTARUNE game project and legally obtained game data. This is a full VR conversion plan, not a Unity remake. Preserve the original narrative, timing, dialogue, battle rules, audio, save data, and 2D presentation wherever possible.

## Current repository state

This repository currently contains only its original README. No GameMaker project (.yyp), game source, assets, Android native project, or OpenXR implementation has been imported. The design below is therefore a target architecture, not a report of implemented features.

The previously inspected public DELTARUNE-related modding/decompilation material is incomplete and is not a substitute for the complete original project and game data. Chapter support must be driven by the actual project/data available; future chapters cannot be promised until their content and compatibility are verified.

## Runtime layers

1. **Original game layer** — retain the original GameMaker project logic, room transitions, scripts, objects, dialogue, battle state, audio, and save semantics.
2. **VR presentation layer** — provide a stereo world presentation while keeping original game state authoritative. Use a consistent world scale and comfortable locomotion; keep authored 2D scenes available as floating/curved panels where converting them would damage composition.
3. **OpenXR Android layer** — initialize the Android OpenXR loader using the Android activity/VM/context, discover the active runtime, handle session state and Android pause/resume, and wait for READY before beginning a session.
4. **Vulkan layer** — negotiate the runtime-compatible Vulkan instance/device through the supported OpenXR Vulkan extension path. Respect runtime-required extensions, graphics queue constraints, swapchain image ownership, and synchronization.
5. **Input layer** — map Quest Touch controllers to game actions with configurable bindings, dead zones, recentering, and a non-VR fallback.
6. **Build/package layer** — produce an Android ARM64 package, include the required native libraries and runtime loader, and validate installation/startup on Quest 3.

## Rendering milestones

- First prove that the existing game project can be built for Android ARM64 without VR.
- Establish an Android OpenXR instance, system, session, and lifecycle handling.
- Create runtime-owned stereo swapchains and submit valid frames.
- Connect per-eye view poses and FOV projection matrices to the presentation camera.
- Render actual game content independently for both eyes; a duplicated mono image is only a temporary bring-up test.
- Add depth/world placement selectively. Do not invent 3D geometry where original assets or gameplay semantics do not support it.
- Profile GPU/CPU frame time and thermal behavior on Quest 3.

## Gameplay/UI coverage

- Overworld: comfortable world placement, optional snap turning, and configurable locomotion.
- Battles: preserve the original turn order and SOUL/bullet-pattern rules; test a comfortable 2D battle arena before attempting spatialized patterns.
- Dialogue, menus, inventory, cutscenes, and HUD: preserve readability, timing, and input navigation.
- Save/load: preserve original save compatibility and test round trips between VR and non-VR builds.

## Acceptance criteria

A feature is not complete until it is built from the actual source, tested on device, and its result is recorded. Track each milestone with a commit, build log, and Quest 3 test result. Never label a placeholder or compile-only stub as working VR.
