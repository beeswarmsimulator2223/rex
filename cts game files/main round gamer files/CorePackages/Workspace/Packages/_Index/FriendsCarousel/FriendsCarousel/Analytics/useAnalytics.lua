-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.useAnalytics
-- Decompile time: 0.62 ms

local Parent_2 = script.Parent.Parent
local React = (require(Parent_2.dependencies)).React
local FriendsCarouselAnalyticsContext = require(script.Parent.FriendsCarouselAnalyticsContext)

return function() -- Line: 6; upvalues: React (val), FriendsCarouselAnalyticsContext (val)
    return React.useContext(FriendsCarouselAnalyticsContext)
end