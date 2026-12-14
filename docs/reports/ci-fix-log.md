# CI fix log

No GitHub Actions runs have been inspected yet. The validation workflow is written and will run when the feature branch is pushed/updated or its pull request is opened.

| Round | Workflow run URL | Result | Cause | Fix commit |
|---|---|---|---|---|
| 1 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317519935; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317584914 | Failed | Checksum manifest named the original Godot asset, but the workflow had saved it as godot.zip. | 6ccb5bac4ea6db65690cb8a762d73a0e7a0903b7 |

Additional transient download failures were observed in https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317575162 and https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317613266 (curl HTTP 403 from the release asset endpoint). The workflow now retries downloads. | 4 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318043068; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318055115; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318064303; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318179013; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318193223 | Failed | SHA-256 mismatch persisted after sorting into a Dictionary. Replaced that approach with recursive canonical JSON serialization using explicitly sorted key strings. | 17a4c1bfce18f0aec1832d55a39b0095cf7dc680 |
| 5 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318154387 | Failed | Official release binary browser-download endpoint returned HTTP 403 on all retries. Changed downloads to GitHub's release-assets API endpoint with Accept: application/octet-stream. | 8c226cbeb7b3b6f7b17a52a644b91afc751635a7 |
| 6 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318274048 | Failed | Godot import passed; checksum still mismatched. Replaced dictionary-based serialization with a canonical payload JSON string and SHA-256 over those exact bytes; updated corruption and migration fixtures. | d1cc2e6935ce454d4b52bcfd9f55cfdde8c3451b; 9077ea221ad14bfa66a01940f71abfb3ee65223c |

Maximum repair rounds: six. Each repair must be a new commit; never force-push.
