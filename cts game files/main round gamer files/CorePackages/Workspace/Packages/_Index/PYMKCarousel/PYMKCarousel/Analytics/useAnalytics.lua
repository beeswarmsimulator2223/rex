-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.useAnalytics
-- Decompile time: 0.48 ms

local Parent_2 = script.Parent.Parent
local React = (require(Parent_2.dependencies)).React
local PYMKCarouselAnalyticsContext = require(script.Parent.PYMKCarouselAnalyticsContext)

return function() -- Line: 6; upvalues: React (val), PYMKCarouselAnalyticsContext (val)
    return React.useContext(PYMKCarouselAnalyticsContext)
end