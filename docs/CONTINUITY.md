# NEON RUSH continuity

> Future sessions: do not restart completed work or change locked decisions without the owner's written approval. Inspect this file and the current branch/PR before acting.

## Project identity

NEON RUSH: Cyber City. Created and developed by Syed Ali Hasan Moosavi. 100% owner ownership and intended revenue entitlement, subject to legal obligations and platform deductions. Studio/publisher not assigned. See docs/IDENTITY.md for the locked identity block.

## Locked concept and technology

- Independent Android 3D arcade racing game.
- Godot 4.7.2 stable pinned in .godot-version; GDScript-first.
- Mobile renderer default; no benchmark-based renderer decision in Phase 1.
- Landscape orientation.
- Offline-first. Online adapters are null/inactive; no online SDKs or backend.
- No paid services, credentials, third-party assets or recurring infrastructure.
- No repository licence selected.

## Repository structure

- game/core: configuration, persistence, settings, logging.
- game/services: optional integration adapter interfaces and null adapters.
- game/ui and game/scenes: menu and settings shell.
- data: future data resources.
- assets: asset register; no game assets included.
- tests: headless persistence and adapter tests.
- tools: repository validation.
- docs: governance, decisions, roadmap and reports.
- .github/workflows: CI validation.

## Current phase

Phase 1 — Project foundation. PR #1 is open from feature/phase-1-foundation into main. It is not complete or approved. Do not merge until all acceptance criteria have evidence and the owner reviews it.

## Completed work and evidence

- Repository inspection and visibility check: docs/reports/phase-1-inspection.md.
- Connector write test commit: 835d3b32727191272e269a8e82b0b20cee0e04fc.
- Godot 4.7.2 official release exists; GitHub Actions verified the downloaded asset against the official SHA512-SUMS.txt.
- Godot 4.7.2 headless import passed: workflow run https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318526265.
- All eight headless unit tests passed in that run: save/load round trip, checksum mismatch detection with backup fallback, corrupted-main backup recovery, interrupted-write safety, v0-to-v1 migration, settings clamp/persist, null adapter unavailability and non-empty version.
- Cross-process settings persistence did not run successfully: persistence_write.gd failed compilation because SettingsService is not a recognized identifier in --script mode. See run https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318526265.
- CI fix history and every observed failed workflow URL: docs/reports/ci-fix-log.md.

## Outstanding tasks

- Fix the A5 persistence harness by explicitly instantiating SaveService and SettingsService in each --script process rather than referring to autoload singleton identifiers. Do this in a new commit; do not exceed the six-round repair limit already reached in this execution.
- Rerun CI and capture the two-process write/read output.
- Run tools/validate_repo.py in CI and capture its output. It was skipped after A5 failed.
- Obtain a green pull_request workflow run.
- A7 Android export: NOT RUN; no export workflow was added because validation is not green.
- Review the project UI and all identity/governance files.
- Owner review and merge only after all acceptance criteria pass.

## Known bugs and risks

- A5 test harness compile error: Identifier not found: SettingsService in tests/persistence_write.gd when run with --script.
- Save/load checksum and recovery tests now pass 8/8 in the latest observed test run.
- Repository validator has not yet executed in CI.
- Android export toolchain and package settings remain unverified.
- The provisional package identifier is not approved for first Play upload.
- Physical-device test: NOT RUN.

## Test results

- Godot 4.7.2 headless import: PASS, run 49318526265.
- Headless unit tests: PASS, 8 passed / 0 failed, run 49318526265.
- Cross-process settings persistence: FAIL, script compile error, run 49318526265.
- Repository validator: NOT RUN (skipped after A5 failure).
- Android export: NOT RUN.
- Physical-device test: NOT RUN.

## Architectural decisions

- JSON envelope with canonical payload_json text and SHA-256 over the exact UTF-8 payload bytes.
- Temporary write, rolling backup, then rename replacement.
- Schema v0 to v1 migration path.
- Settings service persists through SaveService and emits change signals.
- Optional online capabilities use explicit unavailable null adapters.
- Custom headless test runner; no third-party test framework dependency.

## Exact next task

Fix the A5 cross-process persistence scripts to instantiate SaveService and SettingsService explicitly in both processes, then rerun the Phase 1 CI workflow. Do not begin Phase 2.
