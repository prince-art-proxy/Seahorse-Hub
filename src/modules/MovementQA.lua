--[[
   ____  _____    _    _   _  ___  ____  ____  _____
  / ___|| ____|  / \  | | | |/ _ \|  _ \/ ___|| ____|
  \___ \|  _|   / _ \ | |_| | | | | |_) \___ \|  _|
   ___) | |___ / ___ \|  _  | |_| |  _ < ___) | |___
  |____|/_____/ _/   \_\_| |_\___/|_| \_\____/|_____|
            HUB v1.0  //  execute and enjoy
]]

-- MovementQA: authorized movement test helpers for a private Roblox experience.
-- Requires the experience owner to set the local player's
-- "SeahorseHubQAEnabled" attribute from a server-side permission check.
-- This is a ModuleScript for the experience, not an executor or universal injector.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local MovementQA = {}
local player = Players.LocalPlayer

local enabled = false
local infiniteJumpConnection
local savedMovement

local function hasPermission()
    return player:GetAttribute("SeahorseHubQAEnabled") == true
end

local function getHumanoid()
    local character = player.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end

function MovementQA.SetInfiniteJump(state)
    assert(typeof(state) == "boolean", "state must be a boolean")

    if state and not hasPermission() then
        warn("[Seahorse Hub] Movement QA permission was not granted by this experience.")
        return false
    end

    enabled = state

    if infiniteJumpConnection then
        infiniteJumpConnection:Disconnect()
        infiniteJumpConnection = nil
    end

    if enabled then
        infiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
            if not enabled or not hasPermission() then return end
            local humanoid = getHumanoid()
            if humanoid and humanoid.Health > 0 then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    end

    return true
end

function MovementQA.SetMovement(walkSpeed, jumpPower)
    assert(type(walkSpeed) == "number" and walkSpeed >= 0 and walkSpeed <= 60,
        "walkSpeed must be between 0 and 60")
    assert(type(jumpPower) == "number" and jumpPower >= 0 and jumpPower <= 150,
        "jumpPower must be between 0 and 150")

    if not hasPermission() then
        warn("[Seahorse Hub] Movement QA permission was not granted by this experience.")
        return false
    end

    local humanoid = getHumanoid()
    if not humanoid then return false end

    if not savedMovement then
        savedMovement = {
            WalkSpeed = humanoid.WalkSpeed,
            JumpPower = humanoid.JumpPower,
            UseJumpPower = humanoid.UseJumpPower,
        }
    end

    humanoid.UseJumpPower = true
    humanoid.WalkSpeed = walkSpeed
    humanoid.JumpPower = jumpPower
    return true
end

function MovementQA.RestoreMovement()
    local humanoid = getHumanoid()
    if not humanoid or not savedMovement then return false end

    humanoid.UseJumpPower = savedMovement.UseJumpPower
    humanoid.WalkSpeed = savedMovement.WalkSpeed
    humanoid.JumpPower = savedMovement.JumpPower
    savedMovement = nil
    return true
end

function MovementQA.DisableAll()
    MovementQA.SetInfiniteJump(false)
    MovementQA.RestoreMovement()
end

return MovementQA
