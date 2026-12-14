# CI fix log

The initial six repair rounds and their failures are preserved below. The owner subsequently explicitly authorized a focused A5 follow-up and the validator correction; those follow-up commits and final green runs are recorded after the historical log.

| Round | Workflow run URL(s) | Result and cause | Fix commit(s) |
|---|---|---|---|
| 1 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317519935; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317584914 | Failed: checksum manifest referenced the original Godot asset name, while download was saved as godot.zip. | 6ccb5bac4ea6db65690cb8a762d73a0e7a0903b7 |
| 2 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317575162; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317613266; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317658036; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317667421; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317677656 | Failed: transient HTTP 403s on release download and strict version equality rejected the official build suffix 4.7.2.stable.official.ed1daf0bf. | 682c7807b47c445cd7a049946641c85efffe43dd |
| 3 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317782067; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317791433; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317804638; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317928721; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317939341; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49317951585; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318043068; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318055115; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318064303; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318179013; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318193223; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318274048 | Failed: Godot import passed, but save integrity tests detected checksum mismatch because serializing Dictionary payloads did not preserve a deterministic byte representation. | 95624ebb4a76266acd1819a55a527661bd004ed3; 17a4c1bfce18f0aec1832d55a39b0095cf7dc680 |
| 4 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318154387; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318297338 | Failed: GitHub browser release asset endpoint returned HTTP 403 after retries. Switched to the GitHub release-assets API with Accept: application/octet-stream; later runs downloaded and verified the binary successfully. | 8c226cbeb7b3b6f7b17a52a644b91afc751635a7 |
| 5 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318397408; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318409871; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318417844; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318433267; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318444888; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318454841 | Failed: updated payload_json envelope required matching test fixtures; then checksum mismatch detection test incorrectly expected no load even though the service correctly recovered the valid rolling backup. | d1cc2e6935ce454d4b52bcfd9f55cfdde8c3451b; 9077ea221ad14bfa66a01940f71abfb3ee65223c; 8a4808cde921ef02aefb0c91043368736e4834df |
| 6 | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318526265; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318546438; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318960022; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49318974866; https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49319122274 | Unit tests passed 8/8 and Godot import passed. A5 then failed because tests/persistence_write.gd uses the SettingsService autoload identifier under --script, where the identifier is not registered: Compile Error: Identifier not found: SettingsService. The six-round limit has been reached; no further repair was attempted. | No fix commit (blocked at repair limit) |

## Owner-authorized follow-up after the initial six repair rounds

| Commit | Change | Evidence |
|---|---|---|
| b550b15a4fa329f4ee4f857dbd7c6313ab829477 | A5 writer explicitly instantiates SaveService and SettingsService. | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49326133080 |
| 1b4ad900ac056ed5d7d3b6395e639bc09ce3c480 | A5 reader explicitly instantiates SaveService and SettingsService in its separate process. | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49326137735 |
| 17a04987f230bb7ac0032cf4e3f8aa349f1356e1 | Validator constructs forbidden strings from adjacent literals to avoid matching its own policy constants. | https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49326300645 |

The first A5 run and the follow-up run both reached A5 successfully. The second exposed a validator self-match: its forbidden identity constants were being scanned as if they were project attribution. That was corrected without changing the actual terms or allowed exceptions.

## Final current evidence

- Final push workflow: https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49326300645 — SUCCESS.
- Final pull-request workflow: https://github.com/SHalimoosavi/NEON-RUSH/actions/runs/49326318775 — SUCCESS.
- Godot 4.7.2 release download and SHA512 verification: PASS.
- Godot headless import: PASS.
- Phase 1 unit tests: 8 passed, 0 failed.
- A5 separate-process persistence: PASS.
- Repository validator: PASS.
- Android export: NOT RUN; no export workflow or signing material was added.
- Physical-device test: NOT RUN.

The initial six-round limit is a historical record. The subsequent A5 and validator work was performed only after the owner's explicit follow-up instruction. Phase 2 has not started.
