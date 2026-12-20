-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Contexts.SocialCarouselContext
-- Decompile time: 0.82 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)

require(SocialCarousel.Analytics.AnalyticsTypes)

return React.createContext({
    hideCarouselHeader = false,
    friendRequestCount = 0,
    friendCount = 0,
    recommendationCount = 0,
    isLoading = false,
    eventIngest = function() -- Line: 40
    end,
    appAnalytics = function() -- Line: 41
    end,
    tiles = {},
    onSuccessfulRender = function() -- Line: 53
    end,
})