--[[
   ____  _____    _    _   _  ___  ____  ____  _____
  / ___|| ____|  / \  | | | |/ _ \|  _ \/ ___|| ____|
  \___ \|  _|   / _ \ | |_| | | | | |_) \___ \|  _|
   ___) | |___ / ___ \|  _  | |_| |  _ < ___) | |___
  |____|/_____/ _/   \_\_| |_\___/|_| \_\____/|_____|
            HUB v1.0  //  execute and enjoy
]]

-- StrongCheat QA server logger.
-- Place in ServerScriptService in a private test experience.
-- Only server code should call Record; client input is never trusted.

local QA = {}

local HttpService = game:GetService("HttpService")

local function clean(value, limit)
    local s = tostring(value or "")
    return string.sub(s, 1, limit)
end

function QA.Record(player, testId, outcome, reason)
    assert(typeof(player) == "Instance" and player:IsA("Player"), "player required")
    assert(type(testId) == "string" and #testId > 0 and #testId <= 64, "invalid testId")
    assert(outcome == "pass" or outcome == "flag" or outcome == "blocked", "invalid outcome")

    local record = {
        runId = HttpService:GenerateGUID(false),
        timestamp = os.time(),
        userId = player.UserId,
        playerName = clean(player.Name, 32),
        testId = clean(testId, 64),
        outcome = outcome,
        reason = clean(reason, 180),
        placeId = game.PlaceId,
        jobId = game.JobId,
    }

    print("[StrongCheat QA] " .. HttpService:JSONEncode(record))
    return record
end

return QA
