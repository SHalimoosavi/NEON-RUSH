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

## Results status before CI

This report must be updated after the pull-request CI run. Do not mark a CI-dependent check PASS without the run URL and log evidence.

| Area | Status | Evidence |
|---|---|---|
| A1 validator scans tracked files and has exact allowlist | Written; CI NOT RUN | tools/validate_repo.py |
| A1 negative self-test injects forbidden text and fake signing filename | Written; CI NOT RUN | tools/test_validate_repo_negative.py |
| A2 lifecycle API names | Godot 4.7 Node docs verified; menu _notification hook found in game/ui/main_menu.gd | docs/decisions/DECISIONS.md |
| A3 preset has no keystore path/password | Static source inspection; CI NOT RUN | export_presets.cfg |
| A3 ignore rules | Static source inspection; CI NOT RUN | .gitignore |
| A4 attribution and studio line | Updated; CI NOT RUN | README.md, CREDITS.md, docs/IDENTITY.md |
| A5 continuity exact next task | Updated; CI NOT RUN | docs/CONTINUITY.md |
| B1 JDK 17 setup | Workflow written; NOT RUN | .github/workflows/android-debug-export.yml |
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

- PR validation workflow URL: pending final run after the historical-report wording fix.
- Negative self-test log: pending final run. Earlier validator failures were caused by the three prohibited labels quoted in docs/reports/phase-1-inspection.md:32; that sentence has now been neutralized.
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

Owner triggers the Android debug export workflow, then installs the APK on a real Android phone and completes docs/testing/device-test-phase-1-5.md. Phase 2 remains blocked until Claude's separate specification is supplied and Phase 1.5 passes, or the owner approves a waiver recorded in docs/CONTINUITY.md.
