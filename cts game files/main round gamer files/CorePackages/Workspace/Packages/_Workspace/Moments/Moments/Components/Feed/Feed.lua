-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Feed
-- Decompile time: 71.03 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local MomentsSurfaceLoadManager = MomentsCommon.Performance.MomentsSurfaceLoadManager
local FFlagMomentsPostInsightsIxpEnabled = require(Moments.Flags.FFlagMomentsPostInsightsIxpEnabled)
local FFlagMomentsRemoveDeletedFromProfile = SharedFlags.FFlagMomentsRemoveDeletedFromProfile
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsCreatorFollowPreference = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)
local FFlagMomentsCommentLevelEvents = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local FFlagMomentsDeferAvatarPostsHydration = SharedFlags.FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsFeedMediaLoadAttemptedEvent = MomentsCommon.Flags.FFlagMomentsFeedMediaLoadAttemptedEvent
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCommentDeepLinks = SharedFlags.FFlagMomentsCommentDeepLinks
local getCommentsSheetStore = if not FFlagMomentsComments then
    nil
else
    require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local getPostInsightsPageStore = if not FFlagMomentsCreatorAnalytics then
    nil
else
    require(Moments.Components.PostInsights.getPostInsightsPageStore)
local VerticalPager_2 = require(Moments.Components.VerticalPager)

require(script.Parent.FeedTypes)

local FeedContext_2 = require(script.Parent.FeedContext)
local FeedStateView = require(script.Parent.FeedStateView)
local createFeedStore = require(script.Parent.createFeedStore)
local feedItemRegistry = require(script.Parent.feedItemRegistry)
local feedTelemetry = require(script.Parent.feedTelemetry)
local getFeedScrollLimit = require(script.Parent.getFeedScrollLimit)
local useFeedTelemetry = require(script.Parent.useFeedTelemetry)
local FeedNavigationBar = require(script.Parent.FeedNavigationBar)
local ImmersiveChromeController = require(script.Parent.ImmersiveChromeController)
local FFlagMomentsContextualMenuFocusNavigation = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local DeletionConfirmationDialog = require(script.Parent.DeletionConfirmationDialog)
local GetImmersiveChromeStore = require(Moments.Stores.GetImmersiveChromeStore)
local FFlagMomentsCommentsCloseOnFeedJump = require(Moments.Flags.FFlagMomentsCommentsCloseOnFeedJump)
local FFlagMomentsFixTappedMomentIndex = require(Moments.Flags.FFlagMomentsFixTappedMomentIndex)
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local useMomentsSession = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local GetToastStore = require(Moments.Stores.GetToastStore)
local GetDeletedMomentsStore = require(Moments.Stores.GetDeletedMomentsStore)
local getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local FFlagMomentsParentTimeLimit = MomentsCommon.Flags.FFlagMomentsParentTimeLimit
local deleteMoment = require(Moments.Moderation.deleteMoment)
local logMomentViewBegan = require(Moments.Analytics.logMomentViewBegan)
local FFlagMomentsImpressionPrimaryEntity = require(Moments.Flags.FFlagMomentsImpressionPrimaryEntity)
local useMomentsHost = require(Moments.MomentsHostContext).useMomentsHost
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsEndDwellWhenAppHidden = require(Moments.Flags.FFlagMomentsEndDwellWhenAppHidden)
local FFlagMomentsNotInterested = require(Moments.Flags.FFlagMomentsNotInterested)
local logFeedEndStateReached = require(Moments.Analytics.logFeedEndStateReached)
local makeFeedActionFields = require(Moments.Analytics.makeFeedActionFields)
local MomentMediaCoordinatorProvider = require(script.Parent.Media.MomentMediaCoordinatorProvider)
local SurfaceReadyTracker = require(script.Parent.SurfaceReadyTracker)
local SwipeLatencyTracker = require(script.Parent.SwipeLatencyTracker)
local VerticalPager = VerticalPager_2.VerticalPager
local FeedContext = FeedContext_2.FeedContext
local u236 = feedTelemetry.createNoopTelemetry()
local u237 = {deletedToast = "Feature.Moments.Label.PostDeleted"}

local function renderFeedItem(a1, a2) -- Line: 123; upvalues: feedItemRegistry (val); types: a2: number
    local v1 = feedItemRegistry[a1.kind]

    if v1 ~= nil then
        return (v1.render(a1, a2))
    end

    return nil
end

local function feedItemKey(a1, a2) -- Line: 128; upvalues: feedItemRegistry (val); types: a2: number
    local v1 = feedItemRegistry[a1.kind]
    local v2 = if v1 == nil then nil else v1.getKey(a1)

    if v2 ~= nil and v2 ~= "" then
        return v2
    end

    return (tostring(a2))
end

local function feedItemDedupeKey(a1) -- Line: 138; upvalues: feedItemRegistry (val)
    local v1 = feedItemRegistry[a1.kind]

    if v1 ~= nil then
        return (v1.getKey(a1))
    end

    return nil
end

local function feedItemAttribution(a1, a2)
    -- Line: 143
    -- upvalues: FFlagMomentsDeferAvatarPostsHydration (val), feedItemRegistry (val)
    local v1

    if FFlagMomentsDeferAvatarPostsHydration and a1.kind == "avatarMoment" and a1.deferred ~= nil then
        v1 = a1.deferred.getLoadResult(a2)

        if v1 ~= nil and v1.item ~= nil then
            v1 = feedItemRegistry[a1.kind]

            if v1 ~= nil then
                return (v1.getAttribution(a1))
            end

            return nil
        end

        return nil
    end

    v1 = feedItemRegistry[a1.kind]

    if v1 ~= nil then
        return (v1.getAttribution(a1))
    end

    return nil
end

local function withLimitReachedHidden(a1, a2)
    -- Line: 155
    -- upvalues: FFlagMomentsParentTimeLimit (val), React (val)
    -- types: a1: boolean
    if not FFlagMomentsParentTimeLimit then
        return a2
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1),
            Visible = not a1,
        },
        {Pager = a2}
    )
end

local function stringOrNil(a1) -- Line: 169
    if a1 ~= nil then
        return (tostring(a1))
    end

    return nil
end

local function makeMediaLoadEventFields(a1, a2) -- Line: 173
    local recommendationMetadata = a1.recommendationMetadata
    local v1 = {
        momentId = a1.momentId,
        assetId = tostring(a1.assetId),
        captureType = a1.metadata.captureType.Name,
        creatorId = tostring(a1.creatorId),
        itemId = if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId,
        tracingId = if recommendationMetadata == nil then nil else recommendationMetadata.tracingId,
        recommendationSource = a2.recommendationSource or "",
        feedSourceId = a2.id or "",
    }
    local placeId = a1.metadata.placeId
    v1.placeId = if placeId == nil then nil else tostring(placeId)
    local universeId = a1.metadata.universeId
    v1.universeId = if universeId == nil then nil else tostring(universeId)

    return v1
end

local u249 = nil

local function getLogger() -- Line: 190; upvalues: u249 (ref), Parent (val)
    if u249 == nil then
        u249 = require(Parent.Loggers).Logger:new("Moments.Feed")
    end

    return u249
end

local function useNotInterestedSheetActivity(a1) -- Line: 253; upvalues: React (val); types: a1: boolean
    local v1, v2 = React.useState(false)
    return a1 and not v1, v2
end

return function(a1)
    -- Line: 261
    -- upvalues: u236 (val), FFlagMomentsComments (val), getCommentsSheetStore (val), SignalsReact (val)
    -- upvalues: FFlagMomentsNotInterested (val), React (val), FFlagMomentsCreatorAnalytics (val)
    -- upvalues: getPostInsightsPageStore (val), GetImmersiveChromeStore (val), useLocalization (val), u237 (val)
    -- upvalues: useMomentsSession (val), GetToastStore (val), getFeedScrollLimit (val), GetMomentsCapabilities (val)
    -- upvalues: createFeedStore (val), feedItemDedupeKey (val), FFlagMomentsParentTimeLimit (val), Moments (val)
    -- upvalues: getExperienceDetailsSheetStore (val), FFlagMomentsCommentsCloseOnFeedJump (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), Signals (val), FFlagMomentsNavigationEvent (val)
    -- upvalues: useMomentsHost (val), FFlagMomentsPostInsightsIxpEnabled (val)
    -- upvalues: FFlagMomentsDeferAvatarPostsHydration (val), logMomentViewBegan (val)
    -- upvalues: FFlagMomentsImpressionPrimaryEntity (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: logFeedEndStateReached (val), useFeedTelemetry (val), feedItemAttribution (val)
    -- upvalues: FFlagMomentsEndDwellWhenAppHidden (val), Parent (val), FFlagMomentsOptimisticProfilePending (val)
    -- upvalues: FFlagMomentsFixTappedMomentIndex (val), MomentsSurfaceLoadManager (val), deleteMoment (val), u249 (ref)
    -- upvalues: FFlagMomentsRemoveDeletedFromProfile (val), GetDeletedMomentsStore (val), makeFeedActionFields (val)
    -- upvalues: makeMediaLoadEventFields (val), Analytics (val), FFlagMomentsFeedMediaLoadAttemptedEvent (val)
    -- upvalues: FFlagMomentsCommentDeepLinks (val), FFlagMomentsCreatorFollowPreference (val)
    -- upvalues: FFlagMomentsCommentLevelEvents (val), FFlagMomentsHideNavBarOnScroll (val)
    -- upvalues: ImmersiveChromeController (val), FeedContext (val), withLimitReachedHidden (val), VerticalPager (val)
    -- upvalues: renderFeedItem (val), feedItemKey (val), FeedStateView (val)
    -- upvalues: FFlagMomentsContextualMenuFocusNavigation (val), FeedNavigationBar (val), SwipeLatencyTracker (val)
    -- upvalues: FFlagMomentsSearchInterface (val), DeletionConfirmationDialog (val)
    -- upvalues: MomentMediaCoordinatorProvider (val), SurfaceReadyTracker (val)
    -- types: a1: table
    local v1, v2
    local source = a1.source
    local active = if a1.active == nil then true else a1.active
    local playbackActive = if a1.playbackActive == nil then active else a1.playbackActive
    local showNavigationBar = if a1.showNavigationBar == nil then true else a1.showNavigationBar
    local telemetry = a1.telemetry

    if not telemetry then
        telemetry = u236
    end

    local u20 = a1.trackSurfaceLoad == true
    local v3 = false
    local v4 = false

    if FFlagMomentsComments and getCommentsSheetStore ~= nil then
        v3 = SignalsReact.useSignalState(getCommentsSheetStore(false).getIsOpen)
        v4 = SignalsReact.useSignalState(getCommentsSheetStore(false).getIsExpanded)
    end

    local v5 = active and not v3
    local u63 = false

    if FFlagMomentsNotInterested then
        local v6, v7 = React.useState(false)
        v5 = v5 and not v6
        u63 = v7
    end

    if FFlagMomentsCreatorAnalytics
        and getPostInsightsPageStore ~= nil
        and (SignalsReact.useSignalState(getPostInsightsPageStore(false).getIsOpen)) then
        v5 = false
    end

    local v8 = playbackActive and not v4

    if false then
        v8 = false
    end

    local u97 = GetImmersiveChromeStore(false)
    local u100 = useLocalization(u237)
    local u102 = useMomentsSession()
    local u105 = GetToastStore(false)
    local u109 = SignalsReact.useSignalState(u102.getPendingDeletion)
    local v9 = {source, u20}
    local u136 = React.useMemo(
        function()
            -- Line: 319
            -- upvalues: getFeedScrollLimit (upval), GetMomentsCapabilities (upval), createFeedStore (upval)
            -- upvalues: source (val), feedItemDedupeKey (upval), u20 (val), FFlagMomentsParentTimeLimit (upval)
            -- upvalues: Moments (upval)
            return createFeedStore(
                source,
                feedItemDedupeKey,
                u20,
                getFeedScrollLimit(
                    true,
                    true,
                    function() -- Line: 320; upvalues: GetMomentsCapabilities (upval)
                        return GetMomentsCapabilities(false)
                    end
                ),
                if not FFlagMomentsParentTimeLimit then nil else require(Moments.Stores.GetMomentsUsageStore)(false)
            )
        end,
        v9
    )
    local u139 = playbackActive
    local v10 = {u139}

    React.useEffect(
        function() -- Line: 334; upvalues: FFlagMomentsParentTimeLimit (upval), u139 (val), Moments (upval)
            if FFlagMomentsParentTimeLimit and u139 then
                local u10 = require(Moments.Stores.GetMomentsUsageStore)(false).retainWatching()
                return function() -- Line: 339; upvalues: u10 (val)
                    u10()
                end
            end
        end,
        v10
    )

    local u149 = SignalsReact.useSignalState(u136.getStatus)
    local u152 = FFlagMomentsParentTimeLimit

    if u152 then
        u152 = u149 == "LimitReached"
    end

    if u152 then
        playbackActive = false
        v8 = false
    end

    local v11 = {u152}
    React.useEffect(
        function()
            -- Line: 353
            -- upvalues: u152 (val), getExperienceDetailsSheetStore (upval), getCommentsSheetStore (upval)
            -- upvalues: getPostInsightsPageStore (upval)
            if not u152 then
                return
            end

            getExperienceDetailsSheetStore(false).close()

            if getCommentsSheetStore ~= nil then
                local v1 = getCommentsSheetStore(false)

                if v1.getIsOpen(false) then
                    v1.close("navigation_hidden")
                end
            end

            if getPostInsightsPageStore ~= nil then
                getPostInsightsPageStore(false).close()
            end
        end,
        v11
    )

    v11 = {u136}
    React.useEffect(
        function() -- Line: 370; upvalues: u136 (val)
            u136.loadInitial()
            return function() -- Line: 372; upvalues: u136 (upval)
                u136.dispose()
            end
        end,
        v11
    )

    if FFlagMomentsCommentsCloseOnFeedJump and getCommentsSheetStore ~= nil then
        v11 = {active, u136}
        React.useEffect(
            function()
                -- Line: 383
                -- upvalues: active (val), getCommentsSheetStore (upval), u136 (val)
                -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), Signals (upval)
                if not active then
                    return
                end

                local u3 = getCommentsSheetStore(false)

                local function getCurrentPosition(a1)
                    -- Line: 390
                    -- upvalues: u136 (upval), FFlagMomentsRenderAvatarPostsInFeed (upval)
                    local v1 = u136.pager.getCurrentItem(a1)

                    if v1 ~= nil and v1.kind ~= "skeleton" then
                        local moment

                        if v1.kind == "moment" then
                            moment = v1.moment
                            return moment.recommendationMetadata.feedItemId
                                or ("moment:%*"):format(moment.momentId)
                        end

                        if FFlagMomentsRenderAvatarPostsInFeed and v1.kind == "avatarMoment" then
                            moment = v1.moment
                            return moment.recommendationMetadata.feedItemId
                                or ("moment:%*"):format(moment.momentId)
                        end

                        return (("kind:%*"):format(v1.kind))
                    end

                    return nil
                end

                local u7 = getCurrentPosition(false)

                return (Signals.createEffect(function(a1)
                    -- Line: 402
                    -- upvalues: getCurrentPosition (val), u7 (ref), u3 (val)
                    local v1 = getCurrentPosition(a1)

                    if v1 ~= nil and v1 ~= u7 then
                        local v2 = u7
                        u7 = v1

                        if v2 ~= nil
                            and u3.getIsOpen(false)
                            and u3.getFeedItemId(false) == v2 then
                            u3.close()
                        end
                    end
                end))
            end,
            v11
        )
    end

    local u191 = React.useRef(nil)
    local u195 = React.useRef(nil)
    local u199 = React.useRef(nil)
    local v12 = React.useMemo(
        function() -- Line: 425; upvalues: u195 (val), FFlagMomentsNavigationEvent (upval), u199 (val)
            local v1 = {
                onTargetCommitted = function(a1, a2, a3) -- Line: 427; upvalues: u195 (upval); types: a1: number, a2: number
                    local current = u195.current

                    if current ~= nil then
                        current(a1, a2, a3)
                    end
                end,
            }

            if FFlagMomentsNavigationEvent then
                function v1.onUserStep(a1, a2) -- Line: 434; upvalues: u199 (upval); types: a1: number, a2: number
                    local current = u199.current

                    if current ~= nil then
                        current(a1, a2)
                    end
                end
            end

            return v1
        end,
        {}
    )
    local u208 = React.useRef(0)
    local u212 = React.useRef(false)
    local u216 = React.useRef(0)
    local u220 = React.useRef(nil)
    local v13 = {u136}
    local u227 = React.useCallback(
        function(a1)
            -- Line: 449
            -- upvalues: u212 (val), u208 (val), u220 (val), FFlagMomentsNavigationEvent (upval), u216 (val), u136 (val)
            -- upvalues: FFlagMomentsParentTimeLimit (upval)
            if not u212.current
                and not (DateTime.now().UnixTimestampMillis < u208.current) then
                local current_2 = u220.current

                if FFlagMomentsNavigationEvent and a1 ~= nil and current_2 ~= nil then
                    current_2(a1)
                end

                u212.current = true
                local v1 = u216
                v1.current = v1.current + 1
                local current = u216.current

                u136.refresh()

                task.spawn(function()
                    -- Line: 464
                    -- upvalues: u212 (upval), current (val), u216 (upval), u136 (upval), u208 (upval)
                    -- upvalues: FFlagMomentsParentTimeLimit (upval)
                    local v1

                    while u212.current do
                        if current ~= u216.current then
                            break
                        end

                        v1 = u136.getStatus(false)

                        if v1 ~= "Loaded" and v1 ~= "Empty" then
                            if v1 == "Failed" then
                                u212.current = false
                                return
                            end

                            if FFlagMomentsParentTimeLimit and v1 == "LimitReached" then
                                u212.current = false
                                return
                            end

                            task.wait()
                            continue
                        end

                        u212.current = false
                        u208.current = DateTime.now().UnixTimestampMillis + 1000

                        return
                    end
                end)
            end
        end,
        v13
    )
    local v14 = {u136}
    local u233 = React.useCallback(
        function(a1) -- Line: 483; upvalues: u136 (val), u191 (val)
            u136.prependItem({kind = "moment", moment = a1})

            local current = u191.current

            if current ~= nil then
                current.scrollToIndex(1)
            end
        end,
        v14
    )
    local u237_2 = React.useRef(nil)
    local u242 = useMomentsHost().openAvatarLookTryOn ~= nil
    local v15 = {
        u102,
        u242,
        FFlagMomentsPostInsightsIxpEnabled and source.recommendationSource or false,
    }
    local u269 = React.useCallback(
        function(a1)
            -- Line: 498
            -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), FFlagMomentsDeferAvatarPostsHydration (upval)
            -- upvalues: FFlagMomentsPostInsightsIxpEnabled (upval), Moments (upval), source (val), u237_2 (val)
            -- upvalues: logMomentViewBegan (upval), u102 (val), FFlagMomentsNavigationEvent (upval)
            -- upvalues: FFlagMomentsImpressionPrimaryEntity (upval), u242 (val)
            local current, moment, v1, v2

            if a1.kind == "moment" then
                moment = a1.moment

                if FFlagMomentsDeferAvatarPostsHydration
                    and a1.kind == "avatarMoment"
                    and a1.deferred ~= nil then
                    v1 = a1.deferred.getLoadResult(false)

                    if v1 ~= nil and v1.item ~= nil then
                        moment = v1.item.moment

                        if FFlagMomentsPostInsightsIxpEnabled then
                            require(Moments.Analytics.logPostInsightsLayerExposure)(moment, source.recommendationSource)
                        end

                        current = u237_2.current
                        v2 = if not FFlagMomentsImpressionPrimaryEntity then nil else u242

                        logMomentViewBegan(moment, u102.getSessionSource(false), if not FFlagMomentsNavigationEvent then nil else if current == nil then nil else current(), v2)

                        return
                    end

                    return
                end

                if FFlagMomentsPostInsightsIxpEnabled then
                    require(Moments.Analytics.logPostInsightsLayerExposure)(moment, source.recommendationSource)
                end

                current = u237_2.current
                v2 = if not FFlagMomentsImpressionPrimaryEntity then nil else u242

                logMomentViewBegan(moment, u102.getSessionSource(false), if not FFlagMomentsNavigationEvent then nil else if current == nil then nil else current(), v2)

                return
            end

            if FFlagMomentsRenderAvatarPostsInFeed and a1.kind == "avatarMoment" then
                moment = a1.moment

                if FFlagMomentsDeferAvatarPostsHydration
                    and a1.kind == "avatarMoment"
                    and a1.deferred ~= nil then
                    v1 = a1.deferred.getLoadResult(false)

                    if v1 ~= nil and v1.item ~= nil then
                        moment = v1.item.moment

                        if FFlagMomentsPostInsightsIxpEnabled then
                            require(Moments.Analytics.logPostInsightsLayerExposure)(moment, source.recommendationSource)
                        end

                        current = u237_2.current
                        v2 = if not FFlagMomentsImpressionPrimaryEntity then nil else u242

                        logMomentViewBegan(moment, u102.getSessionSource(false), if not FFlagMomentsNavigationEvent then nil else if current == nil then nil else current(), v2)

                        return
                    end

                    return
                end

                if FFlagMomentsPostInsightsIxpEnabled then
                    require(Moments.Analytics.logPostInsightsLayerExposure)(moment, source.recommendationSource)
                end

                current = u237_2.current
                v2 = if not FFlagMomentsImpressionPrimaryEntity then nil else u242

                logMomentViewBegan(moment, u102.getSessionSource(false), if not FFlagMomentsNavigationEvent then nil else if current == nil then nil else current(), v2)
            end
        end,
        v15
    )
    local u285 = a1.telemetry ~= nil
    local v16 = {u285}
    v15 = React.useCallback(
        function(a1, a2)
            -- Line: 528
            -- upvalues: Moments (upval), fireAnalyticsEvent (upval), EventNames (upval), u285 (val)
            local makeMomentsNavigationFields = require(Moments.Analytics.makeMomentsNavigationFields)
            fireAnalyticsEvent(
                EventNames.MomentsNavigationEvent,
                makeMomentsNavigationFields({
                    feedItemId = a1.itemId,
                    viewId = a2.viewId,
                    durationSeconds = a2.durationSeconds,
                    destinationType = a2.destination,
                    itemPosition = a2.itemPosition,
                    tracingId = a1.tracingId,
                    includeRecommendationDetail = u285,
                    clientEventTimestampMs = DateTime.now().UnixTimestampMillis,
                })
            )
        end,
        v16
    )
    local v17 = {u102, source}
    local v18 = React.useCallback(
        function(a1)
            -- Line: 546
            -- upvalues: logFeedEndStateReached (upval), u102 (val), source (val)
            -- types: a1: number
            logFeedEndStateReached({
                source = u102.getSessionSource(false),
                recommendationSource = source.recommendationSource or "",
                feedSourceId = source.id or "",
                itemPosition = a1,
            })
        end,
        v17
    )
    local u392 = useFeedTelemetry(
        u136.pager,
        {
            telemetry = telemetry,
            active = active and not u152,
            getAttribution = feedItemAttribution,
            recommendationSource = source.recommendationSource,
            onItemBecameActive = u269,
            onEndStateReached = v18,
            onViewEnded = if not FFlagMomentsNavigationEvent then nil else v15,
            inactiveDestination = if not FFlagMomentsNavigationEvent then nil else a1.inactiveDestination,
            getIsAway = if not FFlagMomentsEndDwellWhenAppHidden then
                nil
            else
                require(Parent.AppAttention.GetAppAttentionStore)(false).getIsAway,
            visible = if not FFlagMomentsEndDwellWhenAppHidden then nil else playbackActive,
        }
    )
    u237_2.current = u392.getViewId
    u220.current = u392.flushView
    u199.current = u392.noteUserStep
    local useImperativeHandle = React.useImperativeHandle
    local controllerRef = a1.controllerRef
    local v19 = {u233, u227, u392.flushView}

    useImperativeHandle(
        controllerRef,
        function() -- Line: 573; upvalues: u233 (val), u227 (val), u392 (val)
            return {prependMoment = u233, refresh = u227, flushView = u392.flushView}
        end,
        v19
    )

    local u450 = React.useRef(playbackActive)
    v19 = {playbackActive, u136, u269}

    React.useEffect(
        function() -- Line: 586; upvalues: u450 (val), playbackActive (ref), u136 (val), u269 (val)
            local current = u450.current
            u450.current = playbackActive

            if playbackActive and not current then
                local v1 = u136.pager.getCurrentItem(false)

                if v1 ~= nil then
                    u269(v1)
                end
            end
        end,
        v19
    )

    local u480 = React.useCallback(
        function() -- Line: 597; upvalues: u191 (val)
            local current = u191.current

            if current ~= nil then
                current.next()
            end
        end,
        {}
    )
    local v20 = React.useCallback(
        function() -- Line: 603; upvalues: u191 (val)
            local current = u191.current

            if current ~= nil then
                current.previous()
            end
        end,
        {}
    )
    v19 = nil
    local v21 = nil

    if FFlagMomentsOptimisticProfilePending then
        v19 = SignalsReact.useSignalState(u136.getInitialIndex)
        v21 = SignalsReact.useSignalState(u136.getError)
    end

    local v22 = FFlagMomentsFixTappedMomentIndex

    if v22 then
        v22 = false

        if v19 ~= nil then
            v22 = v19 ~= (1 / 0)
        end
    end

    local u509 = SignalsReact.useSignalState(u136.getLoadMoreFailed)
    local u513 = React.useRef({})
    local v23 = {u136}

    React.useEffect(
        function() -- Line: 627; upvalues: u216 (val), u212 (val), u208 (val)
            return function() -- Line: 628; upvalues: u216 (upval), u212 (upval), u208 (upval)
                local v1 = u216
                v1.current = v1.current + 1
                u212.current = false
                u208.current = 0
            end
        end,
        v23
    )

    local u553 = React.useRef(false)
    local u557 = React.useRef(false)

    React.useEffect(
        function()
            -- Line: 640
            -- upvalues: u553 (val), u20 (val), MomentsSurfaceLoadManager (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval)
            if not u553.current then
                u553.current = true

                if u20 then
                    MomentsSurfaceLoadManager.renderStarted()
                    MomentsSurfaceLoadManager.surfaceMounted()
                end

                local v1 = fireAnalyticsEvent
                local MomentsFirstUIRenderedTimestamp = EventNames.MomentsFirstUIRenderedTimestamp
                local v2 = {}
                local UnixTimestampMillis = if not u20 then
                    DateTime.now().UnixTimestampMillis
                else
                    if not MomentsSurfaceLoadManager.isSessionActive() then
                        DateTime.now().UnixTimestampMillis
                    else
                        MomentsSurfaceLoadManager.elapsedMs()
                v2.value = UnixTimestampMillis

                v1(MomentsFirstUIRenderedTimestamp, v2)
            end
        end,
        {}
    )

    local v24 = {u149}
    React.useEffect(
        function()
            -- Line: 659
            -- upvalues: u20 (val), u557 (val), u149 (val), fireAnalyticsEvent (upval), EventNames (upval)
            if u20 then
                return
            end

            if not u557.current then
                if u149 == "Loaded" or u149 == "LoadingMore" then
                    u557.current = true
                    fireAnalyticsEvent(
                        EventNames.MomentsFirstContentLoadedTimestamp,
                        {value = DateTime.now().UnixTimestampMillis}
                    )
                end
            end
        end,
        v24
    )

    local u598 = React.useRef(nil)
    local v25 = {u149}

    React.useEffect(
        function()
            -- Line: 675
            -- upvalues: u149 (val), u598 (val), fireAnalyticsEvent (upval), EventNames (upval), source (val)
            -- upvalues: u136 (val)
            if u149 ~= u598.current then
                if u149 == "Failed" then
                    fireAnalyticsEvent(
                        EventNames.FeedLoadFailed,
                        {
                            recommendationSource = source.recommendationSource or "",
                            feedSourceId = source.id or "",
                            failureReason = u136.getError(false) or "",
                        }
                    )
                elseif u149 == "Empty" then
                    fireAnalyticsEvent(
                        EventNames.FeedNoMomentsFetched,
                        {
                            recommendationSource = source.recommendationSource or "",
                            feedSourceId = source.id or "",
                        }
                    )
                end
            end

            u598.current = u149
        end,
        v25
    )

    local u614 = React.useRef(false)
    local v26 = {u509}

    React.useEffect(
        function()
            -- Line: 698
            -- upvalues: u509 (val), u614 (val), u136 (val), feedItemAttribution (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), source (val)
            if u509 and not u614.current then
                local v1 = u136.pager.getItems(false)[u136.pager.getCurrentIndex(false)]
                local v2 = if v1 == nil then nil else feedItemAttribution(v1)

                fireAnalyticsEvent(
                    EventNames.FeedLoadMoreFailed,
                    {
                        recommendationSource = source.recommendationSource or "",
                        feedSourceId = source.id or "",
                        itemId = if v2 == nil then nil else v2.itemId,
                        tracingId = if v2 == nil then nil else v2.tracingId,
                    }
                )
            end

            u614.current = u509
        end,
        v26
    )

    v26 = {u136}
    local u628 = React.useCallback(
        function() -- Line: 713; upvalues: u136 (val), u191 (val)
            local v1 = u136.pager.getCurrentIndex(false)
            local current = u191.current

            if current ~= nil then
                current.removeItem(v1)
            end
        end,
        v26
    )
    local v27 = {u109, u102, u105, u100, u628}
    v25 = React.useCallback(
        function()
            -- Line: 725
            -- upvalues: u109 (val), u102 (val), deleteMoment (upval), u249 (upval), Parent (upval), u628 (val)
            -- upvalues: FFlagMomentsRemoveDeletedFromProfile (upval), FFlagMomentsOptimisticProfilePending (upval)
            -- upvalues: GetDeletedMomentsStore (upval), makeFeedActionFields (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), u105 (val), u100 (val)
            if not u109 then
                u102.clearPendingDeletion()
                return
            end

            local momentId = u109.momentId
            local feedItemId = u109.feedItemId
            local feedSessionId = u109.feedSessionId

            if feedItemId ~= nil and feedItemId ~= "" then
                task.spawn(function()
                    -- Line: 740
                    -- upvalues: deleteMoment (upval), feedItemId (val), u249 (upval), Parent (upval), momentId (val)
                    local v1, v2 = deleteMoment(feedItemId):await()

                    if not v1 then
                        if u249 == nil then
                            u249 = require(Parent.Loggers).Logger:new("Moments.Feed")
                        end

                        u249:warning("Failed to delete moment {}: {}", momentId, (tostring(v2)))
                    end
                end)

                u628()

                if FFlagMomentsRemoveDeletedFromProfile or FFlagMomentsOptimisticProfilePending then
                    GetDeletedMomentsStore(false).markDeleted(momentId)
                end

                local v1 = makeFeedActionFields(momentId, feedItemId, feedSessionId, "delete")

                if v1 then
                    fireAnalyticsEvent(EventNames.MomentItemDeleted, v1)
                end

                u105.triggerToast({text = "", variant = "snackbar", title = u100.deletedToast})
                u102.clearPendingDeletion()

                return
            end

            u102.clearPendingDeletion()
        end,
        v27
    )
    local v28 = {u102}
    v26 = React.useCallback(
        function() -- Line: 773; upvalues: u102 (val)
            u102.clearPendingDeletion()
        end,
        v28
    )
    local v29 = {source}
    local u696 = React.useCallback(
        function(a1, a2)
            -- Line: 777
            -- upvalues: u249 (upval), Parent (upval), makeMediaLoadEventFields (upval), source (val)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
            -- types: a2: string?
            if u249 == nil then
                u249 = require(Parent.Loggers).Logger:new("Moments.Feed")
            end

            u249:debug("Filtering moment after media load failure | momentId: {}, assetId: {}, captureType: {}, failureReason: {}", a1.momentId, tostring(a1.assetId), a1.metadata.captureType.Name, a2 or "nil")

            local v1 = makeMediaLoadEventFields(a1, source)

            if a2 ~= nil then
                v1.failureReason = a2
            end

            fireAnalyticsEvent(EventNames.FeedMediaLoadFailed, v1)
        end,
        v29
    )
    local v30 = {u136, u696}
    local u703 = React.useCallback(
        function(a1, a2)
            -- Line: 792
            -- upvalues: FFlagMomentsDeferAvatarPostsHydration (upval), u513 (val), u136 (val)
            -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), u696 (val)
            -- upvalues: FFlagMomentsFixTappedMomentIndex (upval), u191 (val)
            -- types: a1: string, a2: string?
            local current, v1, v2

            if not FFlagMomentsDeferAvatarPostsHydration and u513.current[a1] then
                return
            end

            local v3 = u136.pager.getItems(false)
            local v4 = nil
            local v5 = nil
            local v6, v7 = a1, a2

            for i, j in v3, v4, v5 do
                if j.kind ~= "moment" then
                    if FFlagMomentsRenderAvatarPostsInFeed
                        and j.kind == "avatarMoment"
                        and j.moment.momentId == v6 then
                        if not FFlagMomentsDeferAvatarPostsHydration then
                            u513.current[v6] = true
                            u696(j.moment, v7)

                            if FFlagMomentsFixTappedMomentIndex and u136.isInitialMoment(j) then
                                v2 = table.clone(v3)
                                v2[i] = {kind = "unavailableMoment", isModerated = false, targetId = v6}

                                u136.pager.setItems(v2)

                                return
                            end

                            current = u191.current

                            if current ~= nil then
                                current.removeItem(i)
                                return
                            end

                            u136.pager.removeItem(i)

                            return
                        end

                        if u513.current[if j.kind ~= "avatarMoment" then v6 else if j.deferred == nil then v6 else j] then
                            return
                        end

                        u513.current[v1] = true
                        u696(j.moment, v7)

                        if FFlagMomentsFixTappedMomentIndex and u136.isInitialMoment(j) then
                            v2 = table.clone(v3)
                            v2[i] = {kind = "unavailableMoment", isModerated = false, targetId = v6}

                            u136.pager.setItems(v2)

                            return
                        end

                        current = u191.current

                        if current ~= nil then
                            current.removeItem(i)
                            return
                        end

                        u136.pager.removeItem(i)

                        return
                    end

                    continue
                end

                if j.moment.momentId == v6 then
                    if not FFlagMomentsDeferAvatarPostsHydration then
                        u513.current[v6] = true
                        u696(j.moment, v7)

                        if FFlagMomentsFixTappedMomentIndex and u136.isInitialMoment(j) then
                            v2 = table.clone(v3)
                            v2[i] = {kind = "unavailableMoment", isModerated = false, targetId = v6}

                            u136.pager.setItems(v2)

                            return
                        end

                        current = u191.current

                        if current ~= nil then
                            current.removeItem(i)
                            return
                        end

                        u136.pager.removeItem(i)

                        return
                    end

                    if u513.current[if j.kind ~= "avatarMoment" then v6 else if j.deferred == nil then v6 else j] then
                        return
                    end

                    u513.current[v1] = true
                    u696(j.moment, v7)

                    if FFlagMomentsFixTappedMomentIndex and u136.isInitialMoment(j) then
                        v2 = table.clone(v3)
                        v2[i] = {kind = "unavailableMoment", isModerated = false, targetId = v6}

                        u136.pager.setItems(v2)

                        return
                    end

                    current = u191.current

                    if current ~= nil then
                        current.removeItem(i)
                        return
                    end

                    u136.pager.removeItem(i)

                    return
                end
            end
        end,
        v30
    )
    local v31 = {u136, source}
    v29 = React.useCallback(
        function(a1)
            -- Line: 840
            -- upvalues: Analytics (upval), u136 (val), FFlagMomentsFeedMediaLoadAttemptedEvent (upval)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeMediaLoadEventFields (upval), source (val)
            -- types: a1: string
            Analytics.reportMomentsFeedMediaLoad("attempted", u136.observabilityFeedType)

            if FFlagMomentsFeedMediaLoadAttemptedEvent then
                for i, j in u136.pager.getItems(false) do
                    if j.kind == "moment" and j.moment.momentId == a1 then
                        fireAnalyticsEvent(EventNames.FeedMediaLoadAttempted, (makeMediaLoadEventFields(j.moment, source)))
                        return
                    end
                end
            end
        end,
        v31
    )
    local v32 = {u136, u703}
    local u717 = React.useCallback(
        function(a1, a2)
            -- Line: 853
            -- upvalues: Analytics (upval), u136 (val), u703 (val)
            -- types: a1: string, a2: string?
            Analytics.reportMomentsFeedMediaLoad("failed", u136.observabilityFeedType, a2)
            u703(a1, a2)
        end,
        v32
    )

    if FFlagMomentsDeferAvatarPostsHydration then
        v1 = {u136, u717}
        React.useEffect(
            function() -- Line: 860; upvalues: Signals (upval), u136 (val), u717 (val)
                local u0 = {}
                local u1 = false
                local u5 = Signals.createEffect(function(a1)
                    -- Line: 863
                    -- upvalues: u136 (upval), u0 (val), u1 (ref), u717 (upval)
                    local v1
                    local v2 = u136.pager.getItems(a1)

                    for i, j in v2 do
                        if j.kind == "avatarMoment" and j.deferred ~= nil then
                            v1 = j.deferred.getLoadResult(a1)
                            local momentId = j.moment.momentId

                            if v1 ~= nil and v1.item == nil and not u0[j] then
                                u0[j] = true
                                task.defer(function() -- Line: 871; upvalues: u1 (upval), u717 (upval), momentId (val)
                                    if not u1 then
                                        u717(momentId, "avatar post hydration failed")
                                    end
                                end)
                            end
                        end
                    end

                    local reconcileStatusAfterRemoval = u136.reconcileStatusAfterRemoval

                    if #v2 == 0 and reconcileStatusAfterRemoval ~= nil then
                        reconcileStatusAfterRemoval()
                    end
                end)

                return function() -- Line: 884; upvalues: u1 (ref), u5 (val)
                    u1 = true
                    u5()
                end
            end,
            v1
        )
    end

    local useMemo_3 = React.useMemo
    v1 = {
        u136,
        active,
        playbackActive,
        source,
        telemetry,
        u392.flushView,
        u97,
        u628,
        u480,
        u63,
        a1.caughtUpState,
    }
    v31 = useMemo_3(
        function()
            -- Line: 892
            -- upvalues: u136 (val), active (val), playbackActive (ref), FFlagMomentsRenderAvatarPostsInFeed (upval)
            -- upvalues: FFlagMomentsCommentDeepLinks (upval), source (val), telemetry (val)
            -- upvalues: FFlagMomentsCreatorFollowPreference (upval), FFlagMomentsCommentLevelEvents (upval), u392 (val)
            -- upvalues: u97 (val), u628 (val), FFlagMomentsNotInterested (upval), u63 (ref), u236 (upval), u480 (val)
            -- upvalues: a1 (val)
            local v1 = {
                getStatus = u136.getStatus,
                isActiveFeed = active,
                isPlaybackActive = playbackActive,
            }
            v1.getCurrentIndex = if not FFlagMomentsRenderAvatarPostsInFeed then
                nil
            else
                u136.pager.getCurrentIndex
            v1.getCurrentItem = if not FFlagMomentsCommentDeepLinks then
                nil
            else
                u136.pager.getCurrentItem
            v1.recommendationSource = source.recommendationSource

            function v1.logAction(a1, a2, a3) -- Line: 900; upvalues: telemetry (upval); types: a3: table
                return telemetry.logAction(a1, a2, a3)
            end

            v1.logPreference = if not FFlagMomentsCreatorFollowPreference then
                nil
            else
                function(a1, a2) -- Line: 908; upvalues: telemetry (upval)
                    local logPreference = telemetry.logPreference
                    assert(logPreference ~= nil, "Expected preference telemetry when follow preferences are enabled")
                    logPreference(a1, a2)
                end
            v1.logCommentImpression = if not FFlagMomentsCommentLevelEvents then
                nil
            else
                telemetry.logCommentImpression
            v1.logCommentAction = if not FFlagMomentsCommentLevelEvents then
                nil
            else
                telemetry.logCommentAction
            v1.flushView = u392.flushView
            v1.getChromeVisible = u97.getChromeVisible
            v1.revealChrome = u97.revealChrome
            v1.removeCurrentItem = u628
            v1.setNotInterestedSheetOpen = if not FFlagMomentsNotInterested then
                nil
            else
                if not u63 then nil else if telemetry == u236 then nil else u63
            v1.scrollToNext = u480
            v1.loadMoreBeyondLimit = u136.loadBeyondLimit
            v1.getCanLoadMoreBeyondLimit = u136.getCanLoadMoreBeyondLimit
            v1.caughtUpState = a1.caughtUpState

            return v1
        end,
        v1
    )
    v32 = true

    if u149 ~= "Loaded" then
        v32 = u149 == "LoadingMore"
    end

    local v33 = v5

    if v33 then
        v33 = false

        if u149 ~= "Failed" then
            v33 = false

            if u149 ~= "Empty" then
                v33 = not u152
            end
        end
    end

    local v34 = FFlagMomentsHideNavBarOnScroll and a1.appNavBarHideAfterSwipes ~= nil
    local v35 = React.createElement(
        ImmersiveChromeController,
        {
            pager = u136.pager,
            active = active and playbackActive,
            controllerRef = u191,
            coveringOverlay = v3,
            hideAppNavBarAfterSwipes = if not v34 then nil else a1.appNavBarHideAfterSwipes,
        }
    )
    local createElement_2 = React.createElement
    local Provider = FeedContext.Provider
    local v36 = {}
    local createElement_3 = React.createElement
    local v37 = {
        BackgroundTransparency = 1,
        AnchorPoint = a1.AnchorPoint,
        LayoutOrder = a1.LayoutOrder,
        Position = a1.Position,
    }
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v37.Size = Size
    v37.ZIndex = a1.ZIndex
    local v38 = {
        Pager = withLimitReachedHidden(
            u152,
            React.createElement(
                VerticalPager,
                {
                    ZIndex = 1,
                    store = u136.pager,
                    renderItem = renderFeedItem,
                    keyExtractor = feedItemKey,
                    analytics = v12,
                    onEndReached = u136.loadMore,
                    active = v33,
                    controllerRef = u191,
                    initialIndex = if not FFlagMomentsOptimisticProfilePending then
                        a1.initialIndex
                    else
                        if not v22 then v19 or a1.initialIndex else nil,
                    tuning = a1.pager,
                    Size = UDim2.fromScale(1, 1),
                }
            )
        ),
    }
    local createElement_5 = React.createElement
    local v39 = {zIndex = 2, status = u149}
    local v40 = u509 or FFlagMomentsOptimisticProfilePending and v21 ~= nil
    v39.loadMoreFailed = v40
    v39.onRetry = u136.retry
    v39.emptyContent = a1.emptyContent
    v39.emptyState = a1.emptyState
    v39.active = if not FFlagMomentsContextualMenuFocusNavigation then nil else v5
    v38.StateOverlay = createElement_5(FeedStateView, v39)
    v38.NavBar = if not showNavigationBar or not v32 then
        nil
    else
        React.createElement(
            FeedNavigationBar,
            {
                zIndex = 3,
                pager = u136.pager,
                active = v5,
                onScrollToNext = u480,
                onScrollToPrevious = v20,
            }
        )
    v38.ImmersiveController = if not v34 then v35 else nil
    v38.ImmersiveControllerAppNavBar = if not v34 then nil else v35
    v38.SwipeLatency = React.createElement(
        SwipeLatencyTracker,
        {pager = u136.pager, controllerRef = u191, onTargetCommittedRef = u195}
    )
    v38.DeletionDialog = if u109 == nil then
        nil
    else
        if not FFlagMomentsSearchInterface then
            React.createElement(
                DeletionConfirmationDialog,
                {onCancel = v26, onConfirm = v25}
            )
        else
            if not active then
                nil
            else
                React.createElement(
                    DeletionConfirmationDialog,
                    {onCancel = v26, onConfirm = v25}
                )
    v36.Root = createElement_3("Frame", v37, v38)
    local v41 = createElement_2(
        Provider,
        {value = v31},
        v36
    )
    local createElement_9 = React.createElement
    v36 = {
        pager = u136.pager,
        playbackActive = v8,
        createCoordinator = a1.createCoordinator,
        onMediaItemLoadAttempted = v29,
        onMediaItemFailed = u717,
    }

    if not u20 then
        v2 = v41
    else
        v2 = {Feed = v41}
        v2.SurfaceReadyTracker = React.createElement(
            SurfaceReadyTracker,
            {pager = u136.pager}
        )
    end

    return (createElement_9(MomentMediaCoordinatorProvider, v36, v2))
end