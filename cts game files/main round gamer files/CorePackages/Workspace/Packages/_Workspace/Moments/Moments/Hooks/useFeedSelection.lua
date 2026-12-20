-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useFeedSelection
-- Decompile time: 9.06 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)

require(Moments.Components.Feed.FeedTypes)

local createMockFeedSource = require(Moments.Components.Feed.Sources.createMockFeedSource)
local FollowingFeedState = require(Moments.Components.FollowingFeedState)
local MomentsFeedType = require(Moments.Enums.MomentsFeedType)
local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)
local createFollowingFeedSource = require(Moments.Stores.GetMomentsStore.createFollowingFeedSource)
local isStudio = require(Parent.MomentsCommon.isStudio)
local GetFFlagArgusStudioMockFeed = require(Moments.Flags.GetFFlagArgusStudioMockFeed)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsRecommendationFeedType = require(Moments.Flags.FFlagMomentsRecommendationFeedType)

local function getFeedTypeDestination(a1)
    -- Line: 61
    -- upvalues: FFlagMomentsNavigationEvent (val), MomentsFeedType (val), NavigationDestinationType (val)
    if FFlagMomentsNavigationEvent and a1 == MomentsFeedType.Trending then
        return NavigationDestinationType.Trending
    end

    return nil
end

local function createFollowingSource()
    -- Line: 68
    -- upvalues: isStudio (val), GetFFlagArgusStudioMockFeed (val), createMockFeedSource (val)
    -- upvalues: createFollowingFeedSource (val)
    if isStudio() and GetFFlagArgusStudioMockFeed() then
        return createMockFeedSource()
    end

    return createFollowingFeedSource()
end

return function(a1)
    -- Line: 75
    -- upvalues: React (val), MomentsFeedType (val), FFlagMomentsNavigationEvent (val), NavigationDestinationType (val)
    -- upvalues: isStudio (val), GetFFlagArgusStudioMockFeed (val), createMockFeedSource (val)
    -- upvalues: createFollowingFeedSource (val), FFlagMomentsRecommendationFeedType (val), FollowingFeedState (val)
    -- types: a1: table
    local refreshFeed = a1.refreshFeed
    local flushView = a1.flushView
    local u7, u8 = React.useState(MomentsFeedType.Trending)
    local u12 = React.useRef(u7)
    local v1 = React.useRef(nil)
    local u21 = React.useCallback(
        function() -- Line: 82; upvalues: u12 (val)
            return u12.current
        end,
        {}
    )
    local v2 = {refreshFeed, flushView}
    local u28 = React.useCallback(
        function(a1)
            -- Line: 86
            -- upvalues: u12 (val), refreshFeed (val), FFlagMomentsNavigationEvent (upval), MomentsFeedType (upval)
            -- upvalues: NavigationDestinationType (upval), flushView (val), u8 (val)
            if u12.current == a1 then
                refreshFeed(if not FFlagMomentsNavigationEvent then nil else if a1 ~= MomentsFeedType.Trending then nil else NavigationDestinationType.Trending)
                return
            end

            flushView(if not FFlagMomentsNavigationEvent then nil else if a1 ~= MomentsFeedType.Trending then nil else NavigationDestinationType.Trending)

            u12.current = a1
            u8(a1)
        end,
        v2
    )
    local u32 = u7 == MomentsFeedType.Following

    if u32 and v1.current == nil then
        v2 = if not isStudio() then
            createFollowingFeedSource()
        else
            if not GetFFlagArgusStudioMockFeed() then
                createFollowingFeedSource()
            else
                createMockFeedSource()
        v1.current = v2
    end

    local current = v1.current
    local trendingSource = if not u32 then
        a1.trendingSource
    else
        if current == nil then a1.trendingSource else current
    local trendingTelemetry = if not u32 then a1.trendingTelemetry else nil

    if FFlagMomentsRecommendationFeedType and u32 then
        trendingTelemetry = a1.followingTelemetry
    end

    local v3 = {u32, u28}
    local u83 = React.useMemo(
        function()
            -- Line: 108
            -- upvalues: u32 (val), u28 (val), MomentsFeedType (upval), React (upval), FollowingFeedState (upval)
            if not u32 then
                return {}
            end

            local function onViewRecommended() -- Line: 112; upvalues: u28 (upval), MomentsFeedType (upval)
                u28(MomentsFeedType.Trending)
            end

            return {
                emptyState = React.createElement(
                    FollowingFeedState,
                    {variant = "empty", onViewRecommended = onViewRecommended}
                ),
                caughtUpState = React.createElement(
                    FollowingFeedState,
                    {variant = "caughtUp", onViewRecommended = onViewRecommended}
                ),
            }
        end,
        v3
    )

    return (React.useMemo(
        function()
            -- Line: 127
            -- upvalues: u7 (val), u21 (val), u28 (val), trendingSource (val), trendingTelemetry (ref), u83 (val)
            return {
                selected = u7,
                getSelected = u21,
                select = u28,
                source = trendingSource,
                telemetry = trendingTelemetry,
                emptyState = u83.emptyState,
                caughtUpState = u83.caughtUpState,
            }
        end,
        {u7, u21, u28, trendingSource, trendingTelemetry, u83}
    ))
end