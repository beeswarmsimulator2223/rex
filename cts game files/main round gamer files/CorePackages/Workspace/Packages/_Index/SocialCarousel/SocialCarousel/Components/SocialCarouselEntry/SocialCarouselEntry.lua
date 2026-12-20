-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.SocialCarouselEntry.SocialCarouselEntry
-- Decompile time: 4.03 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local RoactAnalytics = require(Parent.RoactServiceTags).RoactAnalytics
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useThrottledCallback = RoactUtils.Hooks.useThrottledCallback

require(SocialCarousel.Common.Enums)

local SocialCarouselContext = require(SocialCarousel.Contexts.SocialCarouselContext)
local useSocialCarouselList = require(SocialCarousel.Hooks.useSocialCarouselList)
local useFriendRequestPresencePolling = require(SocialCarousel.Hooks.useFriendRequestPresencePolling)
local useSocialCarouselUnifiedLogging = require(SocialCarousel.Analytics.useSocialCarouselUnifiedLogging)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local useSocialCarouselLoadTimer = require(SocialCarousel.Analytics.useSocialCarouselLoadTimer)

require(SocialCarousel.Analytics.AnalyticsTypes)

local u63 = game:DefineFastInt("FriendCarouselRefreshThrottleInterval", 3)
local FFlagSocialCarouselShareQREnabled = require(Parent.SharedFlags).FFlagSocialCarouselShareQREnabled
local FFlagMobileGameJoinCardVideo = require(Parent.SharedFlags).FFlagMobileGameJoinCardVideo
local FFlagSocialCarouselBuildPresence = require(Parent.SharedFlags).FFlagSocialCarouselBuildPresence
local FFlagSocialCarouselInGameTitleMarquee = require(Parent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagShowRequestsInCarouselForAllUsers = require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers
local Carousel = require(SocialCarousel.Components.Carousel)

return function(a1)
    -- Line: 62
    -- upvalues: useRoactService (val), RoactAnalytics (val), AppEventIngestService (val)
    -- upvalues: useSocialCarouselAnalytics (val), useSocialCarouselLoadTimer (val), React (val)
    -- upvalues: useSocialCarouselList (val), FFlagShowRequestsInCarouselForAllUsers (val)
    -- upvalues: useFriendRequestPresencePolling (val), FFlagSocialCarouselBuildPresence (val)
    -- upvalues: FFlagSocialCarouselInGameTitleMarquee (val), useSocialCarouselUnifiedLogging (val)
    -- upvalues: useThrottledCallback (val), u63 (val), SocialCarouselContext (val)
    -- upvalues: FFlagSocialCarouselShareQREnabled (val), FFlagMobileGameJoinCardVideo (val), Carousel (val)
    -- types: a1: table
    local v1
    local v2 = useRoactService(RoactAnalytics)
    local v3 = useRoactService(AppEventIngestService)
    local v4 = useSocialCarouselLoadTimer(useSocialCarouselAnalytics().reportLoadingEvent)
    local v5 = React.useRef(os.clock())
    local u20 = useSocialCarouselList(a1.roduxKey, a1.customTileList)
    local v6 = if not FFlagShowRequestsInCarouselForAllUsers then nil else React.useRef(nil)

    if FFlagShowRequestsInCarouselForAllUsers then
        useFriendRequestPresencePolling(
            u20.friendRequests or {},
            a1.refreshSignal,
            if not a1.unifiedLogging then nil else a1.unifiedLogging.scrollViewPositionChangedSignal,
            v6
        )
    end

    local v7, v8 = React.useState(nil)
    local v9 = v7
    local u58 = v8
    v7 = nil
    v8 = nil

    if FFlagSocialCarouselBuildPresence then
        local v10
        v10, v1 = React.useState(nil)
        v7 = v10
        v8 = v1
    end

    local u72 = React.useRef(nil)
    v1 = nil

    if FFlagSocialCarouselInGameTitleMarquee then
        v1 = React.useRef(nil)
    end

    local v11 = {u58}
    local v12 = React.useCallback(
        function(a1) -- Line: 90; upvalues: u72 (val), u58 (ref)
            local v1
            u72.current = if typeof(a1) ~= "function" then a1 else a1(u72.current)

            u58(v1)
        end,
        v11
    )
    local v13 = useSocialCarouselUnifiedLogging(v2, v3, a1.unifiedLogging, u20, v5)
    local u126 = useThrottledCallback(
        function() -- Line: 103; upvalues: u20 (val)
            u20.refreshFriendsList()
        end,
        u63
    )
    local useEffect = React.useEffect
    local v14 = {a1.refreshSignal}

    useEffect(
        function() -- Line: 107; upvalues: a1 (val), u126 (val)
            if not a1.refreshSignal then
                return
            end

            a1.refreshSignal:connect(u126)
        end,
        v14
    )

    return (React.createElement(
        SocialCarouselContext.Provider,
        {
            value = {
                eventIngest = v3,
                appAnalytics = v2,
                hideCarouselHeader = a1.hideCarouselHeader,
                openGameJoinCardUserId = v9,
                joinPopoverUserIdRef = if not FFlagSocialCarouselInGameTitleMarquee then nil else u72,
                joinSheetUserIdRef = if not FFlagSocialCarouselInGameTitleMarquee then nil else v1,
                setOpenGameJoinCardUserId = if not FFlagSocialCarouselInGameTitleMarquee then u58 else v12,
                openBuildCardUserId = if not FFlagSocialCarouselBuildPresence then nil else v7,
                setOpenBuildCardUserId = if not FFlagSocialCarouselBuildPresence then nil else v8,
                unifiedLogging = v13,
                sortAnalyticsData = a1.sortAnalyticsData,
                friendRequestCount = u20.friendRequestCount,
                recommendationCount = u20.recommendationCount,
                friendCount = u20.friendCount,
                tiles = u20.tiles,
                isLoading = u20.isLoading,
                onSuccessfulRender = v4.onSuccessfulRender,
                selectionOrderBase = a1.selectionOrderBase,
                source = a1.source,
                navigateToQRCodePage = if not FFlagSocialCarouselShareQREnabled then nil else a1.navigateToQRCodePage,
                isJoinCardVideoEnabled = if not FFlagMobileGameJoinCardVideo then nil else a1.isJoinCardVideoEnabled,
                videoPlaybackContext = if not FFlagMobileGameJoinCardVideo then nil else a1.videoPlaybackContext,
            },
        },
        {
            Carousel = React.createElement(
                Carousel,
                {
                    appCompositionEnabled = a1.appCompositionEnabled,
                    carouselFrameRef = if not FFlagShowRequestsInCarouselForAllUsers then nil else v6,
                }
            ),
        }
    ))
end