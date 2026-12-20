-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Analytics
-- Decompile time: 2.78 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = CrossExperienceVoice.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService
local EventNames = require(script.EventNames)
local EventStreamActionList = require(script.EventStreamActionList)
local DiagActionList = require(script.DiagActionList)
local TelemetryActionList = require(script.TelemetryActionList)
local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
local v1 = {
    playSessionId = if PlaySessionId == "" then nil else PlaySessionId,
    placeId = if not (0 < game.PlaceId) then nil else tostring(game.PlaceId),
    universeId = if not (0 < game.GameId) then nil else tostring(game.GameId),
}

return {
    Analytics = AnalyticsFactory.setUpAnalyticsFactory({
        eventLists = {
            EventStream = EventStreamActionList,
            Diag = DiagActionList,
            Telemetry = TelemetryActionList,
        },
        analyticsImpl = {
            EventStream = DefaultAnalyticsService.EventStream,
            Diag = DefaultAnalyticsService.Diag,
            Telemetry = DefaultAnalyticsService.Telemetry,
        },
        staticInfoForAllEvents = v1,
    }),
    EventNames = EventNames,
}