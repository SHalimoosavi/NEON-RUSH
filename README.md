# NEON RUSH: Cyber City

NEON RUSH: Cyber City is an independent futuristic 3D arcade racing game for Android. The current repository contains the Phase 1 foundation: a Godot project shell, boot/menu/settings UI, offline persistence, inactive optional-service adapters, tests and repository governance checks. Gameplay systems are not yet implemented.

**Created and developed by Syed Ali Hasan Moosavi**  
**Ownership:** 100% Syed Ali Hasan Moosavi  
**Revenue entitlement:** 100% intended for the owner, after platform fees, taxes and legal obligations  
**Studio/publisher: not assigned**

Copyright (c) 2026 Syed Ali Hasan Moosavi. All rights reserved.

## Technology and scope

- Godot 4.7.2 stable, GDScript-first.
- Android target; Mobile renderer; landscape orientation.
- Offline-first. No online SDKs or backend.
- No third-party game art, audio or gameplay assets are included.
- No repository licence has been selected. No LICENSE file is present.

## Build and test

The project is pinned in `.godot-version`. Use the matching Godot 4.7.2 editor binary and export templates.

Headless import:

    godot --headless --editor --path . --import --quit

Headless tests:

    godot --headless --path . --script res://tests/run_tests.gd

Cross-process settings persistence:

    godot --headless --path . --script res://tests/persistence_write.gd
    godot --headless --path . --script res://tests/persistence_read.gd

Repository governance checks:

    python3 tools/validate_repo.py
    python3 tools/test_validate_repo_negative.py

The Phase 1 import, eight unit tests, separate-process persistence and repository validator have passing GitHub Actions evidence recorded in docs/reports/ci-fix-log.md. The negative validator self-test and additional Phase 1.5 governance assertions passed in GitHub Actions run https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641825143.

## Android export status

The Android export presets and a manually triggered workflow are being introduced in Phase 1.5. GitHub requires the workflow file on the default branch before manual dispatch is enabled; because PR #2 remains unmerged, Android APK/AAB export is **NOT RUN**. Any resulting CI APK/AAB is a debug/throwaway-signed test artifact, not a releasable build.

## Documentation

- Project identity: docs/IDENTITY.md
- Continuity: docs/CONTINUITY.md
- Roadmap: docs/ROADMAP.md
- Decisions: docs/decisions/DECISIONS.md
- Owner decisions: docs/OWNER_DECISIONS.md
- Android export: docs/android-export.md
- Device test kit: docs/testing/device-test-phase-1-5.md
- Asset licensing: assets/ASSETS.md
