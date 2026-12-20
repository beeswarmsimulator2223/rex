-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useTrendingFeedLabel
-- Decompile time: 2.05 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Localization = require(Parent.Localization)
local useIsPersonalizedFeed = require(Moments.Hooks.useIsPersonalizedFeed)
local useLocalization = Localization.Hooks.useLocalization
local u15 = {recommended = "Feature.Moments.Label.FeedRecommended", trending = "Feature.Moments.Label.FeedTrending"}
local u16 = {recommended = "Recommended", trending = "Trending"}

return function() -- Line: 27; upvalues: useLocalization (val), u15 (val), useIsPersonalizedFeed (val), u16 (val)
    local v1
    local v2 = (useLocalization(u15))[if not useIsPersonalizedFeed() then "trending" else "recommended"]

    if v2 ~= nil and v2 ~= "" then
        return v2
    end

    return u16[v1]
end