# Android export proof

## Current status

Workflow written, not triggered. APK/AAB export: NOT RUN. Physical-device test: NOT RUN - awaiting owner.

The workflow is .github/workflows/android-debug-export.yml. It is manually triggered only; it does not run on push or pull request. If the GitHub integration cannot dispatch it, use Actions > Android debug export > Run workflow and select feature/phase-1-5-android-export.

## Toolchain and documented discrepancy

Godot 4.7's Android export documentation recommends OpenJDK 17 and lists Android platform 35, build-tools 35.0.1, NDK r28b (28.1.13356709) and CMake 3.10.2.4988404. Godot 4.8 documentation lists platform 36, build-tools 36.1.0, NDK 29.0.14206865 and CMake 3.22.1.

The project has a locked targetSdk 36. The workflow installs the Godot 4.7-documented NDK 28.1.13356709 and CMake 3.10.2.4988404, plus the Godot 4.7 documented platform 35/build-tools 35.0.1 and the platform 36/build-tools 36.1.0 packages needed for targetSdk 36 and aapt2 verification. NDK 29 is not selected because Godot 4.7.2 documentation specifies NDK 28.1.13356709. Platform 36/build-tools 36.1.0 are documented on the Godot 4.8 page, not the pinned Godot 4.7 page. Compatibility with Godot 4.7.2 must be established by a successful export run; it is not assumed.

## Workflow design

- Downloads the official Godot 4.7.2 Linux editor and matching standard export templates from godotengine/godot-builds.
- Verifies both downloads against the release's official SHA512-SUMS.txt.
- Installs templates into the 4.7.2.stable export-template directory.
- Configures Java SDK and Android SDK paths in headless editor settings.
- Generates a temporary CI keystore in runner temp with a random, masked password.
- Installs the Android Gradle build template as part of the first export.
- Exports a Gradle debug APK and a release-mode AAB signed with the disposable CI key.
- Uses aapt2 to print and assert APK package name, version, min SDK, target SDK and arm64-v8a ABI.
- Checks AAB ZIP integrity and expected base manifest/ABI entries. Unless a checksum-verified official bundletool is later added, it reports: **AAB structurally unverified**.
- Uploads both outputs as artifacts named with the source commit SHA, retained for seven days.
- Does not use repository secrets or persist signing material.

## Artifact warning

These are debug/throwaway-signed test artifacts only. The AAB is not a production release and must never be uploaded to Play Console. The temporary keystore is not uploaded or committed. No release keystore or production signing identity is created.

## Presets

export_presets.cfg contains two presets using the Gradle build path:
- Android APK: export format 0, debug export.
- Android AAB: export format 1, release-mode export.

Both use provisional package ID io.github.shalimoosavi.neonrush, min SDK 24, target SDK 36 and arm64-v8a only. The preset contains no keystore path or password. Final package ID remains an owner decision before any Play upload.
