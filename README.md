# NEON RUSH: Cyber City

NEON RUSH: Cyber City is a futuristic cyberpunk 3D arcade racing game being developed for Android. The intended experience focuses on accessible arcade driving, drifting and nitro across stylized city districts; gameplay systems are not yet implemented.

**Status:** Phase 1 foundation written; Godot import, tests and CI validation are pending. No playable gameplay is claimed.

**Created and developed by Syed Ali Hasan Moosavi**

Copyright (c) 2026 Syed Ali Hasan Moosavi. All rights reserved.

## Technology

- Godot 4.7.2 stable, GDScript-first.
- Android is the target platform; AAB export readiness is a later Phase 1 verification task.
- Offline-first architecture. Online integrations are intentionally inactive.
- No third-party art, audio or gameplay assets are included.

## Build and test

The project is pinned in .godot-version. Use the matching Godot 4.7.2 editor/standard binary.

Headless import:

    godot --headless --editor --path . --import --quit

Headless tests:

    godot --headless --path . --script res://tests/run_tests.gd

Cross-process settings persistence:

    godot --headless --path . --script res://tests/persistence_write.gd
    godot --headless --path . --script res://tests/persistence_read.gd

Repository governance validation:

    python3 tools/validate_repo.py

These commands are documented but have not yet been executed in this connector-only environment. Treat all build and test results as NOT RUN until GitHub Actions logs prove otherwise.

## Documentation

- Project identity: docs/IDENTITY.md
- Continuity: docs/CONTINUITY.md
- Roadmap: docs/ROADMAP.md
- Decisions: docs/decisions/DECISIONS.md
- Owner decisions: docs/OWNER_DECISIONS.md
- Android export: docs/android-export.md
- Asset licensing: assets/ASSETS.md

No repository licence has been selected by the owner. Do not add a LICENSE file.
