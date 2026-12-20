-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Analytics
-- Decompile time: 2.75 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = (script:FindFirstAncestor("SquadsCore")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService
local EventNames = require(script.EventNames)
local EventStreamActionList = require(script.EventStreamActionList)
local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
local v1 = {
    playSessionId = if PlaySessionId == "" then nil else PlaySessionId,
    placeId = if not (0 < game.PlaceId) then nil else tostring(game.PlaceId),
    universeId = if not (0 < game.GameId) then nil else tostring(game.GameId),
    placeInstanceId = if game.JobId == "" then nil else tostring(game.JobId),
}

return {
    Analytics = AnalyticsFactory.setUpAnalyticsFactory({
        eventLists = {EventStream = EventStreamActionList},
        analyticsImpl = {EventStream = DefaultAnalyticsService.EventStream},
        staticInfoForAllEvents = v1,
    }),
    EventNames = EventNames,
    logInExpCoplayTelemetry = require(script.logInExpCoplayTelemetry),
}