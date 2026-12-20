-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Thunks.PlayEmote
-- Decompile time: 4.73 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent.Parent
local Actions = Parent.Actions
local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local EventStream = (require(CorePackages.Workspace.Packages.Analytics)).AnalyticsReporters.EventStream
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local MaybeSendEmoteFailureAnalyticsFromPlayer = require(CoreGui.RobloxGui.Modules.EmotesMenu.Utility.MaybeSendEmoteFailureAnalyticsFromPlayer)
local HideMenu = require(Actions.HideMenu)
local HideError = require(Actions.HideError)
local ShowError = require(Actions.ShowError)
local u66 = (Analytics.new()):withEventStream((EventStream.new(RbxAnalyticsService)))

local function handlePlayFailure(a1, a2, a3, a4)
    -- Line: 29
    -- upvalues: u66 (val), Constants (val), RobloxTranslator (val), ShowError (val), HideError (val), HideMenu (val)
    if a2 then
        u66:onEmoteFailed(a3, a4, a2)

        local locale = (a1:getState()).locale
        a1:dispatch((ShowError((RobloxTranslator:FormatByKeyForLocale(Constants.LocalizationKeys.ErrorMessages[a2], locale)))))

        delay(
            Constants.ErrorDisplayTimeSeconds,
            function() -- Line: 38; upvalues: a1 (val), HideError (upval)
                a1:dispatch((HideError()))
            end
        )
    end

    a1:dispatch((HideMenu()))
end

return function(a1, a2, a3, a4, a5)
    -- Line: 46
    -- upvalues: LocalPlayer (val), MaybeSendEmoteFailureAnalyticsFromPlayer (val), handlePlayFailure (val)
    -- upvalues: HideMenu (val), u66 (val), Constants (val)
    return function(a1)
        -- Line: 47
        -- upvalues: LocalPlayer (upval), MaybeSendEmoteFailureAnalyticsFromPlayer (upval), handlePlayFailure (upval)
        -- upvalues: a2 (val), a3 (val), HideMenu (upval), u66 (upval), Constants (upval)
        local v1 = LocalPlayer

        if MaybeSendEmoteFailureAnalyticsFromPlayer(
            v1,
            function(a1_2) -- Line: 49; upvalues: handlePlayFailure (upval), a1 (val), a2 (upval), a3 (upval)
                handlePlayFailure(a1, a1_2, a2, a3)
            end
        ) then
            return
        end

        a1:dispatch((HideMenu()))

        local Humanoid = v1.Character:FindFirstChildOfClass("Humanoid")
        local success, err = pcall(function() -- Line: 59; upvalues: Humanoid (val), a3 (upval)
            return Humanoid:PlayEmoteAndGetAnimTrackById(a3)
        end)

        if success and err then
            u66:onEmotePlayed(a2, a3)
            return
        end

        handlePlayFailure(a1, Constants.ErrorTypes.TemporarilyUnavailable, a2, a3)
    end
end