-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.FriendsCarouselAnalyticsContext
-- Decompile time: 0.35 ms

local FriendsCarousel = script:FindFirstAncestor("FriendsCarousel")
local dependencies = require(FriendsCarousel.dependencies)

return dependencies.Roact.createContext({fireEvent = dependencies.Dash.noop})