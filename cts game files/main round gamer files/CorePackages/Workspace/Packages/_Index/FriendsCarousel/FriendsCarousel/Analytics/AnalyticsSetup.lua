-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.AnalyticsSetup
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("FriendsCarousel")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService

return AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {
        EventStream = require(script.Parent.EventStreamActionList),
        Diag = require(script.Parent.DiagActionList),
    },
    analyticsImpl = {
        EventStream = DefaultAnalyticsService.EventStream,
        Diag = DefaultAnalyticsService.Diag,
    },
})