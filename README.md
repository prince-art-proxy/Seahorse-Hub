# Seahorse Hub

Seahorse Hub is a Roblox client-side QA and cheat-behavior test hub for private experiences you own or have explicit permission to test.

## Branding
- Official seahorse artwork: [assets/seahorse-logo.svg](assets/seahorse-logo.svg)
- Dark glass UI with neon-green accents, animated launcher and draggable window
- Exact ASCII watermark at the top of every Lua source file

## Included
- Overview, Visuals, Players and Settings panels
- Player highlights, display-name labels and distance labels
- Team filtering and live player list
- Floating launcher, RightShift toggle, animations and cleanup
- **StrongCheat** movement test profiles: Default, Sprint, HighJump and ExtremeMovement
- QA test workflow and installation documentation

## Install
1. Open a private Roblox experience you own or have permission to test.
2. Create a LocalScript under StarterPlayer > StarterPlayerScripts and copy in `src/SeahorseHub.client.lua`.
3. Add `src/modules/StrongCheat.lua` as a ModuleScript named `StrongCheat` under the same client container if you want to run the movement test profiles.
4. To display the exact logo, convert `assets/seahorse-logo.svg` to PNG, upload it through Roblox, and set `CONFIG.Logo` to the returned `rbxassetid://...` value. Until then, the UI displays an S fallback mark.
5. Test with Studio's Start Server and multiple test clients.

## StrongCheat usage
Require the module from a LocalScript and apply a named profile to your test character's Humanoid. Call `Restore(humanoid)` after each test. These profiles are deliberately client-side QA stimuli; server-side anti-cheat decisions must be measured separately.

## Scope
This project is for authorized testing only. It does not include an executor injector, protection bypass, or payload intended to exploit arbitrary third-party experiences.
