-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.logFeedEndStateReached
-- Decompile time: 1.29 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Analytics = require(Parent.MomentsCommon).Analytics
local EventNames = Analytics.EventNames

return function(a1) -- Line: 23; upvalues: Analytics (val), EventNames (val); types: a1: table
    Analytics.fireAnalyticsEvent(
        EventNames.FeedEndStateReached,
        {
            source = a1.source,
            recommendationSource = a1.recommendationSource,
            feedSourceId = a1.feedSourceId,
            itemPosition = tostring(a1.itemPosition),
        }
    )
end