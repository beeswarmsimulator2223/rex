-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.getBadgeAnalyticsFields
-- Decompile time: 1.07 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local FIntSocalCarouselMaxNewRequestsCount = require(SocialCarousel.Flags.FIntSocalCarouselMaxNewRequestsCount)

return function(a1, a2)
    -- Line: 11
    -- upvalues: FIntSocalCarouselMaxNewRequestsCount (val)
    -- types: a1: number, a2: boolean
    return {
        newRequestCount = a1,
        badgeEnabled = a2,
        badgeShown = a2 and a1 > 0,
        badgeCapped = FIntSocalCarouselMaxNewRequestsCount < a1,
    }
end