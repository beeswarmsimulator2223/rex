-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.firePostInsightsCoachmarkEvent
-- Decompile time: 0.99 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Players = game:GetService("Players")
local MomentsCommon = require(Parent.MomentsCommon)

return function(a1) -- Line: 15; upvalues: MomentsCommon (val), Players (val); types: a1: string
    MomentsCommon.Analytics.fireAnalyticsEvent(
        a1,
        {
            identifier = "moments_post_insights",
            userId = tostring(if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId),
            timestamp = tostring((os.time())),
        }
    )
end