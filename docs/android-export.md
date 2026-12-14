# Android export readiness

Status: NOT RUN. The connector-only execution environment cannot execute Godot, Java, Android SDK tools or export templates. The optional Android export workflow is intentionally deferred until the required validation workflow is green.

## Required prerequisites

- Godot 4.7.2 stable editor/standard binary.
- Matching Godot 4.7.2 Android export templates.
- A JDK version supported by the pinned Godot 4.7 Android export documentation.
- Android SDK platform 36.
- Android build-tools 36.1.0.
- Android NDK 29 (select the exact installed 29.x revision documented for the pinned Godot build).
- Android command-line tools and sdkmanager.

## SDK setup command template

After installing Android command-line tools and setting ANDROID_HOME, inspect available packages and install the required platform/build tools:

    sdkmanager --list
    sdkmanager "platform-tools" "platforms;android-36" "build-tools;36.1.0"

Select the exact NDK 29 revision shown as supported by the pinned Godot 4.7 export documentation, then install it using:

    sdkmanager "ndk;<verified-29.x-revision>"

Install matching Android export templates from the Godot 4.7.2 editor's export-template manager or the official 4.7.2 template package. Do not substitute templates from another Godot version.

The provisional package ID is io.github.shalimoosavi.neonrush; owner approval is required before first Play upload. No signing credentials or keystores are stored in this repository. Generate debug signing material only in a disposable CI job. Release signing remains out of scope.

No Android export workflow has been added or triggered. A7 remains NOT RUN.
