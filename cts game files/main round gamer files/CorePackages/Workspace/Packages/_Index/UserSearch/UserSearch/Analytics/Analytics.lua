-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Analytics.Analytics
-- Decompile time: 2.61 ms

local Parent = (script:FindFirstAncestor("UserSearch")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService

return AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {
        EventStream = require(script.Parent.EventStreamActionList),
        Diag = require(script.Parent.DiagEventsList),
    },
    analyticsImpl = {
        EventStream = DefaultAnalyticsService.EventStream,
        Diag = DefaultAnalyticsService.Diag,
    },
})