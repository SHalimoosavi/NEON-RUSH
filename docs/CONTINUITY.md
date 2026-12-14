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

Phase 1 — Project foundation. Implementation has been written to feature/phase-1-foundation through the GitHub connector. It is not considered complete until CI provides real passing evidence and the PR is reviewed.

## Completed work and evidence

- Repository inspection and visibility check: docs/reports/phase-1-inspection.md.
- Connector write test commit: 835d3b32727191272e269a8e82b0b20cee0e04fc.
- Godot project, scenes, core services, adapters, tests, validator and governance documents: written on feature branch. Await commit/PR evidence.
- No Godot import, test, Android export or physical-device run has been verified yet.

## Outstanding tasks

- Finish and inspect all Phase 1 files and workflows.
- Trigger PR validation; inspect logs and fix failures in new commits, up to six rounds.
- Confirm A1-A5 through CI logs.
- Confirm A6 through a green PR workflow URL.
- A7 Android export: NOT RUN unless the optional workflow is added and triggered with verified output.
- Verify A8 validator output.
- Review all documentation and identity rules.
- Owner review and merge only after acceptance criteria are satisfied.

## Known risks

- GDScript has not been executed locally; parser/type errors may remain.
- Save integrity and cross-process persistence are written but unexecuted.
- GitHub Actions download/checksum asset naming must be confirmed by the workflow at runtime.
- Android export toolchain and pinned SDK compatibility remain unverified.
- The provisional package identifier is not approved for first Play upload.

## Test results

All automated tests: NOT RUN at authoring time.  
Godot import: NOT RUN.  
Cross-process persistence: NOT RUN.  
Android export: NOT RUN.  
Physical-device test: NOT RUN.

## Architectural decisions

- JSON envelope with schema version and SHA-256 checksum.
- Temporary write, rolling backup, then rename replacement.
- Schema v0 to v1 migration path.
- Settings service persists through SaveService and emits change signals.
- Optional online capabilities use explicit unavailable null adapters.
- Custom headless test runner; no third-party test framework dependency.

## Exact next task

Read the first GitHub Actions validation run on the Phase 1 pull request, capture its URL and logs, and fix any failures in a new commit (maximum six fix rounds). Do not begin Phase 2.
