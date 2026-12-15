# Phase 1.5 owner Android device test

**Status: NOT RUN - awaiting owner.** Do not fill PASS/FAIL until the APK has been installed and tested on a real Android device.

## 1. Obtain and install the APK

1. Open the successful Android debug export workflow run in GitHub Actions.
2. Download the artifact named `neon-rush-android-debug-<commit-sha>`.
3. Extract the artifact and locate the file ending in `-debug.apk`. Do not install the AAB.
4. Transfer the APK to the Android phone using USB or a trusted file-transfer method.
5. Open the APK using the phone's Files app or browser downloads.
6. If Android prompts, allow that specific file manager/browser to install unknown apps. Do not enable unknown-source installation globally.
7. Install the APK and launch NEON RUSH: Cyber City.

If an older build with the same package ID is installed and Android reports a signature conflict, uninstall the older test build first. This test APK is signed with a disposable CI key and is not an update-compatible release.

## 2. Test checklist

For every row, record PASS or FAIL and add a short observation. If not attempted, leave the result as NOT RUN.

| # | Test | Expected result | Result | Notes / screenshot |
|---|---|---|---|---|
| 1 | Install APK | Android installs without an error | NOT RUN - awaiting owner | |
| 2 | Launch app | App opens to the menu in landscape | NOT RUN - awaiting owner | |
| 3 | Version string | Version string is visible and matches the build | NOT RUN - awaiting owner | |
| 4 | Change each setting | Each available setting can be changed and saved | NOT RUN - awaiting owner | |
| 5 | Force-stop and relaunch | Changed settings persist after relaunch | NOT RUN - awaiting owner | |
| 6 | Press Home, wait 30 seconds, return | App resumes without a crash or corrupted UI | NOT RUN - awaiting owner | |
| 7 | Lock and unlock screen | App returns without a crash or lost settings | NOT RUN - awaiting owner | |
| 8 | Rotate device | App remains stable and respects the landscape setting | NOT RUN - awaiting owner | |

## 3. Device details

| Field | Owner entry |
|---|---|
| Device model | NOT RUN - awaiting owner |
| Android version | NOT RUN - awaiting owner |
| RAM | NOT RUN - awaiting owner |
| APK commit SHA | NOT RUN - awaiting owner |
| Workflow run URL | NOT RUN - awaiting owner |
| Test date | NOT RUN - awaiting owner |

## 4. Optional evidence

Attach screenshots for any failure or unexpected behavior. If ADB is available, capture a filtered log excerpt after reproducing the issue:

```bash
adb logcat -d -v time | grep -iE 'godot|neon|fatal|exception|crash'
```

Remove personal information before sharing logs. Do not share passwords, tokens, signing files or other secrets.

## 5. Owner result

Overall device result: **NOT RUN - awaiting owner**.

Owner notes:

- 
- 
- 

The device test is not passed until the owner supplies actual device details and results. Emulator-only checks do not count as a physical-device test.
