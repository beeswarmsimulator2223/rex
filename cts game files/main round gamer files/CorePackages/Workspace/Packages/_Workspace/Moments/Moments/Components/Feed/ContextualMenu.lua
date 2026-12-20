-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.ContextualMenu
-- Decompile time: 55.01 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local BuilderIcons = require(Parent.BuilderIcons)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ReactUtils = require(Parent.ReactUtils)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local Speaker = BuilderIcons.Icon.Speaker
local SpeakerSlash = BuilderIcons.Icon.SpeakerSlash
local ThreeDotsVertical = BuilderIcons.Icon.ThreeDotsVertical
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local View = Foundation.View
local useFocusOnMount = FocusNavigationUtils.useFocusOnMount
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization
local useToggleState = MomentsCommon.Hooks.useToggleState
local checkDebugAccess = require(Moments.Utils.checkDebugAccess)
local getPostFeedItemId = require(Moments.Utils.getPostFeedItemId)
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local reportMomentsEngagement = MomentsCommon.Analytics.reportMomentsEngagement
local EventNames = MomentsCommon.Analytics.EventNames
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource
local reportModalCovering = MomentsCommon.Media.reportModalCovering
local accountSettingsCovering = require(Moments.Components.Feed.accountSettingsCovering)
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local makeFeedActionFields = require(Moments.Analytics.makeFeedActionFields)
local makeRecommendationAttribution = require(Moments.Analytics.makeRecommendationAttribution)

require(Moments.Analytics.RecommendationContentType)

local reportMoment = require(Moments.Moderation.reportMoment)
local useFeed = (require(Moments.Components.Feed.FeedContext)).useFeed
local useMomentsSession = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local GetModeratedItemsStore = require(Moments.Stores.GetModeratedItemsStore)
local GetToastStore = require(Moments.Stores.GetToastStore)
local SignalActionType = require(Moments.Enums.SignalActionType)
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsServeEDPVideos = SharedFlags.FFlagMomentsServeEDPVideos
local u141 = game:DefineFastFlag("MomentsUseSmallOverflowMenu", false)
local u147 = game:DefineFastFlag("MomentsReportButtonAnalytics", false)
local FFlagMomentsContextualMenuFocusNavigation = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local u156 = FFlagMomentsContextualMenuFocusNavigation or FFlagMomentsSearchInterface
local FFlagMomentsPersonalizedRecommendationsEntryPoint = require(Moments.Flags.FFlagMomentsPersonalizedRecommendationsEntryPoint)
local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsNotInterested = require(Moments.Flags.FFlagMomentsNotInterested)
local FFlagMomentsStatsDeepLink = SharedFlags.FFlagMomentsStatsDeepLink
local useStatsDeepLinkPostInsights = require(Moments.Components.PostInsights.useStatsDeepLinkPostInsights)
local getPostInsightsPageStore = require(Moments.Components.PostInsights.getPostInsightsPageStore)
local postInsightsStrings = require(Moments.Components.PostInsights.postInsightsStrings)
local PostInsightsCoachmark = require(Moments.Components.PostInsights.PostInsightsCoachmark)
local dismissPostInsightsCoachmark = require(Moments.Components.PostInsights.dismissPostInsightsCoachmark)
local FFlagMomentsOverflowButtonAnalytics = require(Moments.Flags.FFlagMomentsOverflowButtonAnalytics)
local GetFFlagMomentsCoachmarkPersistence = MomentsCommon.Flags.GetFFlagMomentsCoachmarkPersistence

require(Moments.Components.Feed.Items.Moment.createMomentStore)

local ReportMomentDialog = require(Moments.Components.Feed.ReportMomentDialog)
local IpReportConfirmationDialog = require(Moments.Components.Feed.IpReportConfirmationDialog)
local useMomentsHost = require(Moments.MomentsHostContext).useMomentsHost
local LocalPlayer = Players.LocalPlayer

local function isOwnMoment(a1) -- Line: 87; upvalues: LocalPlayer (val)
    local creatorId = a1.creatorId
    return creatorId == (if not LocalPlayer then nil else LocalPlayer.UserId)
end

local u224 = {
    showDetails = "Feature.Moments.Action.ShowDetails",
    hideDetails = "Feature.Moments.Action.Hide",
    expand = "Feature.Moments.Action.Expand",
    minimize = "Feature.Moments.Action.Minimize",
    notInterested = "Feature.Moments.Action.NotInterested",
    report = "Feature.Moments.Action.Report",
    delete = "Feature.Moments.Action.Delete",
    reportSubmittedTitle = "Feature.Moments.Label.ReportSubmittedTitle",
    reportSubmittedBody = "Feature.Moments.Label.ReportSubmittedBody",
}
local u227 = table.freeze({label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"})
local u228 = {}
u228[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u228[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function useContextualMenuFocusNavigation(a1, a2, a3, a4)
    -- Line: 118
    -- upvalues: FFlagMomentsContextualMenuFocusNavigation (val), RecommendationSource (val), ReactFocusNavigation (val)
    -- upvalues: FocusNavigationUtils (val), FocusNavigableSurfaceIdentifierEnum (val), React (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val), u228 (val)
    -- upvalues: useFocusOnMount (val), ReactUtils (val)
    -- types: a2: boolean, a3: boolean, a4: function
    local v1 = FFlagMomentsContextualMenuFocusNavigation
        or a1.recommendationSource == RecommendationSource.Search
    local v2 = v1 and a2
    local GuiService = game:GetService("GuiService")
    local u20 = ReactFocusNavigation.useFocusGuiObject()
    local v3 = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ModerationOverlay)
    local v4 = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.CentralOverlay)
    local u36 = React.useRef(nil)
    local u40 = React.useRef(nil)
    local v5 = false

    if v4 ~= nil then
        v5 = true

        if u36.current ~= nil then
            v5 = not u36.current:IsDescendantOf(v4)
        end
    end

    local v6 = {GuiService, a4, u20, a3}
    local u66 = React.useCallback(
        function() -- Line: 147; upvalues: GuiService (val), u40 (val), a4 (val), u36 (val), a3 (val), u20 (val)
            local SelectedCoreObject = GuiService.SelectedCoreObject
            local current = u40.current
            local v1 = false

            if current ~= nil then
                v1 = false

                if SelectedCoreObject ~= nil then
                    v1 = true

                    if SelectedCoreObject ~= current then
                        v1 = SelectedCoreObject:IsDescendantOf(current)
                    end
                end
            end

            a4()

            if v1 and u36.current ~= nil and not a3 then
                u20(u36.current, false)
            end
        end,
        v6
    )
    local v7 = {u66}
    local v8 = React.useMemo(
        function() -- Line: 159; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u66 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 162; upvalues: u66 (upval)
                    u66()
                    a1:cancel()
                end),
            }

            return v1
        end,
        v7
    )
    v7 = {
        shouldRestoreFocus = false,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isFocusable = v2,
    }
    local v9 = v2

    if v9 then
        v9 = false

        if v3 == nil then
            v9 = not v5
        end
    end

    v7.isAutoFocusRoot = v9
    v7.eventMap = u228
    v7.eventHandlers = v8
    v7, v9 = ReactFocusNavigation.useDefaultFocusBehavior((useFocusRoot(v7)))
    local v10 = useFocusOnMount(v7)
    local v11 = ReactUtils.useComposedRef(v9, u40)

    if not v1 then
        return nil, nil, nil, a4
    end

    return v11, v10, u36, u66
end

return function(a1)
    -- Line: 210
    -- upvalues: useLocalization (val), u224 (val), FFlagMomentsCreatorAnalytics (val), postInsightsStrings (val)
    -- upvalues: FFlagMomentsPersonalizedRecommendationsEntryPoint (val), u227 (val), useFeed (val)
    -- upvalues: FFlagMomentsNotInterested (val), SignalsReact (val), GetMomentsCapabilities (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), FFlagMomentsServeEDPVideos (val), useMomentsHost (val)
    -- upvalues: useToggleState (val), u156 (val), useContextualMenuFocusNavigation (val), React (val)
    -- upvalues: FFlagMomentsOverflowButtonAnalytics (val), makeFeedActionFields (val), LocalPlayer (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), useMomentsSession (val), GetMomentsPreferencesStore (val)
    -- upvalues: GetModeratedItemsStore (val), GetToastStore (val), checkDebugAccess (val), reportMoment (val)
    -- upvalues: makeRecommendationAttribution (val), SignalActionType (val), u147 (val), reportMomentsEngagement (val)
    -- upvalues: getPostFeedItemId (val), reportModalCovering (val), GetFFlagMomentsCoachmarkPersistence (val)
    -- upvalues: dismissPostInsightsCoachmark (val), getPostInsightsPageStore (val), FFlagMomentsStatsDeepLink (val)
    -- upvalues: useStatsDeepLinkPostInsights (val), RecommendationSource (val), Parent (val)
    -- upvalues: accountSettingsCovering (val), Foundation (val), FFlagMomentsOptimisticProfilePending (val)
    -- upvalues: FFlagMomentsSearchInterface (val), Menu (val), u141 (val), IconButton (val), ThreeDotsVertical (val)
    -- upvalues: PostInsightsCoachmark (val), ReportMomentDialog (val), IpReportConfirmationDialog (val), Moments (val)
    -- upvalues: View (val), SpeakerSlash (val), Speaker (val)
    -- types: a1: table
    local u103, u145, u413, u83, v1, v2, v3, v4, v5
    local u3 = useLocalization(u224)
    local analytics = ""

    if FFlagMomentsCreatorAnalytics then
        analytics = useLocalization(postInsightsStrings.MENU_KEYS).analytics
    end

    local label = ""

    if FFlagMomentsPersonalizedRecommendationsEntryPoint then
        label = useLocalization(u227).label
    end

    local u18 = useFeed()
    local u22 = FFlagMomentsNotInterested

    if u22 then
        u22 = u18.setNotInterestedSheetOpen ~= nil
    end

    local v6 = if not FFlagMomentsPersonalizedRecommendationsEntryPoint then
        false
    else
        SignalsReact.useSignalState(GetMomentsCapabilities(false).getCanShowPersonalizedRecommendationsEntryPoint)
    local u44 = FFlagMomentsRenderAvatarPostsInFeed

    if u44 then
        u44 = false

        if a1.moment.postAsset ~= nil then
            u44 = a1.moment.postAsset.isAvatar == true
        end
    end

    local u50 = FFlagMomentsServeEDPVideos

    if u50 then
        u50 = a1.moment.entityType == "edpVideo"
    end

    local openMomentsFeedReport = useMomentsHost().openMomentsFeedReport
    local u55 = useToggleState()
    local v7 = nil
    local u76 = nil
    local v8 = nil
    local disable = u55.disable

    if u156 then
        local v9, v10
        v1, v9, v2, v10 = useContextualMenuFocusNavigation(u18, u55.enabled, a1.isDisabled, u55.disable)
        v7 = v1
        u76 = v9
        v8 = v2
        disable = v10
    end

    v1, u83 = React.useState(false)
    v2 = if not FFlagMomentsNotInterested then nil else useToggleState()
    local enable = if v2 == nil then nil else v2.enable

    if not FFlagMomentsNotInterested or enable == nil then
        u103 = nil
    else
        local v11 = {disable, enable}
        u103 = React.useCallback(
            function() -- Line: 252; upvalues: disable (ref), enable (val)
                disable()
                enable()
            end,
            v11
        )
    end

    local v12 = nil
    local u126 = nil
    local v13 = nil

    if FFlagMomentsServeEDPVideos then
        local v14
        v3, v14 = React.useState(false)
        v12 = v3
        local u116 = v14
        local u120 = React.useRef(nil)
        u126 = React.useCallback(
            function(a1) -- Line: 270; upvalues: u120 (val), u116 (ref); types: a1: function
                u120.current = a1
                u116(true)
            end,
            {}
        )
        local u133 = (React.useCallback(
            function() -- Line: 276; upvalues: u120 (val), u116 (ref)
                u120.current = nil
                u116(false)
            end,
            {}
        ))
        v4 = {u133}
        v13 = React.useCallback(
            function() -- Line: 283; upvalues: u120 (val), u133 (val)
                local current = u120.current
                u133()

                if current then
                    current()
                end
            end,
            v4
        )
    end

    v3, u145 = React.useState(false)
    local v15, u150 = React.useState("------")
    local useCallback_5 = React.useCallback
    local v16 = {
        u55.enabled,
        u55.enable,
        disable,
        if not FFlagMomentsOverflowButtonAnalytics then false else a1.moment,
    }
    v4 = useCallback_5(
        function()
            -- Line: 302
            -- upvalues: u55 (val), disable (ref), FFlagMomentsOverflowButtonAnalytics (upval), a1 (val)
            -- upvalues: makeFeedActionFields (upval), LocalPlayer (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval)
            if u55.enabled then
                disable()
                return
            end

            u55.enable()

            if FFlagMomentsOverflowButtonAnalytics then
                local recommendationMetadata = a1.moment.recommendationMetadata
                local v1 = makeFeedActionFields(a1.moment.momentId, if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId, if recommendationMetadata == nil then nil else recommendationMetadata.tracingId, "overflow")

                if v1 ~= nil then
                    v1.isOwnMoment = tostring(a1.moment.creatorId == (if not LocalPlayer then nil else LocalPlayer.UserId))
                    fireAnalyticsEvent(EventNames.FeedOverflowButtonPressed, v1)
                end
            end
        end,
        v16
    )
    local u185 = useMomentsSession()
    local u188 = GetMomentsPreferencesStore(false)
    local u191 = GetModeratedItemsStore(false)
    local u194 = GetToastStore(false)
    local u198 = SignalsReact.useSignalState(u185.getHideDetails)
    local u202 = SignalsReact.useSignalState(u188.getMinimized)
    local useCallback_6 = React.useCallback
    local v17 = {a1.moment, disable, u185.toggleFeedDetailVisibility}
    local u212 = useCallback_6(
        function()
            -- Line: 339
            -- upvalues: disable (ref), u185 (val), fireAnalyticsEvent (upval), EventNames (upval), a1 (val)
            disable()
            u185.toggleFeedDetailVisibility()

            fireAnalyticsEvent(
                EventNames.FeedHideDetailsButtonPressed,
                {momentId = a1.moment.momentId}
            )
        end,
        v17
    )
    local useCallback_7 = React.useCallback
    local v18 = {a1.moment, disable, u188.toggleFeedScaleType}
    local u220 = useCallback_7(
        function()
            -- Line: 347
            -- upvalues: disable (ref), u188 (val), fireAnalyticsEvent (upval), EventNames (upval), a1 (val)
            disable()
            u188.toggleFeedScaleType()

            fireAnalyticsEvent(
                EventNames.FeedMinimizeButtonPressed,
                {momentId = a1.moment.momentId}
            )
        end,
        v18
    )
    local useCallback_8 = React.useCallback
    local v19 = {disable, u188.toggleFeedDebugMode}
    local u227_2 = useCallback_8(
        function() -- Line: 355; upvalues: checkDebugAccess (upval), u188 (val), disable (ref)
            if checkDebugAccess() then
                u188.toggleFeedDebugMode()
            end

            disable()
        end,
        v19
    )
    local useCallback_9 = React.useCallback
    local v20 = {
        a1.moment,
        u18.logAction,
        u18.removeCurrentItem,
        u191.markReported,
        u194.triggerToast,
        u3,
    }
    local u258 = useCallback_9(
        function(a1_2, a2, a3)
            -- Line: 363
            -- upvalues: a1 (val), reportMoment (upval), makeRecommendationAttribution (upval), u18 (val)
            -- upvalues: SignalActionType (upval), makeFeedActionFields (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), u191 (val), u194 (val), u3 (val)
            -- types: a1_2: string?, a2: boolean?, a3: boolean?
            local v1

            if not a1.moment then
                return nil
            end

            local v2 = true
            local v3 = true
            local v4 = nil

            if not a3 then
                local err, success
                success, err, v1 = pcall(function()
                    -- Line: 372
                    -- upvalues: reportMoment (upval), a1 (upval), a1_2 (val)
                    return reportMoment(a1.moment.recommendationMetadata.feedItemId, a1_2):await()
                end)
                v2 = success
                v3 = err
                v4 = v1
            end

            local recommendationMetadata = a1.moment.recommendationMetadata
            local u25 = makeRecommendationAttribution(recommendationMetadata, nil, a1.contentType)

            if u25 then
                local success_2, err_2 = pcall(function()
                    -- Line: 385
                    -- upvalues: u18 (upval), SignalActionType (upval), u25 (val)
                    u18.logAction(
                        SignalActionType.Report,
                        u25,
                        {}
                    )
                end)

                if not success_2 then
                    warn("Failed to log action event", err_2)
                end
            end

            v1 = makeFeedActionFields(a1.moment.momentId, recommendationMetadata and recommendationMetadata.feedItemId, recommendationMetadata and recommendationMetadata.tracingId, "report")

            if v1 then
                fireAnalyticsEvent(EventNames.FeedAbuseReported, v1)
            end

            if not a2 then
                u191.markReported(a1.moment.momentId)
                u18.removeCurrentItem()
                u194.triggerToast({title = u3.reportSubmittedTitle, text = u3.reportSubmittedBody})
            end

            if v2 and v3 and type(v4) == "table" then
                return v4.reportCode
            end

            return nil
        end,
        v20
    )
    local useCallback_10 = React.useCallback
    local v21 = {}
    local v22 = disable
    local moment_2 = a1.moment
    v21[1] = v22
    v21[2] = u258
    v21[3] = openMomentsFeedReport
    v21[4] = if not FFlagMomentsServeEDPVideos then nil else u126
    v21[5] = moment_2
    v21[6] = if not FFlagMomentsServeEDPVideos then false else u50
    local u316 = useCallback_10(
        function()
            -- Line: 431
            -- upvalues: disable (ref), u147 (upval), reportMomentsEngagement (upval), getPostFeedItemId (upval)
            -- upvalues: a1 (val), FFlagMomentsServeEDPVideos (upval), u50 (val), openMomentsFeedReport (val)
            -- upvalues: reportModalCovering (upval), u258 (val), u150 (val), u145 (val), u126 (ref), u83 (val)
            disable()

            if u147 then
                reportMomentsEngagement("report_click")
            end

            local v1 = getPostFeedItemId(a1.moment)
            local feedItemId = if not FFlagMomentsServeEDPVideos then
                v1
            else
                if not u50 then v1 else a1.moment.recommendationMetadata.feedItemId

            if feedItemId and openMomentsFeedReport then
                reportModalCovering.setCovering(true)

                openMomentsFeedReport({
                    feedItemId = feedItemId,
                    momentId = a1.moment.momentId,
                    universeId = if not FFlagMomentsServeEDPVideos then
                        nil
                    else
                        a1.moment.metadata.universeId or 0,
                    onSubmit = function() -- Line: 452; upvalues: u258 (upval)
                        u258(nil, false, true)
                    end,
                    onClose = function() -- Line: 455; upvalues: reportModalCovering (upval)
                        reportModalCovering.setCovering(false)
                    end,
                    onIpReportCode = function(a1) -- Line: 459; upvalues: u258 (upval), u150 (upval), u145 (upval)
                        u258(nil, true, true)
                        u150(if not a1 then "------" else if a1 == "" then "------" else a1)
                        u145(true)
                    end,
                    isEdpVideo = if not FFlagMomentsServeEDPVideos then nil else u50,
                    onEdpVideoIpReport = if not FFlagMomentsServeEDPVideos then nil else u126,
                })

                return
            end

            if FFlagMomentsServeEDPVideos and u50 then
                return
            end

            u83(true)
        end,
        v21
    )
    v20 = React.useCallback(
        function() -- Line: 487; upvalues: u83 (val)
            u83(false)
        end,
        {}
    )
    v21 = React.useCallback(
        function() -- Line: 491; upvalues: u145 (val)
            if u145 then
                u145(false)
            end
        end,
        {}
    )
    local useCallback_13 = React.useCallback
    local v23 = {a1.moment, disable, u185.requestDeletion}
    local u343 = useCallback_13(
        function() -- Line: 497; upvalues: disable (ref), u185 (val), a1 (val)
            disable()
            u185.requestDeletion(a1.moment.momentId, a1.moment.recommendationMetadata and a1.moment.recommendationMetadata.feedItemId, if not a1.moment.recommendationMetadata then nil else a1.moment.recommendationMetadata.tracingId)
        end,
        v23
    )
    local u355 = nil

    if FFlagMomentsCreatorAnalytics then
        local useCallback_14 = React.useCallback
        v5 = {a1.moment, a1.momentStore or false, disable}
        u355 = useCallback_14(
            function()
                -- Line: 512
                -- upvalues: disable (ref), a1 (val), makeFeedActionFields (upval), fireAnalyticsEvent (upval)
                -- upvalues: EventNames (upval), GetFFlagMomentsCoachmarkPersistence (upval)
                -- upvalues: dismissPostInsightsCoachmark (upval), getPostInsightsPageStore (upval)
                disable()

                local recommendationMetadata = a1.moment.recommendationMetadata
                local v1 = makeFeedActionFields(a1.moment.momentId, if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId, if recommendationMetadata == nil then nil else recommendationMetadata.tracingId, "analytics")

                if v1 ~= nil then
                    fireAnalyticsEvent(EventNames.FeedAnalyticsButtonPressed, v1)
                end

                if GetFFlagMomentsCoachmarkPersistence() then
                    dismissPostInsightsCoachmark()
                end

                if a1.momentStore ~= nil then
                    (getPostInsightsPageStore(false)).open({moment = a1.moment, momentStore = a1.momentStore})
                end
            end,
            v5
        )
    end

    if FFlagMomentsStatsDeepLink then
        local moment_4 = a1.moment
        local momentStore = a1.momentStore
        local isPlaybackActive = FFlagMomentsCreatorAnalytics

        if isPlaybackActive then
            isPlaybackActive = false

            if a1.momentStore ~= nil then
                local creatorId = a1.moment.creatorId
                isPlaybackActive = creatorId == (if not LocalPlayer then nil else LocalPlayer.UserId)

                if isPlaybackActive then
                    isPlaybackActive = false

                    if u18.recommendationSource == RecommendationSource.Profile then
                        isPlaybackActive = u18.isPlaybackActive
                    end
                end
            end
        end

        useStatsDeepLinkPostInsights(moment_4, momentStore, isPlaybackActive)
    end

    if not FFlagMomentsPersonalizedRecommendationsEntryPoint then
        u413 = nil
    else
        local useCallback_15 = React.useCallback
        v5 = {a1.moment, disable}
        u413 = useCallback_15(
            function()
                -- Line: 558
                -- upvalues: disable (ref), a1 (val), makeFeedActionFields (upval), fireAnalyticsEvent (upval)
                -- upvalues: EventNames (upval), Parent (upval), accountSettingsCovering (upval)
                disable()

                local recommendationMetadata = a1.moment.recommendationMetadata
                local v1 = makeFeedActionFields(a1.moment.momentId, if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId, if recommendationMetadata == nil then nil else recommendationMetadata.tracingId, "personalized_recommendations")

                if v1 ~= nil then
                    fireAnalyticsEvent(EventNames.FeedPersonalizedRecommendationsButtonPressed, v1)
                end

                local AccountSettingsEntryPoints = require(Parent.AccountSettingsEntryPoints)
                AccountSettingsEntryPoints.openAccountSettings(
                    AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
                    {
                        surfaceKey = "Client_Moments_Feed",
                        onClosed = function() -- Line: 576; upvalues: accountSettingsCovering (upval)
                            accountSettingsCovering.setCovering(false)
                        end,
                    }
                )

                accountSettingsCovering.setCovering(true)
            end,
            v5
        )
    end

    local useCallback_16 = React.useCallback
    local v24 = {a1.isDisabled, a1.playbackVolume}
    local v25 = useCallback_16(
        function() -- Line: 587; upvalues: a1 (val)
            if a1.isDisabled then
                return
            end

            a1.playbackVolume.toggle()
        end,
        v24
    )
    local useCallback_17 = React.useCallback
    local v26 = {a1.isDisabled, a1.playbackVolume, a1.moment}
    v5 = useCallback_17(
        function() -- Line: 600; upvalues: a1 (val), fireAnalyticsEvent (upval), EventNames (upval)
            if a1.isDisabled then
                return
            end

            fireAnalyticsEvent(
                if not a1.playbackVolume.isMuted then EventNames.FeedMuteButtonPressed else EventNames.FeedUnmuteButtonPressed,
                {momentId = a1.moment.momentId}
            )

            a1.playbackVolume.toggle()
        end,
        v26
    )
    v24 = if not a1.isFeedMuteButtonAnalyticsEnabled then v25 else v5
    local u462 = FFlagMomentsPersonalizedRecommendationsEntryPoint

    if u462 then
        u462 = v6

        if u462 then
            u462 = u18.recommendationSource == RecommendationSource.Trending
        end
    end

    local useMemo = React.useMemo
    local v27 = {}
    local moment_5 = a1.moment
    local v28 = FFlagMomentsCreatorAnalytics and a1.momentStore or false
    v27[1] = moment_5
    v27[2] = u198
    v27[3] = u202
    v27[4] = u44
    v27[5] = u3
    v27[6] = u227_2
    v27[7] = u212
    v27[8] = u220
    v27[9] = u316
    v27[10] = u343
    v27[11] = if not FFlagMomentsServeEDPVideos then false else u50
    v27[12] = v28
    v27[13] = FFlagMomentsCreatorAnalytics and u355 or false
    v27[14] = if not FFlagMomentsCreatorAnalytics then false else analytics
    v27[15] = u462
    v27[16] = u413 or false
    local v29 = label
    local v30 = if not FFlagMomentsSearchInterface then nil else u18.recommendationSource or false
    v27[17] = v29
    v27[18] = u76 or false
    v27[19] = FFlagMomentsNotInterested and u103 or false
    v27[20] = u22
    v27[21] = v30
    local v31 = useMemo(
        function()
            -- Line: 631
            -- upvalues: u198 (val), u76 (ref), u3 (val), u212 (val), u44 (val), u202 (val), u220 (val), a1 (val)
            -- upvalues: FFlagMomentsNotInterested (upval), u22 (val), LocalPlayer (upval), u103 (val)
            -- upvalues: Foundation (upval), FFlagMomentsServeEDPVideos (upval), u50 (val), u316 (val)
            -- upvalues: FFlagMomentsOptimisticProfilePending (upval), u343 (val), FFlagMomentsCreatorAnalytics (upval)
            -- upvalues: u18 (val), RecommendationSource (upval), analytics (ref), u355 (ref), checkDebugAccess (upval)
            -- upvalues: u227_2 (val), u413 (val), u462 (val), label (ref)
            local creatorId_2
            local v1 = {}
            local v2 = {
                id = "details",
                icon = if not u198 then "icons/actions/viewOff" else "icons/actions/viewOn",
                ref = u76,
            }
            local showDetails = if not u198 then u3.hideDetails else u3.showDetails
            v2.text = showDetails
            v2.onActivated = u212
            v1[1] = v2

            if not u44 then
                local v3 = {
                    id = "minimize",
                    icon = if not u202 then "icons/actions/previewShrink" else "icons/actions/previewExpand",
                }
                local expand = if not u202 then u3.minimize else u3.expand
                v3.text = expand
                v3.onActivated = u220

                table.insert(v1, v3)
            end

            v2 = false

            if a1.moment.recommendationMetadata ~= nil then
                v2 = false

                if a1.moment.recommendationMetadata.feedItemId ~= nil then
                    v2 = a1.moment.recommendationMetadata.feedItemId ~= ""
                end
            end

            if FFlagMomentsNotInterested and u22 and v2 then
                local creatorId = a1.moment.creatorId

                if not (creatorId == (if not LocalPlayer then nil else LocalPlayer.UserId))
                    and u103 ~= nil then
                    table.insert(
                        v1,
                        {
                            id = "notInterested",
                            icon = Foundation.Enums.IconName.ThumbDown,
                            text = u3.notInterested,
                            onActivated = u103,
                        }
                    )
                end
            end

            if not FFlagMomentsServeEDPVideos then
                creatorId_2 = a1.moment.creatorId

                if creatorId_2 == (if not LocalPlayer then nil else LocalPlayer.UserId) then
                    if v2 then
                        if not FFlagMomentsOptimisticProfilePending or a1.moment.status ~= "Pending" then
                            table.insert(
                                v1,
                                {
                                    id = "delete",
                                    icon = "icons/actions/delete",
                                    text = u3.delete,
                                    onActivated = u343,
                                }
                            )
                        end
                    end
                elseif v2 then
                    table.insert(
                        v1,
                        {
                            id = "reportAbuse",
                            icon = Foundation.Enums.IconName.Flag,
                            text = u3.report,
                            onActivated = u316,
                        }
                    )
                elseif v2 then
                    if not FFlagMomentsOptimisticProfilePending or a1.moment.status ~= "Pending" then
                        table.insert(
                            v1,
                            {
                                id = "delete",
                                icon = "icons/actions/delete",
                                text = u3.delete,
                                onActivated = u343,
                            }
                        )
                    end
                end
            elseif u50 then
                table.insert(
                    v1,
                    {
                        id = "reportAbuse",
                        icon = Foundation.Enums.IconName.Flag,
                        text = u3.report,
                        onActivated = u316,
                    }
                )
            else
                creatorId_2 = a1.moment.creatorId

                if creatorId_2 == (if not LocalPlayer then nil else LocalPlayer.UserId) then
                    if v2 then
                        if not FFlagMomentsOptimisticProfilePending or a1.moment.status ~= "Pending" then
                            table.insert(
                                v1,
                                {
                                    id = "delete",
                                    icon = "icons/actions/delete",
                                    text = u3.delete,
                                    onActivated = u343,
                                }
                            )
                        end
                    end
                elseif v2 then
                    table.insert(
                        v1,
                        {
                            id = "reportAbuse",
                            icon = Foundation.Enums.IconName.Flag,
                            text = u3.report,
                            onActivated = u316,
                        }
                    )
                elseif v2 then
                    if not FFlagMomentsOptimisticProfilePending or a1.moment.status ~= "Pending" then
                        table.insert(
                            v1,
                            {
                                id = "delete",
                                icon = "icons/actions/delete",
                                text = u3.delete,
                                onActivated = u343,
                            }
                        )
                    end
                end
            end

            if FFlagMomentsCreatorAnalytics and a1.momentStore ~= nil then
                local creatorId_3 = a1.moment.creatorId

                if creatorId_3 == (if not LocalPlayer then nil else LocalPlayer.UserId)
                    and u18.recommendationSource == RecommendationSource.Profile then
                    table.insert(
                        v1,
                        {
                            id = "postInsights",
                            icon = Foundation.Enums.IconName.ChartThreeVerticalBars,
                            text = analytics,
                            onActivated = u355,
                        }
                    )
                end
            end

            if checkDebugAccess() then
                table.insert(
                    v1,
                    {
                        id = "debug",
                        icon = "icons/logo/block",
                        text = "Toggle Debug Mode",
                        onActivated = u227_2,
                    }
                )
            end

            if u462 and u413 ~= nil then
                return {
                    {items = v1},
                    {
                        items = {
                            {
                                id = "personalizedRecommendations",
                                icon = Foundation.Enums.IconName.Gear,
                                text = label,
                                onActivated = u413,
                            },
                        },
                    },
                }
            end

            return v1
        end,
        v27
    )
    local v32 = React.createElement(
        Menu,
        {
            align = Foundation.Enums.PopoverAlign.End,
            isOpen = u55.enabled,
            items = v31,
            onPressedOutside = u55.disable,
            ref = v7,
            side = Foundation.Enums.PopoverSide.Left,
            size = if not u141 then nil else Foundation.Enums.InputSize.Small,
        },
        {
            ContextualMenuButton = React.createElement(
                IconButton,
                {
                    testId = "FeedContextualMenuButton",
                    icon = ThreeDotsVertical,
                    isDisabled = a1.isDisabled,
                    onActivated = v4,
                    ref = v8,
                    size = Foundation.Enums.InputSize.Large,
                }
            ),
        }
    )

    if FFlagMomentsCreatorAnalytics and GetFFlagMomentsCoachmarkPersistence() and a1.momentStore ~= nil then
        local creatorId_2 = a1.moment.creatorId

        if creatorId_2 == (if not LocalPlayer then nil else LocalPlayer.UserId) then
            v32 = React.createElement(
                PostInsightsCoachmark,
                {
                    moment = a1.moment,
                    momentStore = a1.momentStore,
                    isDisabled = a1.isDisabled,
                    isMenuOpen = u55.enabled,
                },
                v32
            )
        end
    end

    v27 = React.createElement(
        ReportMomentDialog,
        {isOpen = v1, onClose = v20, onSubmitReport = u258}
    )
    v29 = if not v3 then
        nil
    else
        React.createElement(
            IpReportConfirmationDialog,
            {reportCode = v15, onClose = v21}
        )
    local v33 = if not FFlagMomentsServeEDPVideos or not v12 then
        nil
    else
        React.createElement(
            require(Moments.Components.Feed.EdpVideoIpReportDialog),
            {onCancel = nil, onContinue = v13}
        )
    local v34 = if not FFlagMomentsNotInterested
        or not u22 or v2 == nil or not v2.enabled then
        nil
    else
        React.createElement(
            require(script.Parent.NotInterestedSheet),
            {
                moment = a1.moment,
                contentType = a1.contentType,
                onClose = v2.disable,
            }
        )

    if not a1.isFeedMuteEnabled then
        return (React.createElement(
            View,
            {tag = "col align-x-center auto-xy", LayoutOrder = a1.layoutOrder},
            {
                ContextMenuPopover = v32,
                ReportDialog = v27,
                IpConfirmationDialog = v29,
                EdpVideoIpReportDialog = v33,
                NotInterestedSheet = v34,
            }
        ))
    end

    return (React.createElement(
        View,
        {tag = "col align-x-right auto-xy", LayoutOrder = a1.layoutOrder},
        {
            MuteAndMenuRow = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row align-x-right align-y-center gap-xsmall auto-xy"},
                {
                    FeedMuteButton = React.createElement(
                        IconButton,
                        {
                            testId = "FeedMuteButton",
                            icon = if not a1.playbackVolume.isMuted then Speaker else SpeakerSlash,
                            isDisabled = a1.isDisabled,
                            onActivated = v24,
                            size = Foundation.Enums.InputSize.Medium,
                        }
                    ),
                    ContextMenuPopover = v32,
                }
            ),
            ReportDialog = v27,
            IpConfirmationDialog = v29,
            EdpVideoIpReportDialog = v33,
            NotInterestedSheet = v34,
        }
    ))
end