-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FollowingFeedState
-- Decompile time: 2.96 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local FeedMessageView = require(Moments.Components.Feed.FeedMessageView)
local useIsPersonalizedFeed = require(Moments.Hooks.useIsPersonalizedFeed)
local useLocalization = Localization.Hooks.useLocalization
local u26 = {
    emptyTitle = "Feature.Moments.Label.FollowingEmptyTitle",
    emptyBodyRecommended = "Feature.Moments.Description.FollowingEmptyBodyRecommended",
    emptyBodyTrending = "Feature.Moments.Description.FollowingEmptyBodyTrending",
    emptyActionRecommended = "Feature.Moments.Action.ViewRecommended",
    emptyActionTrending = "Feature.Moments.Action.ViewTrending",
    caughtUpTitle = "Feature.Moments.Label.FollowingCaughtUpTitle",
    caughtUpBody = "Feature.Moments.Description.FollowingCaughtUpBody",
    caughtUpAction = "Feature.Moments.Action.ViewOtherFeed",
}
local u27 = {
    emptyTitle = "Follow creators to view their Moments",
    emptyBodyRecommended = "Enjoy Moments from your favorites after you follow a few creators. View recommended to find some.",
    emptyBodyTrending = "Enjoy Moments from your favorites after you follow a few creators. View trending to find some.",
    emptyActionRecommended = "View recommended",
    emptyActionTrending = "View trending",
    caughtUpTitle = "You're caught up for now",
    caughtUpBody = "You've watched all the new Moments in this feed. Switch feeds to view more.",
    caughtUpAction = "View other feed",
}

FoundationCloudAssets.preloadAsset("pictograms/magnifyglassperson")

return function(a1)
    -- Line: 55
    -- upvalues: useLocalization (val), u26 (val), useIsPersonalizedFeed (val), u27 (val), React (val)
    -- upvalues: FeedMessageView (val)
    -- types: a1: table
    local v1
    local u3 = useLocalization(u26)
    local v2 = useIsPersonalizedFeed()

    local function text(a1) -- Line: 59; upvalues: u3 (val), u27 (upval); types: a1: string
        local v1 = u3[a1]

        if v1 ~= nil and v1 ~= "" then
            return v1
        end

        return u27[a1]
    end

    local v3 = a1.variant == "empty"
    local createElement = React.createElement
    local v4 = {tilted = true, LayoutOrder = a1.LayoutOrder}
    v4.iconName = if not v3 then "icons/brands/moments_large" else nil
    v4.pictogram = if not v3 then nil else "pictograms/magnifyglassperson"
    local v5 = u3[if not v3 then "caughtUpTitle" else "emptyTitle"]
    v4.title = if v5 == nil then u27[v1] else if v5 == "" then u27[v1] else v5
    v5 = u3[if not v3 then "caughtUpBody" else if not v2 then "emptyBodyTrending" else "emptyBodyRecommended"]
    v4.description = if v5 == nil then u27[v1] else if v5 == "" then u27[v1] else v5
    local v6 = {testId = "--moments-following-view-recommended"}
    local v7 = u3[if not v3 then "caughtUpAction" else if not v2 then "emptyActionTrending" else "emptyActionRecommended"]
    v6.text = if v7 == nil then u27[v5] else if v7 == "" then u27[v5] else v7
    v6.onActivated = a1.onViewRecommended
    v4.primaryAction = v6
    v4.testId = if not v3 then "--moments-following-caught-up" else "--moments-following-empty"

    return createElement(FeedMessageView, v4)
end