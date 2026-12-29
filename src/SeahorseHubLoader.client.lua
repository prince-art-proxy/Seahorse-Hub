--[[
   ____  _____    _    _   _  ___  ____  ____  _____
  / ___|| ____|  / \  | | | |/ _ \|  _ \/ ___|| ____|
  \___ \|  _|   / _ \ | |_| | | | | |_) \___ \|  _|
   ___) | |___ / ___ \|  _  | |_| |  _ < ___) | |___
  |____|/_____/ _/   \_\_| |_|\___/|_| \_\____/|_____|
            HUB v1.0  //  execute and enjoy
]]

-- Authorized loader for an experience you own or have permission to test.
-- Install this LocalScript in StarterPlayerScripts.
-- Install SeahorseHubClient.module.lua as a ModuleScript named SeahorseHubClient
-- under ReplicatedStorage. This loader intentionally does not inject into other games.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local module = ReplicatedStorage:WaitForChild("SeahorseHubClient", 15)
if not module or not module:IsA("ModuleScript") then
    warn("[SEAHORSE] Missing ReplicatedStorage.SeahorseHubClient ModuleScript")
    return
end

local ok, result = pcall(require, module)
if not ok then
    warn("[SEAHORSE] Hub failed to start: " .. tostring(result))
else
    print("[SEAHORSE] Authorized hub loader started")
end
