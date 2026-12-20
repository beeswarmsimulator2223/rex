-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusCard.usePostStatusCardViewModel
-- Decompile time: 31.29 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local ButtonVariant = Foundation.Enums.ButtonVariant
local EventNames = MomentsCommon.Analytics.EventNames
local feedPlaybackSuspension = MomentsCommon.Media.feedPlaybackSuspension
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local reportModalCovering = MomentsCommon.Media.reportModalCovering
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState
local useStatusBarHeight = MomentsCommon.Hooks.useStatusBarHeight
local useTokens = Foundation.Hooks.useTokens
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagMomentsPostFeedbackListener = SharedFlags.FFlagMomentsPostFeedbackListener

require(script.Parent.PostStatusCardView)

local GetPostStatusCardStore = require(Moments.Stores.GetPostStatusCardStore)
local makePostFeedbackEventFields = require(Moments.Analytics.makePostFeedbackEventFields)

require(Moments.Stores.GetPostStatusCardStore.createPostStatusCardStore)

local createRecommendationTelemetry = require(Moments.Components.Feed.createRecommendationTelemetry)
require(Moments.Components.Feed.FeedTypes)

local makeRecommendationAttribution = require(Moments.Analytics.makeRecommendationAttribution)
local SignalActionType = require(Moments.Enums.SignalActionType)
local useMomentsSession = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local shareMoment = require(Moments.Share.shareMoment)
local useMomentsTabIsVisible = require(Moments.Hooks.useMomentsTabIsVisible)
local usePostStatusCardMotion = require(script.Parent.usePostStatusCardMotion)
local usePostFeedbackStrings = require(Moments.Components.PostFeedback.usePostFeedbackStrings)
local FFlagMomentsFollowingFeed = require(Moments.Flags.FFlagMomentsFollowingFeed)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local getCommentsSheetStore = if not FFlagMomentsComments then
    nil
else
    require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local getPostInsightsPageStore = if not FFlagMomentsCreatorAnalytics then
    nil
else
    require(Moments.Components.PostInsights.getPostInsightsPageStore)

game:DefineFastInt("MomentsPostStatusLiveDismissSeconds", 5)
game:DefineFastInt("MomentsPostStatusFailedDismissSeconds", 5)

local u140 = {
    shareLinkTitle = "Feature.Moments.Label.ShareLinkTitle",
    linkCopied = "Feature.Moments.Label.LinkCopied",
    linkCopyFailed = "Feature.Moments.Label.LinkCopyFailed",
}

local function isShownCardType(a1) -- Line: 63; upvalues: FFlagMomentsPostFeedbackListener (val)
    local v1 = true

    if a1.cardType ~= "Live" then
        v1 = true

        if a1.cardType ~= "UploadFailed" then
            v1 = FFlagMomentsPostFeedbackListener and a1.cardType == "Moderated"
        end
    end

    return v1
end

local function getOldestShownCard(a1)
    -- Line: 70
    -- upvalues: FFlagMomentsPostFeedbackListener (val)
    -- types: a1: table
    local v1, v2
    local v3 = a1

    for i = #a1, 1, -1 do
        v2 = v3[i]
        v1 = true

        if v2.cardType ~= "Live" then
            v1 = true

            if v2.cardType ~= "UploadFailed" then
                v1 = FFlagMomentsPostFeedbackListener and v2.cardType == "Moderated"
            end
        end

        if v1 then
            return v3[i]
        end
    end

    return nil
end

local function getShareFeedItemId(a1) -- Line: 79
    local publishedMoment = a1.publishedMoment

    if publishedMoment == nil then
        return nil
    end

    local feedItemId = publishedMoment.recommendationMetadata.feedItemId

    if feedItemId ~= nil and feedItemId ~= "" then
        return feedItemId
    end

    return nil
end

local function makeMedia(a1) -- Line: 88; upvalues: FFlagMomentsPostFeedbackListener (val)
    if FFlagMomentsPostFeedbackListener and a1.cardType == "Moderated" then
        return {kind = "moderated"}
    end

    if a1.cardType ~= "Live" then
        return {kind = "unavailable"}
    end

    local localContent = a1.localContent

    if localContent == nil then
        return {kind = "momentsIcon"}
    end

    local captureType = a1.captureType or Enum.CaptureType.Screenshot

    return {
        kind = "thumbnail",
        mediaItem = {
            momentId = a1.id,
            content = localContent,
            posterContent = if captureType ~= Enum.CaptureType.Video then localContent else nil,
            captureType = captureType,
        },
    }
end

return function()
    -- Line: 113
    -- upvalues: GetPostStatusCardStore (val), useSignalState (val), useMomentsTabIsVisible (val)
    -- upvalues: reportModalCovering (val), feedPlaybackSuspension (val), FFlagMomentsComments (val)
    -- upvalues: getCommentsSheetStore (val), FFlagMomentsCreatorAnalytics (val), getPostInsightsPageStore (val)
    -- upvalues: usePostFeedbackStrings (val), useLocalization (val), u140 (val), useTokens (val)
    -- upvalues: useStatusBarHeight (val), useDeviceInsets (val), useMomentsSession (val), React (val)
    -- upvalues: FFlagEnableArgus (val), createRecommendationTelemetry (val), FFlagMomentsPostFeedbackListener (val)
    -- upvalues: usePostStatusCardMotion (val), makePostFeedbackEventFields (val), fireAnalyticsEvent (val)
    -- upvalues: EventNames (val), makeMedia (val), ButtonVariant (val), makeRecommendationAttribution (val)
    -- upvalues: shareMoment (val), SignalActionType (val), FFlagMomentsFollowingFeed (val)
    local cardType, close, feedItemId, hide, id, liveBody, liveTitle, publishedMoment, publishedMoment_2, u140_2,
        u162, u97, v1, v2, v3, v4, v5, v6, v7, v8
    local u187 = GetPostStatusCardStore(false)
    local v9 = useSignalState(u187.getCards)
    local v10 = useMomentsTabIsVisible()
    local v11 = useSignalState(reportModalCovering.getCovering)
    local v12 = useSignalState(feedPlaybackSuspension.getSuspended)
    local v13 = false

    if FFlagMomentsComments and getCommentsSheetStore ~= nil then
        v13 = useSignalState(getCommentsSheetStore(false).getIsExpanded)
    end

    local v14 = false

    if FFlagMomentsCreatorAnalytics and getPostInsightsPageStore ~= nil then
        v14 = useSignalState(getPostInsightsPageStore(false).getIsOpen)
    end

    local v15 = usePostFeedbackStrings()
    local u202 = useLocalization(u140)
    local v16 = useTokens()
    local v17 = useStatusBarHeight()
    local v18 = useDeviceInsets()
    local u48 = useMomentsSession()
    local v19 = {u48}
    local u193 = React.useMemo(
        function() -- Line: 140; upvalues: FFlagEnableArgus (upval), createRecommendationTelemetry (upval), u48 (val)
            if not FFlagEnableArgus then
                return nil
            end

            return createRecommendationTelemetry({getMomentsSessionId = u48.getMomentsSessionId})
        end,
        v19
    )
    local u183 = React.useRef(nil)

    if v10 then
        if not v11 then
            if not v12 then
                if not v13 then
                    if not v14 then
                        local v20, v21

                        for i = #v9, 1, -1 do
                            v21 = v9[i]
                            v20 = true

                            if v21.cardType ~= "Live" then
                                v20 = true

                                if v21.cardType ~= "UploadFailed" then
                                    v20 = FFlagMomentsPostFeedbackListener and v21.cardType == "Moderated"
                                end
                            end

                            if v20 then
                                u97 = v9[i]
                                id = if u97 == nil then nil else u97.id
                                cardType = if u97 == nil then nil else u97.cardType
                                v1 = usePostStatusCardMotion(id)
                                hide = v1.hide
                                v3 = {u187, id, cardType, hide}

                                React.useEffect(
                                    function()
                                        -- Line: 163
                                        -- upvalues: id (val), cardType (val), u183 (val), hide (val), u187 (val)
                                        if id == nil then
                                            return nil
                                        end

                                        local u17 = task.delay(
                                            if cardType ~= "Live" then game:GetFastInt("MomentsPostStatusFailedDismissSeconds") else game:GetFastInt("MomentsPostStatusLiveDismissSeconds"),
                                            function()
                                                -- Line: 170
                                                -- upvalues: u183 (upval), id (upval), hide (upval), u187 (upval)
                                                u183.current = id
                                                hide(function() -- Line: 173; upvalues: u187 (upval), id (upval)
                                                    u187.dismiss(id)
                                                end)
                                            end
                                        )

                                        return function() -- Line: 177; upvalues: u17 (val)
                                            task.cancel(u17)
                                        end
                                    end,
                                    v3
                                )

                                u140_2 = React.useRef(u97)
                                u140_2.current = u97
                                v4 = {u187, id}

                                React.useEffect(
                                    function()
                                        -- Line: 186
                                        -- upvalues: u140_2 (val), u187 (val), makePostFeedbackEventFields (upval)
                                        -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
                                        local current = u140_2.current

                                        if current ~= nil and u187.markShown(current.id) then
                                            local v1 = makePostFeedbackEventFields(current)
                                            v1.cardType = current.cardType

                                            fireAnalyticsEvent(EventNames.MomentPostStatusCardShown, v1)
                                        end
                                    end,
                                    v4
                                )

                                v4 = {u97}
                                v2 = React.useMemo(
                                    function() -- Line: 196; upvalues: u97 (val), makeMedia (upval)
                                        if u97 ~= nil then
                                            return (makeMedia(u97))
                                        end

                                        return nil
                                    end,
                                    v4
                                )

                                if u97 == nil then
                                    return nil
                                end

                                function close() -- Line: 207; upvalues: u183 (val), u97 (val), hide (val), u187 (val)
                                    if u183.current == u97.id then
                                        return false
                                    end

                                    u183.current = u97.id
                                    hide(function() -- Line: 212; upvalues: u187 (upval), u97 (upval)
                                        u187.dismiss(u97.id)
                                    end)

                                    return true
                                end

                                v4 = {}
                                publishedMoment_2 = u97.publishedMoment

                                if publishedMoment_2 ~= nil then
                                    feedItemId = publishedMoment_2.recommendationMetadata.feedItemId
                                    u162 = if feedItemId == nil then
                                        nil
                                    else
                                        if feedItemId == "" then nil else feedItemId
                                else
                                    u162 = nil
                                end

                                publishedMoment = u97.publishedMoment

                                if u97.cardType == "Live" and publishedMoment ~= nil and u162 ~= nil then
                                    table.insert(
                                        v4,
                                        {
                                            text = v15.share,
                                            variant = ButtonVariant.SoftEmphasis,
                                            onActivated = function()
                                                -- Line: 225
                                                -- upvalues: u183 (val), u97 (val), hide (val), u187 (val)
                                                -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
                                                -- upvalues: makePostFeedbackEventFields (upval)
                                                -- upvalues: makeRecommendationAttribution (upval)
                                                -- upvalues: publishedMoment (val), shareMoment (upval), u162 (val)
                                                -- upvalues: u193 (val), SignalActionType (upval), u202 (val)
                                                local v1

                                                if u183.current ~= u97.id then
                                                    u183.current = u97.id
                                                    hide(function() -- Line: 212; upvalues: u187 (upval), u97 (upval)
                                                        u187.dismiss(u97.id)
                                                    end)

                                                    v1 = true
                                                else
                                                    v1 = false
                                                end

                                                if not v1 then
                                                    return
                                                end

                                                fireAnalyticsEvent(EventNames.MomentPostStatusCardShareTapped, makePostFeedbackEventFields(u97))

                                                local u24 = makeRecommendationAttribution(publishedMoment.recommendationMetadata, publishedMoment)
                                                local v2 = shareMoment
                                                local v3 = {momentId = publishedMoment.momentId, feedItemId = u162, feedSessionId = publishedMoment.recommendationMetadata.tracingId, description = publishedMoment.metadata.description}
                                                v3.logAction = if u193 == nil then
                                                    nil
                                                else
                                                    if u24 == nil then
                                                        nil
                                                    else
                                                        function(a1)
                                                            -- Line: 238
                                                            -- upvalues: u193 (upval), SignalActionType (upval)
                                                            -- upvalues: u24 (val)
                                                            return u193.logAction(SignalActionType.Share, u24, a1)
                                                        end
                                                v3.strings = {linkPreviewTitle = u202.shareLinkTitle, linkCopied = u202.linkCopied, linkCopyFailed = u202.linkCopyFailed}

                                                v2(v3)
                                            end,
                                        }
                                    )
                                end

                                table.insert(
                                    v4,
                                    {
                                        text = v15.dismiss,
                                        variant = ButtonVariant.Standard,
                                        onActivated = function()
                                            -- Line: 254
                                            -- upvalues: u183 (val), u97 (val), hide (val), u187 (val)
                                            -- upvalues: makePostFeedbackEventFields (upval), fireAnalyticsEvent (upval)
                                            -- upvalues: EventNames (upval)
                                            local v1

                                            if u183.current ~= u97.id then
                                                u183.current = u97.id
                                                hide(function() -- Line: 212; upvalues: u187 (upval), u97 (upval)
                                                    u187.dismiss(u97.id)
                                                end)

                                                v1 = true
                                            else
                                                v1 = false
                                            end

                                            if v1 then
                                                v1 = makePostFeedbackEventFields(u97)
                                                v1.cardType = u97.cardType
                                                v1.dismissMethod = "button"

                                                fireAnalyticsEvent(EventNames.MomentPostStatusCardDismissed, v1)
                                            end
                                        end,
                                    }
                                )

                                v5 = u97.cardType == "Live"
                                v6 = FFlagMomentsPostFeedbackListener and u97.cardType == "Moderated"
                                v7 = {}
                                liveTitle = if not v5 then
                                    if not v6 then v15.failedTitle else v15.moderatedTitle
                                else
                                    v15.liveTitle
                                v7.title = liveTitle
                                liveBody = if not v5 then
                                    if not v6 then v15.failedBody else v15.moderatedBody
                                else
                                    v15.liveBody
                                v7.body = liveBody
                                v7.media = v2
                                v7.actions = v4
                                v7.shown = v1.shown
                                v8 = v17 + v16.Size.Size_1400
                                v7.topInset = v8
                                    + (if not FFlagMomentsFollowingFeed then 0 else v16.Size.Size_800)
                                    + v16.Padding.Small
                                v7.leftInset = v18.left
                                v7.rightInset = v18.right

                                return v7
                            end
                        end
                    end
                end
            end
        end
    end

    u97 = nil
    id = if u97 == nil then nil else u97.id
    cardType = if u97 == nil then nil else u97.cardType
    v1 = usePostStatusCardMotion(id)
    hide = v1.hide
    v3 = {u187, id, cardType, hide}

    React.useEffect(
        function() -- Line: 163; upvalues: id (val), cardType (val), u183 (val), hide (val), u187 (val)
            if id == nil then
                return nil
            end

            local u17 = task.delay(
                if cardType ~= "Live" then game:GetFastInt("MomentsPostStatusFailedDismissSeconds") else game:GetFastInt("MomentsPostStatusLiveDismissSeconds"),
                function() -- Line: 170; upvalues: u183 (upval), id (upval), hide (upval), u187 (upval)
                    u183.current = id
                    hide(function() -- Line: 173; upvalues: u187 (upval), id (upval)
                        u187.dismiss(id)
                    end)
                end
            )

            return function() -- Line: 177; upvalues: u17 (val)
                task.cancel(u17)
            end
        end,
        v3
    )

    u140_2 = React.useRef(u97)
    u140_2.current = u97
    v4 = {u187, id}

    React.useEffect(
        function()
            -- Line: 186
            -- upvalues: u140_2 (val), u187 (val), makePostFeedbackEventFields (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval)
            local current = u140_2.current

            if current ~= nil and u187.markShown(current.id) then
                local v1 = makePostFeedbackEventFields(current)
                v1.cardType = current.cardType

                fireAnalyticsEvent(EventNames.MomentPostStatusCardShown, v1)
            end
        end,
        v4
    )

    v4 = {u97}
    v2 = React.useMemo(
        function() -- Line: 196; upvalues: u97 (val), makeMedia (upval)
            if u97 ~= nil then
                return (makeMedia(u97))
            end

            return nil
        end,
        v4
    )

    if u97 == nil then
        return nil
    end

    function close() -- Line: 207; upvalues: u183 (val), u97 (val), hide (val), u187 (val)
        if u183.current == u97.id then
            return false
        end

        u183.current = u97.id
        hide(function() -- Line: 212; upvalues: u187 (upval), u97 (upval)
            u187.dismiss(u97.id)
        end)

        return true
    end

    v4 = {}
    publishedMoment_2 = u97.publishedMoment

    if publishedMoment_2 ~= nil then
        feedItemId = publishedMoment_2.recommendationMetadata.feedItemId
        u162 = if feedItemId == nil then nil else if feedItemId == "" then nil else feedItemId
    else
        u162 = nil
    end

    publishedMoment = u97.publishedMoment

    if u97.cardType == "Live" and publishedMoment ~= nil and u162 ~= nil then
        table.insert(
            v4,
            {
                text = v15.share,
                variant = ButtonVariant.SoftEmphasis,
                onActivated = function()
                    -- Line: 225
                    -- upvalues: u183 (val), u97 (val), hide (val), u187 (val), fireAnalyticsEvent (upval)
                    -- upvalues: EventNames (upval), makePostFeedbackEventFields (upval)
                    -- upvalues: makeRecommendationAttribution (upval), publishedMoment (val), shareMoment (upval)
                    -- upvalues: u162 (val), u193 (val), SignalActionType (upval), u202 (val)
                    local v1

                    if u183.current ~= u97.id then
                        u183.current = u97.id
                        hide(function() -- Line: 212; upvalues: u187 (upval), u97 (upval)
                            u187.dismiss(u97.id)
                        end)

                        v1 = true
                    else
                        v1 = false
                    end

                    if not v1 then
                        return
                    end

                    fireAnalyticsEvent(EventNames.MomentPostStatusCardShareTapped, makePostFeedbackEventFields(u97))

                    local u24 = makeRecommendationAttribution(publishedMoment.recommendationMetadata, publishedMoment)
                    local v2 = shareMoment
                    local v3 = {
                        momentId = publishedMoment.momentId,
                        feedItemId = u162,
                        feedSessionId = publishedMoment.recommendationMetadata.tracingId,
                        description = publishedMoment.metadata.description,
                    }
                    v3.logAction = if u193 == nil then
                        nil
                    else
                        if u24 == nil then
                            nil
                        else
                            function(a1) -- Line: 238; upvalues: u193 (upval), SignalActionType (upval), u24 (val)
                                return u193.logAction(SignalActionType.Share, u24, a1)
                            end
                    v3.strings = {
                        linkPreviewTitle = u202.shareLinkTitle,
                        linkCopied = u202.linkCopied,
                        linkCopyFailed = u202.linkCopyFailed,
                    }

                    v2(v3)
                end,
            }
        )
    end

    table.insert(
        v4,
        {
            text = v15.dismiss,
            variant = ButtonVariant.Standard,
            onActivated = function()
                -- Line: 254
                -- upvalues: u183 (val), u97 (val), hide (val), u187 (val), makePostFeedbackEventFields (upval)
                -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
                local v1

                if u183.current ~= u97.id then
                    u183.current = u97.id
                    hide(function() -- Line: 212; upvalues: u187 (upval), u97 (upval)
                        u187.dismiss(u97.id)
                    end)

                    v1 = true
                else
                    v1 = false
                end

                if v1 then
                    v1 = makePostFeedbackEventFields(u97)
                    v1.cardType = u97.cardType
                    v1.dismissMethod = "button"

                    fireAnalyticsEvent(EventNames.MomentPostStatusCardDismissed, v1)
                end
            end,
        }
    )

    v5 = u97.cardType == "Live"
    v6 = FFlagMomentsPostFeedbackListener and u97.cardType == "Moderated"
    v7 = {}
    liveTitle = if not v5 then
        if not v6 then v15.failedTitle else v15.moderatedTitle
    else
        v15.liveTitle
    v7.title = liveTitle
    liveBody = if not v5 then
        if not v6 then v15.failedBody else v15.moderatedBody
    else
        v15.liveBody
    v7.body = liveBody
    v7.media = v2
    v7.actions = v4
    v7.shown = v1.shown
    v8 = v17 + v16.Size.Size_1400
    v7.topInset = v8 + (if not FFlagMomentsFollowingFeed then 0 else v16.Size.Size_800)
        + v16.Padding.Small
    v7.leftInset = v18.left
    v7.rightInset = v18.right

    return v7
end