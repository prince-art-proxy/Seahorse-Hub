# Authorized anti-cheat QA workflow

## Goal
Use Seahorse Hub to inspect client-visible player states while evaluating StrongCheat in a private test place.

## Suggested test matrix
| Area | Test case | Expected server-side result |
|---|---|---|
| Movement | Normal walking and jumping | Allowed |
| Movement | Controlled speed/teleport test fixture | Rejected or flagged according to configured limits |
| Character | Respawn and character replacement | State resets cleanly |
| Teams | Teammate filtering enabled/disabled | UI filtering changes only; server permissions remain unchanged |
| Remotes | Valid and invalid argument fixtures | Server validates types, ranges, ownership and rate |
| Logging | Repeat each test with a unique run ID | One structured record per test |

## Safe test design
- Run tests only in a private experience you own or have permission to test.
- Use server-owned fixtures to create abnormal states; do not trust client claims.
- Keep test accounts and production player data separate.
- Log timestamp, user ID, test ID, server decision and reason.
- Measure false positives with ordinary movement and latency variation.
- Never rely on a client-side overlay as evidence that a server check passed.

## Logo setup
The repository logo is SVG. Convert it to a PNG before uploading it through Roblox Creator Dashboard, then set the returned asset ID in `CONFIG.Logo` in the client script.
