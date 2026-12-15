# Phase 1.5 audit and export report

## Inspection

- Repository: SHalimoosavi/NEON-RUSH (public).
- Expected main HEAD: 21ff9ee04dde647ac7313f9cd2649466b1bbd90c.
- Observed main HEAD: 21ff9ee04dde647ac7313f9cd2649466b1bbd90c.
- Existing branches: main; feature/phase-1-foundation.
- Existing open PRs at inspection: none.
- New branch: feature/phase-1-5-android-export, created from the expected main HEAD.
- export_presets.cfg: absent at inspection; added in this phase.
- Stale continuity/roadmap/README state found and corrected in this branch.

## Final results

The statuses below are supported by GitHub Actions push and pull-request runs on the final reported branch head. See the cited run URLs and log evidence.

| Area | Status | Evidence |
|---|---|---|
| A1 validator scans tracked files and has exact allowlist | PASS | Run 49641825143: `PASS: repository validation completed; 51 tracked paths inspected`; no forbidden associations/signing files/secrets. |
| A1 negative self-test injects forbidden text and fake signing filename | PASS | Run 49641825143: injected README term and `negative-test.keystore` both logged as expected FAIL detections; self-test ended `PASS: negative self-test confirmed both injected violations are rejected`. |
| A2 lifecycle API names | PASS | Run 49641825143: lifecycle source/documentation assertion PASS. Godot 4.7 Node class reference confirms values 2015, 2017 and 1007; game/ui/main_menu.gd calls SaveService.save_current(). |
| A3 preset has no keystore path/password | PASS | Run 49641825143: `PASS: Android export presets contain no keystore path or password`. |
| A3 ignore rules | PASS | Run 49641825143: `PASS: .gitignore covers Godot cache, signing files, Android/build directories and APK/AAB outputs`. |
| A4 attribution and studio line | PASS | Run 49641825143: `PASS: creator attribution and exact studio/publisher status are present in README, CREDITS and IDENTITY`. |
| A5 continuity exact next task | PASS | Run 49641825143: `PASS: continuity records the exact Phase 1.5 next task`. |
| B1 JDK 17 setup | Workflow written; NOT RUN (workflow_dispatch blocked until default-branch merge) | .github/workflows/android-debug-export.yml |
| B2 SDK package install | Workflow written; NOT RUN; Godot 4.7/4.8 docs discrepancy recorded | docs/decisions/DECISIONS.md |
| B3 official editor/templates SHA512 | Workflow written; NOT RUN | Android workflow |
| B4 headless editor settings | Workflow written; NOT RUN | Android workflow |
| B5 throwaway keystore | Workflow written; NOT RUN | Android workflow |
| B6 Gradle build template | Workflow written; NOT RUN | Android workflow |
| B7 APK and AAB export | NOT RUN | No dispatch |
| B8 aapt2/AAB checks | NOT RUN | No dispatch |
| B9 artifact upload | Workflow written; NOT RUN | No dispatch |
| Device test | NOT RUN - awaiting owner | docs/testing/device-test-phase-1-5.md |

## CI evidence to add

- Successful push validation: https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641809167 — SUCCESS.
- Successful PR validation: https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641825143 — SUCCESS.
- Both runs tested final branch head f5b18af0bcffb875dca41081ec9235f3b1fc370c.
- Negative self-test log: PASS. Earlier validator failures were caused by the three prohibited labels quoted in docs/reports/phase-1-inspection.md:32; that sentence has now been neutralized.
- Android workflow URL: pending owner dispatch.
- aapt2 output: pending owner dispatch.

## Risks and unverified items

- Godot 4.7 docs specify Android platform 35/build-tools 35.0.1/NDK 28.1.13356709/CMake 3.10.2.4988404. The workflow uses the documented NDK/CMake and installs platform 36/build-tools 36.1.0 as additional packages for targetSdk 36; that newer platform/build-tools combination appears in Godot 4.8 docs. Godot 4.7.2 compatibility remains unverified until workflow execution.
- Lifecycle save hook exists in game/ui/main_menu.gd; actual Android notification delivery/save behavior remains unverified.
- AAB bundletool validation is not included without a checksum-verified official bundletool binary; workflow reports AAB structurally unverified.
- Physical-device behavior is not known until owner testing.
- Package ID remains provisional and requires owner approval before Play upload.

## Identity check

Created/developed by Syed Ali Hasan Moosavi; ownership 100%; intended revenue entitlement 100% after platform fees, taxes and legal obligations. Studio/publisher not assigned. No keystore, password, release identity or third-party company identity is committed.

## Exact next task

Owner reviews PR #2 and decides whether to merge it; GitHub requires the workflow_dispatch file to exist on the default branch before it can be triggered. After approval/merge, owner runs the Android debug export workflow, then installs the APK on a real Android phone and completes docs/testing/device-test-phase-1-5.md. Phase 2 remains blocked until Claude's separate specification is supplied and Phase 1.5 passes, or the owner approves a waiver recorded in docs/CONTINUITY.md.
