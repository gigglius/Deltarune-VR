# Quest 3 Android build

## Status

The repository does not yet contain a GameMaker project (.yyp) or game source. The Android workflow is a build runner path, not proof that an APK can currently be produced. The original project and required legally obtained game data must be supplied first.

## Required build host

GameMaker Android export depends on a compatible installed GameMaker IDE/runtime, an activated license with Android export access, and the Android SDK/NDK/JDK versions supported by that GameMaker release. A normal GitHub-hosted Ubuntu runner is not a substitute for this toolchain.

Configure a Windows x64 self-hosted GitHub Actions runner with these labels:

- `self-hosted`
- `windows`
- `x64`
- `gamemaker`

Install and configure the GameMaker release and Android export toolchain on that runner. Do not put license files, keystores, passwords, or signing keys in the repository.

## Repository variables

Set these Actions repository variables after importing the real project:

- `GM_IGOR_EXE`: absolute path to the GameMaker Igor command-line executable for the installed release.
- `GM_PROJECT`: repository-relative path to the project's `.yyp` file.
- `GM_ANDROID_ARGS_JSON`: JSON array of command-line arguments for that exact Igor/GameMaker release, including Android ARM64 target and output settings.

The exact Igor arguments vary by GameMaker release and project configuration. This workflow deliberately requires the arguments to be supplied and validated for the installed release rather than guessing a command line that could silently build the wrong target.

## Run

Open **Actions → Quest 3 Android** and manually dispatch it. Leave `run_android_build` disabled to run repository preflight only. Enable it only after the self-hosted runner and repository variables are configured.

The build script validates the project and tool paths, invokes Igor with the configured arguments, and searches the configured output directory for an APK. A successful job and APK artifact are required before claiming a build succeeded.

## Quest 3 validation

Install the produced APK on a Quest 3 and record:

- install and cold-start result;
- Android activity and OpenXR runtime initialization;
- headset session READY/begin/end and pause/resume;
- left/right eye rendering and frame submission;
- controller input;
- save/load compatibility;
- sustained performance and thermal behavior.

## Current blockers

1. Import the actual GameMaker project and required game data.
2. Confirm the source project can export to Android ARM64 without VR.
3. Configure and verify the GameMaker Android export toolchain.
4. Implement and test the native Android OpenXR/Vulkan bridge.
