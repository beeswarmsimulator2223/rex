-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Analytics.initializeGroupsAnalytics
-- Decompile time: 1.25 ms

local Parent = (script:FindFirstAncestor("Groups")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

return SocialLuaAnalytics.Analytics.AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {EventStream = require(script.Parent.EventStreamActionList)},
    analyticsImpl = {EventStream = SocialLuaAnalytics.Analytics.DefaultAnalyticsService.EventStream},
})