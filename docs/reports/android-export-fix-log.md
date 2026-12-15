# Phase 1.5 Android export fix log

## Execution status

- Branch: feature/phase-1-5-android-export
- Base: main at 21ff9ee04dde647ac7313f9cd2649466b1bbd90c
- Android workflow: written, not triggered by the GitHub integration.
- Workflow dispatch capability: unavailable in the connected GitHub actions toolset.
- Failed Android export run URLs: none; no Android export workflow run has been started.
- APK/AAB: NOT RUN.
- aapt2 output: NOT RUN.
- Device test: NOT RUN - awaiting owner.

GitHub requires a workflow_dispatch workflow file on the default branch before it can be manually triggered. Since PR #2 remains unmerged, no owner click path is currently available. After the owner approves merging PR #2, use Actions tab > Android debug export > Run workflow > branch feature/phase-1-5-android-export.

## PR validation CI failures (push and pull_request events)

Every failed validation workflow (push or pull_request) observed during the multi-commit GitHub API update sequence is recorded below. The failures were not Android export runs.

| Workflow run | Result | Observed failing step and log evidence | Cause |
|---|---|---|---|
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640667549 | FAIL | Godot download step; `curl: (22) The requested URL returned error: 403` repeated after retries | Transient HTTP 403 from official Godot release asset download endpoint. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640687545 | FAIL | Validator log: `FAIL: forbidden association term` for three prohibited labels at docs/reports/phase-1-inspection.md:32 | Historical inspection report quoted the prohibited labels. The new exact-line allowlist intentionally did not exempt that report. The report sentence is being neutralized rather than restoring the broad exception. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640749490 | FAIL | Godot download step; repeated `curl: (22) ... 403` | Transient HTTP 403 from official Godot release asset download endpoint. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640761457 | FAIL | Validator log flagged the same three labels at docs/reports/phase-1-inspection.md:32 | Same historical-report false positive; exact allowlist policy is retained. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640772324 | FAIL | Validator log flagged the same three labels at docs/reports/phase-1-inspection.md:32 | Same historical-report false positive; exact allowlist policy is retained. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640795682 | FAIL | Validator log flagged the same three labels at docs/reports/phase-1-inspection.md:32 | Same historical-report false positive; exact allowlist policy is retained. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640882778 | FAIL | Validator log flagged the same three labels at docs/reports/phase-1-inspection.md:32 | Same historical-report false positive; exact allowlist policy is retained. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640894946 | FAIL | Validator log flagged the same three labels at docs/reports/phase-1-inspection.md:32 | Same historical-report false positive; exact allowlist policy is retained. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640903555 | FAIL | Validator log flagged the same three labels at docs/reports/phase-1-inspection.md:32 | Same historical-report false positive; exact allowlist policy is retained. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640911020 | FAIL | Godot download step; repeated `curl: (22) ... 403` | Transient HTTP 403 from official Godot release asset download endpoint. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49640934924 | FAIL | Validator log flagged the same three labels at docs/reports/phase-1-inspection.md:32 | Same historical-report false positive; exact allowlist policy is retained. |
| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641086683 | FAIL | Godot download step; `curl: (22) The requested URL returned error: 403` repeated after retries | Transient HTTP 403 from official Godot release asset download endpoint. |

An earlier successful push workflow is https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641287881 — SUCCESS. Log evidence: `Godot_v4.7.2-stable_linux.x86_64.zip: OK`; `4.7.2.stable.official.ed1daf0bf`; `PHASE1_TESTS: 8 passed, 0 failed, 8 total`; `A5_WRITE: master_volume=0.37 persisted`; `A5_READ: master_volume=0.37 restored in a separate process`; `PASS: repository validation completed; 51 tracked paths inspected`; and `PASS: negative self-test confirmed both injected violations are rejected`. The negative-test output explicitly logged the injected forbidden README term and fake `negative-test.keystore` as FAIL conditions, then the test itself returned PASS because both were rejected.

| https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641301240 | FAIL (pull_request) | Godot download step; HTTP 403 from both the GitHub asset API and the official browser download fallback after retries | Transient/host-side release asset access failure; the governance job still passed independently. |

The final current-head CI evidence is:
- Push workflow: https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641809167 — SUCCESS.
- Pull-request workflow: https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49641825143 — SUCCESS.
- Both runs tested commit f5b18af0bcffb875dca41081ec9235f3b1fc370c.
- Godot release checksum: `Godot_v4.7.2-stable_linux.x86_64.zip: OK`; version: `4.7.2.stable.official.ed1daf0bf`.
- Unit tests: `PHASE1_TESTS: 8 passed, 0 failed, 8 total`.
- A5: `A5_WRITE: master_volume=0.37 persisted`; `A5_READ: master_volume=0.37 restored in a separate process`.
- Governance: `PASS: repository validation completed; 51 tracked paths inspected`.
- A2-A5 assertions: lifecycle notification API, safe preset, ignore coverage, attribution and continuity all emitted PASS lines.
- Negative test: injected README forbidden term and `negative-test.keystore` were detected; `PASS: negative self-test confirmed both injected violations are rejected`.

The Godot import, all eight unit tests and both separate-process persistence scripts passed in the successful current-head runs. The governance step failed on the historical report wording; the negative self-test was skipped after that failure. The three Godot-download failures stopped before import/tests.

## Repair history and current state

The historical report sentence has been rewritten to describe the scan without reproducing prohibited labels. The validator has also been separated into an independent CI job so its normal and negative tests can complete even if the Godot release download job encounters a transient HTTP failure. Godot downloads now retry longer and fall back to the official release download URL; SHA512 verification remains mandatory. The validator retains a single exact allowlisted identity-rule sentence in docs/IDENTITY.md; the broad inspection-report exception was not restored.

No Android export repair rounds have been run. The six-round repair limit applies if an Android export run is later triggered and fails. Record every Android workflow run URL, exact failing step and cause below.

| Android export round | Workflow run URL | Failed step / log evidence | Cause | Fix commit |
|---|---|---|---|---|
| None | None | No Android workflow run exists | Workflow written, not triggered | None |

## Artifact safety

The workflow is designed to generate a temporary keystore in runner temp, mask the password, avoid repository secrets, and upload only the APK/AAB artifacts for seven days. The AAB is a throwaway-signed test artifact, not releasable.
