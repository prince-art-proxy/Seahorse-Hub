# Seahorse Hub

**Seahorse Hub** is a Roblox client-side visual QA companion for private experiences you own or have explicit permission to test.

## Branding
- Official black seahorse silhouette: [assets/seahorse-logo.svg](assets/seahorse-logo.svg)
- Dark glass interface, neon-green accents, animated launcher and draggable window
- Required original ASCII watermark at the very top of every Lua source file

## Features
- Overview, Visuals, Players and Settings panels
- Player highlight overlays within the current experience
- Display-name and distance labels
- Optional team filtering
- Player list and player lifecycle refresh
- Floating launcher and RightShift toggle
- Animated glass gradient, notifications and cleanup
- Configurable Roblox image asset slot for the official logo

## Install
1. Open a private Roblox experience you own or have permission to test.
2. In Roblox Studio, create a LocalScript under **StarterPlayer → StarterPlayerScripts**.
3. Copy [src/SeahorseHub.client.lua](src/SeahorseHub.client.lua) into that LocalScript.
4. To show the exact logo in-game, upload `assets/seahorse-logo.svg` after converting it to PNG (Roblox image uploads require a supported raster image), then set `CONFIG.Logo` to the resulting `rbxassetid://...` value.
5. Test with Studio's **Start Server** and multiple test clients.

## Anti-cheat testing model
Use the hub as a client-side QA companion. Pair it with server-side fixtures and logs in your own game. Client UI state is not authoritative; StrongCheat should validate important gameplay rules on the server and record test outcomes there.

This repository intentionally does not include an executor injector, anti-cheat bypass, or payload intended to exploit arbitrary third-party experiences. Test only in places where you have permission.

## Controls
- **RightShift** toggles the window.
- The floating Seahorse launcher toggles the window.
- Drag the sidebar to move the window.

## Repository layout
```
assets/
  seahorse-logo.svg
src/
  SeahorseHub.client.lua
docs/
  TESTING.md
```
