# Decision log

1. **Engine pin:** Godot 4.7.2 stable, GDScript-first. Exact pin is stored in .godot-version. The official 4.7.2 stable release exists. Do not auto-upgrade during this phase.
2. **Orientation:** Landscape. This is a racing game; the project setting uses orientation value 1. Godot 4.7 project-setting mapping has not been confirmed by an executed editor import; CI must validate it.
3. **Renderer:** Mobile renderer is the default. Compatibility fallback and device benchmarking are deferred; no performance claim is made.
4. **Save format:** Versioned JSON envelope in user:// with payload SHA-256, temporary file, one rolling backup, corruption fallback and v0-to-v1 migration.
5. **Test runner:** Minimal in-repository GDScript runner. No GUT dependency is introduced. Tests are written but unexecuted until CI.
6. **Adapter pattern:** Abstract-like RefCounted interfaces plus explicit Null implementations for leaderboard, ads and billing. Null implementations return status not_available.
7. **Android package ID:** Provisional io.github.shalimoosavi.neonrush. Owner approval is required before first Play upload; publication makes the identifier effectively permanent.
8. **Repository licence:** No LICENSE file and no open-source licence until the owner chooses one.
9. **Application lifecycle:** Godot 4.7 docs confirm NOTIFICATION_APPLICATION_PAUSED (2015), NOTIFICATION_APPLICATION_FOCUS_OUT (2017), and NOTIFICATION_WM_GO_BACK_REQUEST (1007). The application lifecycle save hook uses these names.
10. **API verification boundary:** Godot 4.7 documentation was reachable for lifecycle notifications and DirAccess file operations. The full GDScript implementation has not been executed. Any parser, static typing, or runtime API issue remains unverified until CI. This is not a claim of successful import.

## Proposals

No locked decision has been changed. If a technical conflict appears, document evidence in docs/decisions/PROPOSALS.md and obtain written owner approval before changing a lock.
