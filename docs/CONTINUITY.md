# NEON RUSH continuity

> Future sessions: do not restart completed work or change locked decisions without the owner's written approval. Inspect this file and the current branch/PR before acting.

## Project identity

NEON RUSH: Cyber City. Created and developed by Syed Ali Hasan Moosavi. Ownership is 100% Syed Ali Hasan Moosavi. Revenue entitlement is 100% intended for the owner after platform fees, taxes and legal obligations. Studio/publisher: not assigned. No association with any other named company, studio or game franchise is authorized. See docs/IDENTITY.md for the locked identity block.

## Locked concept and technology

- Independent Android 3D arcade racing game.
- Godot 4.7.2 stable pinned in .godot-version; GDScript-first.
- Mobile renderer; landscape orientation.
- Target SDK 36; minimum SDK 24.
- Offline-first. No online SDKs or backend.
- No paid services, credentials, third-party assets or recurring infrastructure.
- No repository licence selected.
- No secrets, keystores or signing credentials committed.

## Repository structure

- game/core: configuration, persistence, settings, logging.
- game/services: optional integration adapter interfaces and null adapters.
- game/ui and game/scenes: menu and settings shell.
- data: future data resources.
- assets: asset register; no game assets included.
- tests: headless persistence and adapter tests.
- tools: repository validation and negative self-test.
- docs: governance, decisions, roadmap, device test kit and reports.
- .github/workflows: validation and manually triggered Android export.

## Current phase and branch

Phase 1 is merged to main. Merge commit and main HEAD: 21ff9ee04dde647ac7313f9cd2649466b1bbd90c.

Phase 1.5 branch: feature/phase-1-5-android-export, created from that exact main commit. PR #2 is to remain open and unmerged. The Android export workflow is workflow_dispatch-only. GitHub requires a workflow_dispatch file to exist on the default branch before the Run workflow button/API can trigger it. Because PR #2 is intentionally unmerged, the workflow cannot yet be dispatched from this feature branch. After the owner approves merging the PR, use Actions > Android debug export > Run workflow > branch feature/phase-1-5-android-export.

## Phase 1 evidence

- Final push CI: https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49326546045 — SUCCESS.
- Final pull-request CI: https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49326557472 — SUCCESS.
- Godot 4.7.2 official download and SHA512 verification: PASS.
- Headless import: PASS.
- Unit tests: 8 passed, 0 failed.
- A5 separate-process settings persistence: PASS.
- Repository governance validator: PASS.
- Android export and physical-device test were NOT RUN in Phase 1.

## Phase 1.5 execution status

- Validator tracked-file scope, negative self-test, lifecycle source audit, safe Android preset, ignore rules, attribution and exact next-task checks: CI PASS on current-head push run https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641809167 and PR run https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641825143 (51 tracked paths; 8/8 tests; A5 separate-process write/read; negative self-test rejects both injected violations).
- Lifecycle API documentation audit: PASS at source/documentation level. game/ui/main_menu.gd saves on Godot 4.7 pause, focus-out and Android Back notifications; actual device delivery remains unverified.
- Android export_presets.cfg: written with provisional package ID and no keystore paths/passwords.
- .gitignore: covers keystore/jks/p12, Android build, build output, Godot cache and APK/AAB outputs.
- Android debug export workflow: written, workflow_dispatch-only, no secrets. NOT TRIGGERED.
- APK/AAB exports: NOT RUN.
- aapt2 metadata output: NOT RUN.
- AAB bundletool verification: NOT RUN; if workflow succeeds without bundletool, it must report AAB structurally unverified.
- Owner physical-device test: NOT RUN - awaiting owner.

## Open owner decisions

See docs/OWNER_DECISIONS.md: repository licence, final package ID, Play Console account and creation date, ads in v1.0 versus v1.1, public developer name, and privacy-policy hosting.

## Exact next task

Owner: review PR #2 and decide whether to merge it. GitHub will expose the workflow_dispatch button only after the workflow file exists on main. Once merged, open Actions > Android debug export > Run workflow > select branch feature/phase-1-5-android-export. Then install the generated debug APK on a real Android phone and complete every row in docs/testing/device-test-phase-1-5.md. Return the workflow URL/logs and completed device table (plus optional screenshots/logcat).

Phase 2 may begin only after Claude's separate Phase 2 specification is supplied AND Phase 1.5 has PASS evidence, or the owner explicitly approves a waiver recorded here. Do not begin Phase 2 before both gates are satisfied.
