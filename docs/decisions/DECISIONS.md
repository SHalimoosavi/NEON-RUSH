# Decision log

1. **Engine pin:** Godot 4.7.2 stable, GDScript-first. Exact pin is stored in .godot-version. Do not auto-upgrade during this phase.
2. **Orientation:** Landscape. The project setting uses orientation value 1. Actual device behavior remains untested until the owner reports results.
3. **Renderer:** Mobile renderer is the default. Compatibility fallback and device benchmarking are deferred; no performance claim is made.
4. **Save format:** Versioned JSON envelope in user:// with payload SHA-256, temporary file, one rolling backup, corruption fallback and v0-to-v1 migration.
5. **Test runner:** Minimal in-repository GDScript runner. No GUT dependency is introduced.
6. **Adapter pattern:** Abstract-like RefCounted interfaces plus explicit Null implementations for leaderboard, ads and billing. Null implementations return status not_available.
7. **Android package ID:** Provisional io.github.shalimoosavi.neonrush. Owner approval is required before first Play upload; publication makes the identifier effectively permanent.
8. **Repository licence:** No LICENSE file and no open-source licence until the owner chooses one.
9. **Lifecycle saving API verification:** Godot 4.7 Node documentation (https://docs.godotengine.org/en/4.7/classes/class_node.html) confirms NOTIFICATION_APPLICATION_PAUSED (2015), NOTIFICATION_APPLICATION_FOCUS_OUT (2017), and NOTIFICATION_WM_GO_BACK_REQUEST (1007). The Android pause/quit behavior is also described at https://docs.godotengine.org/en/4.7/tutorials/inputs/handling_quit_requests.html. game/ui/main_menu.gd implements _notification(what) and calls SaveService.save_current() for all three. The API names and values are verified against the Godot 4.7 Node class reference; actual Android lifecycle delivery and save completion remain unverified until CI/device execution.
10. **Android toolchain version discrepancy:** Godot 4.7's published Android export page lists JDK 17, Android platform 35, build-tools 35.0.1, NDK r28b (28.1.13356709), and CMake 3.10.2.4988404. Godot 4.8 documentation lists platform 36, build-tools 36.1.0, NDK 29.0.14206865, and CMake 3.22.1. The workflow installs the Godot 4.7-documented NDK/CMake and platform 35/build-tools 35.0.1, plus platform 36/build-tools 36.1.0 because the locked targetSdk is 36 and aapt2 verification uses build-tools 36.1.0. NDK 29 is not selected because it is not the version documented for Godot 4.7.2. The platform/build-tools combination beyond the 4.7 page must be proven by the manual export run.
11. **Android export format:** Godot 4.7 documents Gradle builds for AAB output. Two tracked, credential-free Android presets are used: Gradle APK (format 0) and Gradle AAB (format 1). Signing paths and passwords are supplied only at runtime by the manual CI job.
12. **AAB verification boundary:** Unless a checksum-verified official bundletool binary is added, the workflow checks ZIP integrity and expected bundle manifest/ABI entries only. It must report the AAB as structurally unverified rather than claiming bundletool validation.
13. **Lifecycle behavior boundary:** Phase 1 already contains a menu-node lifecycle save hook for application pause, focus-out and Android Back. Phase 1.5 adds no new lifecycle behavior. Actual pause/resume, lock/unlock and rotation are owner-run tests documented in the Phase 1.5 device kit.

## Proposals

No locked decision has been changed. If a technical conflict appears, document evidence in docs/decisions/PROPOSALS.md and obtain written owner approval before changing a lock.
