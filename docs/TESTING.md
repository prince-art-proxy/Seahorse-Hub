# Seahorse Hub / StrongCheat test workflow

## Roles
- **Seahorse Hub** is the main UI and testing hub.
- **StrongCheat** is a cheat-behavior test module inside the hub. It is not the anti-cheat.
- Your game's anti-cheat is the system under test.

## StrongCheat movement profiles
| Profile | WalkSpeed | JumpPower | Purpose |
|---|---:|---:|---|
| Default | 16 | 50 | Baseline behavior |
| Sprint | 28 | 50 | Speed validation |
| HighJump | 16 | 90 | Jump validation |
| ExtremeMovement | 40 | 110 | Boundary/alert validation |

Use these only in a private test experience. Record whether the game's anti-cheat allows, flags, or blocks each controlled test. Restore the Humanoid values after each run.

## Suggested test matrix
- Baseline: ordinary movement should not be flagged.
- Sprint: confirm configured movement thresholds.
- HighJump: confirm vertical movement validation.
- ExtremeMovement: confirm alert/block behavior and logging.
- Respawn: verify test state is reset and no stale overlays remain.
- Multiple clients: verify player list and visual overlays update correctly.

## Important
Client-side changes are only test stimuli. The anti-cheat should make authoritative decisions on the server. Do not use client-side success messages as proof that a server check passed.
