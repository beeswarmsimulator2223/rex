-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.useCommentRowViewModel
-- Decompile time: 30.79 ms

local LocalizationService = game:GetService("LocalizationService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.Foundation)

local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UIBlox = require(Parent.UIBlox)
local UserProfile = require(Parent.DataHydration.UserProfile)
local MomentsGetMomentsCommentsStore = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local GetCommentReactionsStore = require(Moments.Stores.GetCommentReactionsStore)
local useMomentGestures = require(Moments.Components.Feed.Items.Moment.Reactions.useMomentGestures)
local usePreferredInput = require(Moments.Hooks.usePreferredInput)
local CommentLongPressTiming = require(script.Parent.CommentLongPressTiming)

require(script.Parent.CommentRowView)

local useCommentActionsMenu = require(script.Parent.useCommentActionsMenu)
local useCommentBodyClamp = require(script.Parent.useCommentBodyClamp)
local useCommentBodyPressFeedback = require(script.Parent.useCommentBodyPressFeedback)
local useCommentBodyToggle = require(script.Parent.useCommentBodyToggle)
local useCommentBodyTranslationFade = require(script.Parent.useCommentBodyTranslationFade)
local useCommentTimestamp = require(script.Parent.useCommentTimestamp)

require(script.Parent.Parent.CommentRowTypes)

local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local FeedbackManagerInjectionContext = UIBlox.Core.Control.FeedbackManagerInjectionContext
local useLocalization = Localization.Hooks.useLocalization
local u122 = {
    info = Signals.createComputed(function(a1) -- Line: 72
        return nil
    end),
    status = Signals.createComputed(function(a1) -- Line: 75
        return "Ready"
    end),
}

local function nonEmpty(a1) -- Line: 83; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return nil
end

local function getTranslationToggle(a1, a2) -- Line: 87; types: a2: function?
    if a1 ~= nil and a2 ~= nil then
        return {isShowingTranslation = a1 == "Translated", onToggle = a2}
    end

    return nil
end

local function countForEmote(a1, a2) -- Line: 100; types: a2: string?
    if a1 ~= nil and a2 ~= nil then
        for i, j in a1.counts do
            if j.emoteId == a2 then
                return j.count
            end
        end

        return 0
    end

    return 0
end

return function(a1)
    -- Line: 112
    -- upvalues: React (val), MomentsGetMomentsCommentsStore (val), SignalsReact (val), UserProfile (val), u122 (val)
    -- upvalues: useLocalization (val), useCommentTimestamp (val), GetCommentReactionsStore (val), Signals (val)
    -- upvalues: Localization (val), LocalizationService (val), GetMomentsCapabilities (val), usePreferredInput (val)
    -- upvalues: FeedbackManagerInjectionContext (val), useCommentActionsMenu (val), useCommentBodyClamp (val)
    -- upvalues: useCommentBodyToggle (val), useCommentBodyPressFeedback (val), useCommentBodyTranslationFade (val)
    -- upvalues: useMomentGestures (val), CommentLongPressTiming (val), FFlagMomentsEngagementToasts (val)
    -- types: a1: table
    local count, isActive, isAuthoredByViewer, onToggleTranslation, openMenu, translationState, u366, u490,
        useCallback, useCallback_2, useCallback_3, useLayoutEffect, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
        v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27
    local useMemo = React.useMemo
    local v28 = {a1.commentId}
    local v29 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 113; upvalues: MomentsGetMomentsCommentsStore (upval), a1 (val)
                return MomentsGetMomentsCommentsStore(false).getCachedComment(a1.commentId)
            end,
            v28
        )).data
    )
    local userId = if v29 == nil then
        nil
    else
        if v29.author == nil then nil else v29.author.userId
    local u22 = if userId == nil then nil else tonumber(userId)

    if u22 ~= nil and u22 <= 0 then
        u22 = nil
    end

    local v30 = {u22}
    local v31 = React.useMemo(
        function() -- Line: 123; upvalues: u22 (ref), UserProfile (upval), u122 (upval)
            if u22 ~= nil then
                return UserProfile.getAndFetchUserInfo(u22)
            end

            return u122
        end,
        v30
    )
    local v32 = SignalsReact.useSignalState(v31.info)
    v30 = SignalsReact.useSignalState(v31.status)

    if v29 == nil or v29.author == nil then
        v26 = nil
    else
        local username = v29.author.username
        v26 = if username == nil then nil else if username == "" then nil else username
    end

    if v29 == nil or v29.author == nil then
        v27 = nil
    else
        local displayName = v29.author.displayName
        v27 = if displayName == nil then nil else if displayName == "" then nil else displayName
    end

    if v32 == nil then
        v1 = nil
    else
        local username_2 = v32.username
        v1 = if username_2 == nil then nil else if username_2 == "" then nil else username_2
    end

    if v32 == nil then
        v2 = nil
    else
        local displayName_2 = v32.displayName
        v2 = if displayName_2 == nil then nil else if displayName_2 == "" then nil else displayName_2
    end

    local label = useLocalization({
        label = if userId == nil then
            "Feature.Moments.Label.CommentAuthorUnknown"
        else
            {"Feature.Moments.Label.CommentAuthorFallback", userId = userId},
    }).label
    local viewerUsername = a1.viewerUsername
    local v33 = if viewerUsername == nil then nil else if viewerUsername == "" then nil else viewerUsername
    local v34 = if v29 == nil then nil else if not v29.isAuthoredByViewer then nil else v33
    local v35 = v26 or v34 or v27
    local v36 = useCommentTimestamp(if a1.createdAt == "" then if v29 == nil then "" else v29.createdAt else a1.createdAt)
    local reactions = if v29 == nil then nil else v29.reactions
    local u175 = GetCommentReactionsStore(false)
    local useMemo_3 = React.useMemo
    local v37 = {u175, a1.feedItemId, a1.commentId, reactions or false}
    local v38 = SignalsReact.useSignalState(
        (useMemo_3(
            function() -- Line: 148; upvalues: Signals (upval), u175 (val), a1 (val), reactions (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 149
                    -- upvalues: u175 (upval), a1 (upval), reactions (upval)
                    return u175.getProjection(a1.feedItemId, a1.commentId, reactions, a1_2)
                end)
            end,
            v37
        ))
    )
    v37 = SignalsReact.useSignalState(u175.getCooldownUntilMs)
    local reactions_2 = v38.reactions
    local thumbsUpEmoteId = a1.thumbsUpEmoteId
    local u201 = false

    if reactions ~= nil then
        u201 = false

        if reactions_2 ~= nil then
            u201 = thumbsUpEmoteId ~= nil
        end
    end

    local emoteId = if reactions_2 == nil then
        nil
    else
        if reactions_2.userReaction == nil then nil else reactions_2.userReaction.emoteId
    local u213 = false

    if thumbsUpEmoteId ~= nil then
        u213 = emoteId == thumbsUpEmoteId
    end

    local v39 = false

    if emoteId ~= nil then
        v39 = not u213
    end

    local u244 = not a1.creatorEnabled

    if not u244 then
        u244 = not a1.viewerCanWrite

        if not u244 then
            u244 = true

            if v38.restriction == nil then
                u244 = true

                if not (DateTime.now().UnixTimestampMillis < v37) then
                    u244 = v39
                end
            end
        end
    end

    if reactions_2 ~= nil then
        if thumbsUpEmoteId ~= nil then
            v4 = nil
            v5 = nil

            for i, j in reactions_2.counts, v4, v5 do
                if j.emoteId == thumbsUpEmoteId then
                    count = j.count
                    v3 = Localization.abbreviateCount(count, LocalizationService.RobloxLocaleId)
                        or tostring(count)
                    v4 = not SignalsReact.useSignalState(GetMomentsCapabilities(false).getIsEngagementMetricsEnabled)
                    v5 = u201 and not u244 and not u213
                    useCallback = React.useCallback
                    v8 = {
                        u201,
                        u244,
                        reactions,
                        thumbsUpEmoteId,
                        a1.onToggleReaction,
                        a1.commentId,
                        u213,
                    }
                    v6 = useCallback(
                        function()
                            -- Line: 176
                            -- upvalues: u201 (val), u244 (val), reactions (val), thumbsUpEmoteId (val), a1 (val)
                            -- upvalues: u213 (val)
                            if u201 and not u244 and reactions ~= nil and thumbsUpEmoteId ~= nil then
                                a1.onToggleReaction(a1.commentId, thumbsUpEmoteId, reactions, u213)
                            end
                        end,
                        v8
                    )
                    useCallback_2 = React.useCallback
                    v9 = {
                        u201,
                        u244,
                        u213,
                        reactions,
                        thumbsUpEmoteId,
                        a1.onAddReaction,
                        a1.commentId,
                    }
                    v7 = useCallback_2(
                        function()
                            -- Line: 193
                            -- upvalues: u201 (val), u244 (val), u213 (val), reactions (val), thumbsUpEmoteId (val)
                            -- upvalues: a1 (val)
                            if u201
                                and not u244
                                and not u213
                                and reactions ~= nil
                                and thumbsUpEmoteId ~= nil then
                                a1.onAddReaction(a1.commentId, thumbsUpEmoteId, reactions)
                            end
                        end,
                        v9
                    )
                    v8 = usePreferredInput() == Enum.PreferredInput.Touch
                    u366 = React.useContext(FeedbackManagerInjectionContext)
                    v11 = {commentId = a1.commentId}
                    isAuthoredByViewer = false

                    if v29 ~= nil then
                        isAuthoredByViewer = v29.isAuthoredByViewer
                    end

                    v11.isAuthoredByViewer = isAuthoredByViewer
                    v11.authorUserId = if v29 == nil or u22 == nil then nil else tostring(u22)
                    v11.onReportComment = a1.onReportComment
                    v11.onBlockCommentAuthor = a1.onBlockCommentAuthor
                    v11.onDeleteComment = a1.onDeleteComment
                    v10 = useCommentActionsMenu(v11)
                    v11 = #v10.items > 0
                    v12 = v8 and v11
                    v14 = useCommentBodyClamp(a1.text, a1.isExpanded == true)
                    v15 = useCommentBodyToggle(v14, a1.onToggleExpanded, a1.commentId, v13, v5)
                    v16 = useCommentBodyPressFeedback(a1.commentId, v15.canToggle)
                    v17 = useCommentBodyTranslationFade(a1.commentId, a1.translationState, v16.textStyle)
                    isActive = v5 or v12 or v15.isActive
                    v18, u490 = React.useState(nil)
                    useLayoutEffect = React.useLayoutEffect
                    v21 = {a1.commentId}

                    useLayoutEffect(
                        function() -- Line: 240; upvalues: u490 (val)
                            u490(nil)
                        end,
                        v21
                    )

                    useCallback_3 = React.useCallback
                    v21 = {a1.commentId}
                    v19 = useCallback_3(
                        function() -- Line: 243; upvalues: u490 (val), a1 (val)
                            u490(a1.commentId)
                        end,
                        v21
                    )
                    v20 = React.useCallback(
                        function() -- Line: 246; upvalues: u490 (val)
                            u490(nil)
                        end,
                        {}
                    )
                    openMenu = v10.openMenu
                    v24 = {u366, openMenu}
                    v22 = React.useCallback(
                        function() -- Line: 250; upvalues: u490 (val), u366 (val), openMenu (val)
                            u490(nil)
                            u366("TileLongPress", "Press")
                            openMenu()
                        end,
                        v24
                    )
                    v23 = useMomentGestures(
                        isActive,
                        {
                            onTap = v15.onTap,
                            onSingleTapConfirmed = v15.onSingleTapConfirmed,
                            onDoubleTap = v7,
                            onLongPress = if not v12 then nil else v22,
                            onLongPressStart = if not v12 then nil else v19,
                            onLongPressCancel = if not v12 then nil else v20,
                        },
                        nil,
                        {
                            cancelWhenInactive = true,
                            cancelOnUserScroll = true,
                            scrollingFrameRef = a1.scrollingFrameRef,
                            longPressThreshold = CommentLongPressTiming.HOLD_SECONDS,
                        }
                    )
                    v24 = {commentId = a1.commentId, avatarUserId = u22}
                    v24.authorLabel = v26 or v34 or v1 or v27 or v2 or label
                    v25 = false

                    if v35 == nil then
                        v25 = false

                        if v32 == nil then
                            v25 = v30 == "NotReady"
                        end
                    end

                    v24.isAuthorLoading = v25
                    v24.text = a1.text
                    v24.bodyText = v14.bodyText
                    v24.bodyRef = v14.bodyRef
                    v24.bodyMeasureRef = v14.measureRef
                    v24.onBodyAbsoluteSizeChanged = v14.onBodyAbsoluteSizeChanged
                    v24.bodyTextStyle = v17
                    v24.metadataLabel = v36
                    v24.avatarBackgroundStyle = a1.avatarBackgroundStyle
                    v24.gestureRef = v23.ref
                    v24.showReactionControl = u201
                    v24.isReactionSelected = u213
                    v24.isReactionDisabled = u244
                    v24.reactionCountLabel = v3
                    v24.isReactionCountHidden = v4
                    v24.onReactionActivated = v6

                    if not v11 then
                        v25 = nil
                    else
                        v25 = {items = v10.items, isOpen = v10.isOpen}
                        v25.anchorRef = if not v8 then nil else v23.ref
                        v25.onButtonActivated = v10.toggleMenu
                        v25.onClose = v10.closeMenu
                    end

                    v24.actionsMenu = v25
                    v24.deleteConfirmation = v10.deleteConfirmation
                    translationState = a1.translationState
                    onToggleTranslation = a1.onToggleTranslation
                    v24.translationToggle = if translationState == nil then
                        nil
                    else
                        if onToggleTranslation ~= nil then
                            {
                                isShowingTranslation = translationState == "Translated",
                                onToggle = onToggleTranslation,
                            }
                        else
                            nil
                    v24.isPinned = if not FFlagMomentsEngagementToasts then nil else a1.isPinned
                    v25 = false

                    if v18 == a1.commentId then
                        v25 = v12
                    end

                    v24.isLongPressCharging = v25
                    v24.isGestureSurfaceActive = isActive
                    v24.onContentStateChanged = v16.onStateChanged

                    return v24
                end
            end
        end
    end

    count = 0
    v3 = Localization.abbreviateCount(count, LocalizationService.RobloxLocaleId)
        or tostring(count)
    v4 = not SignalsReact.useSignalState(GetMomentsCapabilities(false).getIsEngagementMetricsEnabled)
    v5 = u201 and not u244 and not u213
    useCallback = React.useCallback
    v8 = {
        u201,
        u244,
        reactions,
        thumbsUpEmoteId,
        a1.onToggleReaction,
        a1.commentId,
        u213,
    }
    v6 = useCallback(
        function()
            -- Line: 176
            -- upvalues: u201 (val), u244 (val), reactions (val), thumbsUpEmoteId (val), a1 (val), u213 (val)
            if u201 and not u244 and reactions ~= nil and thumbsUpEmoteId ~= nil then
                a1.onToggleReaction(a1.commentId, thumbsUpEmoteId, reactions, u213)
            end
        end,
        v8
    )
    useCallback_2 = React.useCallback
    v9 = {
        u201,
        u244,
        u213,
        reactions,
        thumbsUpEmoteId,
        a1.onAddReaction,
        a1.commentId,
    }
    v7 = useCallback_2(
        function()
            -- Line: 193
            -- upvalues: u201 (val), u244 (val), u213 (val), reactions (val), thumbsUpEmoteId (val), a1 (val)
            if u201 and not u244 and not u213 and reactions ~= nil and thumbsUpEmoteId ~= nil then
                a1.onAddReaction(a1.commentId, thumbsUpEmoteId, reactions)
            end
        end,
        v9
    )
    v8 = usePreferredInput() == Enum.PreferredInput.Touch
    u366 = React.useContext(FeedbackManagerInjectionContext)
    v11 = {}
    v11.commentId = a1.commentId
    isAuthoredByViewer = false

    if v29 ~= nil then
        isAuthoredByViewer = v29.isAuthoredByViewer
    end

    v11.isAuthoredByViewer = isAuthoredByViewer
    v11.authorUserId = if v29 == nil or u22 == nil then nil else tostring(u22)
    v11.onReportComment = a1.onReportComment
    v11.onBlockCommentAuthor = a1.onBlockCommentAuthor
    v11.onDeleteComment = a1.onDeleteComment
    v10 = useCommentActionsMenu(v11)
    v11 = #v10.items > 0
    v12 = v8 and v11
    v14 = useCommentBodyClamp(a1.text, a1.isExpanded == true)
    v15 = useCommentBodyToggle(v14, a1.onToggleExpanded, a1.commentId, v13, v5)
    v16 = useCommentBodyPressFeedback(a1.commentId, v15.canToggle)
    v17 = useCommentBodyTranslationFade(a1.commentId, a1.translationState, v16.textStyle)
    isActive = v5 or v12 or v15.isActive
    v18, u490 = React.useState(nil)
    useLayoutEffect = React.useLayoutEffect
    v21 = {a1.commentId}

    useLayoutEffect(
        function() -- Line: 240; upvalues: u490 (val)
            u490(nil)
        end,
        v21
    )

    useCallback_3 = React.useCallback
    v21 = {a1.commentId}
    v19 = useCallback_3(
        function() -- Line: 243; upvalues: u490 (val), a1 (val)
            u490(a1.commentId)
        end,
        v21
    )
    v20 = React.useCallback(
        function() -- Line: 246; upvalues: u490 (val)
            u490(nil)
        end,
        {}
    )
    openMenu = v10.openMenu
    v24 = {u366, openMenu}
    v22 = React.useCallback(
        function() -- Line: 250; upvalues: u490 (val), u366 (val), openMenu (val)
            u490(nil)
            u366("TileLongPress", "Press")
            openMenu()
        end,
        v24
    )
    v23 = useMomentGestures(
        isActive,
        {
            onTap = v15.onTap,
            onSingleTapConfirmed = v15.onSingleTapConfirmed,
            onDoubleTap = v7,
            onLongPress = if not v12 then nil else v22,
            onLongPressStart = if not v12 then nil else v19,
            onLongPressCancel = if not v12 then nil else v20,
        },
        nil,
        {
            cancelWhenInactive = true,
            cancelOnUserScroll = true,
            scrollingFrameRef = a1.scrollingFrameRef,
            longPressThreshold = CommentLongPressTiming.HOLD_SECONDS,
        }
    )
    v24 = {commentId = a1.commentId, avatarUserId = u22}
    v24.authorLabel = v26 or v34 or v1 or v27 or v2 or label
    v25 = false

    if v35 == nil then
        v25 = false

        if v32 == nil then
            v25 = v30 == "NotReady"
        end
    end

    v24.isAuthorLoading = v25
    v24.text = a1.text
    v24.bodyText = v14.bodyText
    v24.bodyRef = v14.bodyRef
    v24.bodyMeasureRef = v14.measureRef
    v24.onBodyAbsoluteSizeChanged = v14.onBodyAbsoluteSizeChanged
    v24.bodyTextStyle = v17
    v24.metadataLabel = v36
    v24.avatarBackgroundStyle = a1.avatarBackgroundStyle
    v24.gestureRef = v23.ref
    v24.showReactionControl = u201
    v24.isReactionSelected = u213
    v24.isReactionDisabled = u244
    v24.reactionCountLabel = v3
    v24.isReactionCountHidden = v4
    v24.onReactionActivated = v6

    if not v11 then
        v25 = nil
    else
        v25 = {items = v10.items, isOpen = v10.isOpen}
        v25.anchorRef = if not v8 then nil else v23.ref
        v25.onButtonActivated = v10.toggleMenu
        v25.onClose = v10.closeMenu
    end

    v24.actionsMenu = v25
    v24.deleteConfirmation = v10.deleteConfirmation
    translationState = a1.translationState
    onToggleTranslation = a1.onToggleTranslation
    v24.translationToggle = if translationState == nil then
        nil
    else
        if onToggleTranslation ~= nil then
            {
                isShowingTranslation = translationState == "Translated",
                onToggle = onToggleTranslation,
            }
        else
            nil
    v24.isPinned = if not FFlagMomentsEngagementToasts then nil else a1.isPinned
    v25 = false

    if v18 == a1.commentId then
        v25 = v12
    end

    v24.isLongPressCharging = v25
    v24.isGestureSurfaceActive = isActive
    v24.onContentStateChanged = v16.onStateChanged

    return v24
end