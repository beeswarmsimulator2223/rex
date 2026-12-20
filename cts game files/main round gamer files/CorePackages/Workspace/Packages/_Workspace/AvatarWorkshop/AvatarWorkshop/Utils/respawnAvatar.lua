-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.respawnAvatar
-- Decompile time: 3.54 ms

local Players = game:GetService("Players")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FFlagAvatarWorkshopTelemetry = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local Telemetry = require(AvatarWorkshop.Constants.Telemetry)
local sendCounter = if not FFlagAvatarWorkshopTelemetry then
    nil
else
    require(AvatarWorkshop.Telemetry.sendCounter)

local function sendRespawnResult(a1) -- Line: 12; upvalues: sendCounter (val), Telemetry (val); types: a1: string
    sendCounter(
        Telemetry.Counters.Respawn,
        {result = a1}
    )
end

return function(a1)
    -- Line: 16
    -- upvalues: FFlagAvatarWorkshopTelemetry (val), Telemetry (val), sendCounter (val), Players (val)
    -- types: a1: function
    local v1, v2 = a1()

    if not v1 then
        if FFlagAvatarWorkshopTelemetry then
            sendCounter(
                Telemetry.Counters.Respawn,
                {result = Telemetry.RespawnResults.Disabled}
            )
        end

        return
    end

    if v2 then
        v2:Fire()

        if FFlagAvatarWorkshopTelemetry then
            sendCounter(
                Telemetry.Counters.Respawn,
                {result = Telemetry.RespawnResults.DeveloperCallback}
            )
        end

        return
    end

    local LocalPlayer = Players.LocalPlayer
    local Character = if not LocalPlayer then nil else LocalPlayer.Character

    if Character then
        local Humanoid = Character:FindFirstChild("Humanoid")

        if Humanoid and Humanoid:IsA("Humanoid") then
            Humanoid.Health = 0

            if FFlagAvatarWorkshopTelemetry then
                sendCounter(
                    Telemetry.Counters.Respawn,
                    {result = Telemetry.RespawnResults.Reset}
                )
                return
            end
        end
    end

    if FFlagAvatarWorkshopTelemetry then
        sendCounter(
            Telemetry.Counters.Respawn,
            {result = Telemetry.RespawnResults.NoCharacter}
        )
    end
end