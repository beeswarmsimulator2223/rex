-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.ActionRail.ActionRail
-- Decompile time: 14.01 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local SignalsReact = require(Parent.SignalsReact)
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local SharedFlags = require(Parent.SharedFlags)
local View = Foundation.View
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState
local MomentContext = require(script.Parent.Parent.Parent.MomentContext)
local RailItem = require(script.Parent.RailItem)
local ReactionButton = require(script.Parent.ReactionButton)
local ContextualMenu = require(Moments.Components.Feed.ContextualMenu)
local useMomentsSession = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local useCommentCapabilities = require(Moments.Components.Comments.useCommentCapabilities)
local FFlagMomentsActionRailNarrowWidth = require(Moments.Flags.FFlagMomentsActionRailNarrowWidth)
local FFlagMomentsActionRailSpacing = require(Moments.Flags.FFlagMomentsActionRailSpacing)
local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCommentsListCountRefresh = SharedFlags.FFlagMomentsCommentsListCountRefresh
local FFlagMomentsCommentsIxpEnabled = SharedFlags.FFlagMomentsCommentsIxpEnabled
local FFlagMomentsServeEDPVideos = SharedFlags.FFlagMomentsServeEDPVideos
local useConfiguration = require(Moments.Hooks.useConfiguration)
local FeedMuteToggleContainer = require(Moments.Components.FeedMuteToggle.FeedMuteToggleContainer)
local getFeedMuteVariant = require(Moments.Components.FeedMuteToggle.getFeedMuteVariant)
local useShareMoment = require(Moments.Share.useShareMoment)
local useCommentActionImpression = require(script.Parent.useCommentActionImpression)
local ArrowThickToRight = BuilderIcons.Icon.ArrowThickToRight
local SpeechBubbleAlignLeft = BuilderIcons.Icon.SpeechBubbleAlignLeft

return React.memo(function(a1)
    -- Line: 68
    -- upvalues: ReactUtils (val), MomentContext (val), useSignalState (val), GetMomentsCapabilities (val)
    -- upvalues: useShareMoment (val), useSignalBinding (val), FFlagMomentsComments (val)
    -- upvalues: FFlagMomentsCommentsListCountRefresh (val), FFlagMomentsOptimisticProfilePending (val)
    -- upvalues: getFeedMuteVariant (val), useConfiguration (val), useMomentsSession (val)
    -- upvalues: GetMomentsPreferencesStore (val), useCommentCapabilities (val), FFlagMomentsServeEDPVideos (val)
    -- upvalues: FFlagMomentsCommentsIxpEnabled (val), useCommentActionImpression (val), React (val)
    -- upvalues: ReactionButton (val), RailItem (val), SpeechBubbleAlignLeft (val), ArrowThickToRight (val)
    -- upvalues: ContextualMenu (val), FFlagMomentsCreatorAnalytics (val), View (val), FeedMuteToggleContainer (val)
    -- upvalues: FFlagMomentsActionRailSpacing (val), FFlagMomentsActionRailNarrowWidth (val)
    -- types: a1: table
    local v1
    local v2 = ReactUtils.createNextOrder()
    local v3 = MomentContext.useMoment()
    local store = v3.store
    local v4 = store.getData(false)
    local v5 = v4.kind == "ad"
    local v6 = useSignalState(GetMomentsCapabilities(false).getIsEngagementMetricsEnabled)
    local v7 = useSignalState(GetMomentsCapabilities(false).getCanReactToMoments)
    local v8 = useShareMoment(a1.moment)
    local animationRatio = v3.animationRatio
    local v9 = useSignalBinding(store.getShareCount)
    local v10 = nil

    if FFlagMomentsComments then
        v10 = useSignalBinding(store.getCommentCount)
    end

    local v11 = nil
    local getCommentCountIsCapped = store.getCommentCountIsCapped

    if FFlagMomentsComments and FFlagMomentsCommentsListCountRefresh and getCommentCountIsCapped ~= nil then
        v11 = useSignalState(getCommentCountIsCapped)
    end

    local v12 = useSignalState(store.getIsModerated)
    local v13 = FFlagMomentsOptimisticProfilePending and v4.isPending == true
    local u64 = v12 or v13
    local feedItemId = if a1.moment == nil then
        nil
    else
        if a1.moment.recommendationMetadata == nil then
            nil
        else
            a1.moment.recommendationMetadata.feedItemId
    local v14 = u64

    if not v14 then
        v14 = true

        if feedItemId ~= nil then
            v14 = feedItemId == ""
        end
    end

    local v15 = getFeedMuteVariant()
    local v16 = useConfiguration("feed_mute_enabled", false) and v15 == nil
    local v17 = useConfiguration("feed_mute_button_analytics_enabled", false)
    local v18 = useMomentsSession()
    local u98 = GetMomentsPreferencesStore(false)
    local v19 = useSignalState(v18.getHideDetails)
    local comments = if a1.moment == nil then nil else a1.moment.comments
    local canRead = useCommentCapabilities().canRead
    local v20 = FFlagMomentsServeEDPVideos

    if v20 then
        v20 = false

        if a1.moment ~= nil then
            v20 = a1.moment.entityType == "edpVideo"
        end
    end

    local viewerCanRead = canRead

    if viewerCanRead then
        viewerCanRead = not v19

        if viewerCanRead then
            viewerCanRead = not v5

            if viewerCanRead then
                viewerCanRead = not v20

                if viewerCanRead then
                    viewerCanRead = true

                    if comments ~= nil then
                        viewerCanRead = comments.viewerCanRead
                    end
                end
            end
        end
    end

    if FFlagMomentsComments or FFlagMomentsCommentsIxpEnabled then
        useCommentActionImpression(viewerCanRead and a1.moment ~= nil)
    end

    local u166 = useSignalState(u98.getFeedGlobalMute)
    local useMemo = React.useMemo
    local v21 = {u166, u98.toggleFeedGlobalMute}
    local v22 = useMemo(
        function() -- Line: 131; upvalues: u166 (val), u98 (val)
            return {isMuted = u166, toggle = u98.toggleFeedGlobalMute}
        end,
        v21
    )
    local v23 = {}

    if v7 and not v19 and not v5 then
        v23.React = React.createElement(
            ReactionButton,
            {animationRatio = animationRatio, isDisabled = u64, LayoutOrder = v2()}
        )
    end

    if FFlagMomentsComments and viewerCanRead then
        local createElement_2 = React.createElement
        local v24 = {testId = "moments-comment-button", LayoutOrder = v2(), slot = SpeechBubbleAlignLeft}
        v24.count = if not v6 then nil else v10

        if not FFlagMomentsCommentsListCountRefresh or v11 == nil then
            v1 = false

            if comments ~= nil then
                v1 = comments.countIsCapped == true
            end
        else
            v1 = v11
        end

        v24.countIsCapped = v1
        v24.animationRatio = animationRatio
        v24.isDisabled = u64

        function v24.onActivated() -- Line: 160; upvalues: u64 (val), feedItemId (val), a1 (val)
            if not u64 and feedItemId ~= nil and feedItemId ~= "" and a1.onOpenComments ~= nil then
                a1.onOpenComments()
            end
        end

        v23.Comment = createElement_2(RailItem, v24)
    end

    if not v19 then
        v23.Share = React.createElement(
            RailItem,
            {
                LayoutOrder = v2(),
                slot = ArrowThickToRight,
                count = if not v6 then nil else v9,
                animationRatio = animationRatio,
                isDisabled = v14,
                onActivated = v8.onShareActivated,
            }
        )
        v23.Music = React.createElement(
            require(script.Parent.MusicButton),
            {
                LayoutOrder = v2(),
                moment = a1.moment,
                animationRatio = animationRatio,
                isDisabled = v12,
            }
        )
    end

    if a1.moment ~= nil then
        v23.ContextualMenu = React.createElement(
            ContextualMenu,
            {
                isFeedMuteEnabled = v16,
                isFeedMuteButtonAnalyticsEnabled = v17,
                isDisabled = v12,
                layoutOrder = v2(),
                moment = a1.moment,
                contentType = v4.contentType,
                momentStore = if not FFlagMomentsCreatorAnalytics then nil else store,
                playbackVolume = v22,
            }
        )
    end

    if v15 == "UnderMore" then
        v23.ContextualMenu = React.createElement(
            View,
            {tag = "col align-x-center gap-xsmall auto-xy", LayoutOrder = v2()},
            {
                ContextualMenu = v23.ContextualMenu,
                FeedMuteToggle = React.createElement(
                    FeedMuteToggleContainer,
                    {placement = "UnderMore", LayoutOrder = v2()}
                ),
            }
        )
    end

    v21 = if not FFlagMomentsActionRailSpacing then
        "col size-1200-0 auto-y"
    else
        "col align-x-center gap-large size-1200-0 auto-y"

    if FFlagMomentsActionRailNarrowWidth then
        v21 = if not FFlagMomentsActionRailSpacing then
            "col align-x-center size-1000-0 auto-y"
        else
            "col align-x-center gap-large size-1000-0 auto-y"
    end

    local createElement_8 = React.createElement
    v1 = {}
    v1.LayoutOrder = a1.LayoutOrder
    v1.tag = v21
    v1.testId = if FFlagMomentsActionRailSpacing then
        "moments-action-rail"
    else
        if not FFlagMomentsActionRailNarrowWidth then nil else "moments-action-rail"

    return createElement_8(View, v1, v23)
end)