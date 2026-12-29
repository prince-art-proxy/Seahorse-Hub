--[[
   ____  _____    _    _   _  ___  ____  ____  _____
  / ___|| ____|  / \  | | | |/ _ \|  _ \/ ___|| ____|
  \___ \|  _|   / _ \ | |_| | | | | |_) \___ \|  _|
   ___) | |___ / ___ \|  _  | |_| |  _ < ___) | |___
  |____|/_____/ _/   \_\_| |_\___/|_| \_\____/|_____|
            HUB v1.0  //  execute and enjoy
]]

-- StrongCheat: controlled movement test profiles for private QA sessions.
-- Call from a LocalScript in a private experience you own or are authorized to test.
-- This module deliberately does not inject into or bypass protections in other games.

local StrongCheat = {}

local profiles = {
    Default = { WalkSpeed = 16, JumpPower = 50, JumpHeight = 7.2 },
    Sprint = { WalkSpeed = 28, JumpPower = 50, JumpHeight = 7.2 },
    HighJump = { WalkSpeed = 16, JumpPower = 90, JumpHeight = 13 },
    ExtremeMovement = { WalkSpeed = 40, JumpPower = 110, JumpHeight = 16 },
}

local original = setmetatable({}, { __mode = "k" })

function StrongCheat.GetProfiles()
    local names = {}
    for name in pairs(profiles) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end

function StrongCheat.Apply(humanoid, profileName)
    assert(typeof(humanoid) == "Instance" and humanoid:IsA("Humanoid"), "Humanoid required")
    local profile = profiles[profileName]
    assert(profile, "Unknown StrongCheat profile")
    if not original[humanoid] then
        original[humanoid] = {
            WalkSpeed = humanoid.WalkSpeed,
            JumpPower = humanoid.JumpPower,
            JumpHeight = humanoid.JumpHeight,
            UseJumpPower = humanoid.UseJumpPower,
        }
    end
    humanoid.UseJumpPower = true
    humanoid.WalkSpeed = profile.WalkSpeed
    humanoid.JumpPower = profile.JumpPower
    return true
end

function StrongCheat.Restore(humanoid)
    local saved = original[humanoid]
    if not saved or not humanoid or not humanoid.Parent then return false end
    humanoid.UseJumpPower = saved.UseJumpPower
    humanoid.WalkSpeed = saved.WalkSpeed
    humanoid.JumpPower = saved.JumpPower
    humanoid.JumpHeight = saved.JumpHeight
    original[humanoid] = nil
    return true
end

return StrongCheat
