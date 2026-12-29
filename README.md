# Seahorse Hub

A glass-inspired Roblox client UI for development and testing inside your own Roblox experience.

> The original Seahorse ASCII banner is intentionally preserved at the very top of the Lua source as the project's required watermark.

## Install

1. Open Roblox Studio and your own experience.
2. Add a **LocalScript** under `StarterPlayer > StarterPlayerScripts`.
3. Copy `src/SeahorseHub.client.lua` into the LocalScript.
4. Upload your seahorse logo as a Roblox image asset.
5. Replace `rbxassetid://0` in the CONFIG table with the uploaded asset ID.
6. Test using Studio's Play mode.

## Controls

- **RightShift** toggles the window on desktop.
- The floating seahorse launcher toggles the window on touch and desktop.
- Drag the sidebar area to move the window.

## Included

- Glass-inspired dark UI, animated gradient and glow.
- Overview, Visuals, Players and Settings tabs.
- Player highlights, display names, distance labels and team filtering.
- Player list and cleanup on removal.
- Touch-friendly launcher and draggable window.

## Scope and limitations

This is a Roblox Studio LocalScript for an experience you own or are authorized to develop. It is not an executor payload, does not bypass other experiences' protections, and does not provide privileged access to other games. Visual overlays are client-side and are not anti-cheat or security features.

## Logo

Roblox GUI image properties require a Roblox asset ID. A GitHub-hosted PNG URL is not a drop-in replacement for `rbxassetid://...`.
