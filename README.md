# Seahorse Hub

A Roblox anti-cheat QA companion for private experiences you own or have explicit permission to test.

## Branding
- Seahorse silhouette logo (black seahorse on white).
- Dark glass interface with neon-green accents.
- The exact original ASCII watermark is preserved at the top of the Lua source.

## Current build
- Glass-inspired UI with animated accents.
- Overview, Visuals, Players and Settings tabs.
- Player highlights, display-name and distance overlays inside the current experience.
- Team filtering, player list, floating launcher and RightShift toggle.
- Cleanup of visual instances and event connections.

## Install
1. Open your own Roblox experience in Roblox Studio.
2. Add a LocalScript under StarterPlayer > StarterPlayerScripts.
3. Copy src/SeahorseHub.client.lua into it.
4. Upload the seahorse logo as a Roblox image asset and set CONFIG.Logo to its rbxassetid value.
5. Test in a private server or Studio test session.

## Anti-cheat testing
Use this hub as a client-side QA companion alongside server-side test fixtures in your own game. Client UI state is not authoritative. StrongCheat should validate movement, combat, inventory, remote requests and other important gameplay rules on the server, and record test outcomes in server logs.

This repository does not provide an executor injector, anti-cheat bypass, or payload intended to exploit arbitrary third-party experiences. Test only in places where you have permission.

## Controls
- RightShift toggles the window.
- Floating launcher toggles the window.
- Drag the sidebar to move the window.
