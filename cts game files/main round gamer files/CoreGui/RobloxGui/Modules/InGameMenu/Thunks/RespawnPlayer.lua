-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Thunks.RespawnPlayer
-- Decompile time: 1.54 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local CloseMenu = require(Parent.Thunks.CloseMenu)
local SetRespawning = require(Parent.Actions.SetRespawning)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)

return function(a1)
    -- Line: 12
    -- upvalues: AvatarEditorService (val), Players (val), SetRespawning (val), CloseMenu (val), SendAnalytics (val)
    -- upvalues: Constants (val)
    local v1 = a1:getState()

    if v1.respawn.enabled then
        AvatarEditorService:BustAvatarFetchCache()

        if not v1.respawn.customCallback then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                local Humanoid = Character:FindFirstChild("Humanoid")

                if Humanoid ~= nil and Humanoid:IsA("Humanoid") then
                    Humanoid.Health = 0
                end
            end
        else
            v1.respawn.customCallback:Fire()
        end
    end

    a1:dispatch((SetRespawning(false)))
    a1:dispatch(CloseMenu)

    SendAnalytics(
        Constants.AnalyticsInGameMenuName,
        Constants.AnalyticsRespawnCharacterName,
        {confirmed = Constants.AnalyticsConfirmedName}
    )
end