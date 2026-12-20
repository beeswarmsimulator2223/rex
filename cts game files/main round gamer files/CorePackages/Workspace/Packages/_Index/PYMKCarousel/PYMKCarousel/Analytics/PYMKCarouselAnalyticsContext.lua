-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.PYMKCarouselAnalyticsContext
-- Decompile time: 0.44 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)

return dependencies.Roact.createContext({fireEvent = dependencies.Dash.noop})