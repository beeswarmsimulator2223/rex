-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Analytics.FireEvent
-- Decompile time: 1.20 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")

return (require(Parent.Analytics.setupFireEvent)({
    analytics = require(Parent.Analytics.AnalyticsService),
    infoForAllEvents = {
        isUnder13 = if not Players.LocalPlayer then nil else Players.LocalPlayer:GetUnder13(),
        pid = tostring(game.PlaceId),
        source = (require(Parent.Constants)).AnalyticsSource,
        uid = require(Parent.Utils.getLocalUserId)(Players),
    },
}))