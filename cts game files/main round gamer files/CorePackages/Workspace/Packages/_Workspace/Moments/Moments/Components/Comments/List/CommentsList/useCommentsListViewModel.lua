-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.useCommentsListViewModel
-- Decompile time: 60.92 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecycler = require(Parent.ViewRecycler)
local MomentsCommon = require(Parent.MomentsCommon)
local FFlagMomentsComments = require(Parent.SharedFlags).FFlagMomentsComments
local FFlagMomentsCommentActionsRealtime = require(Moments.Flags.FFlagMomentsCommentActionsRealtime)
local FFlagMomentsCommentTranslation = require(Moments.Flags.FFlagMomentsCommentTranslation)
local FFlagMomentsCommentTranslationShownByDefault = require(Moments.Flags.FFlagMomentsCommentTranslationShownByDefault)
local FFlagMomentsCommentsRevealAfterMeasure = require(Moments.Flags.FFlagMomentsCommentsRevealAfterMeasure)
local FFlagMomentsCommentsScrollToPostedComment = require(Moments.Flags.FFlagMomentsCommentsScrollToPostedComment)
local FFlagMomentsCommentsAttachSheetScroller = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local FFlagMomentsCommentLevelEvents = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local EventNames = MomentsCommon.Analytics.EventNames
local MomentsGetMomentsCommentsStore = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local MomentsGetMomentsReactionsStore = require(Parent.DataHydration.MomentsGetMomentsReactionsStore)
local MomentsResolveEmoteId = require(Parent.DataHydration.MomentsResolveEmoteId)

require(Parent.MomentsTypes)

local GetCommentCollectionStore = require(Moments.Components.Comments.GetCommentCollectionStore)
local CommentCollectionTypes = require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes)
local getCommentsListCoordinator = require(script.Parent.Parent.getCommentsListCoordinator)
local getCommentsSheetStore = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local useCommentCapabilities = require(Moments.Components.Comments.useCommentCapabilities)
local GetToastStore = require(Moments.Stores.GetToastStore)
local useMomentsHost = require(Moments.MomentsHostContext).useMomentsHost
local ReactionType = require(Moments.Enums.ReactionType)
local buildCommentRows = require(script.Parent.Parent.Rows.buildCommentRows)

require(script.Parent.Parent.Rows.CommentRowTypes)

local CommentsListItems = require(script.Parent.CommentsListItems)
require(script.Parent.CommentsListRowContext)
require(script.Parent.CommentsListView)

local createExpandedCommentsStore = require(script.Parent.createExpandedCommentsStore)
local createToggledTranslationsStore = require(script.Parent.createToggledTranslationsStore)
local getImpressionComments = if not FFlagMomentsCommentLevelEvents then
    nil
else
    require(script.Parent.getImpressionComments)
local useCommentsListReveal = require(script.Parent.useCommentsListReveal)
local Players = game:GetService("Players")
local LoadStatus = CommentCollectionTypes.LoadStatus
local useLocalization = Localization.Hooks.useLocalization
local u176 = {deleteFailed = "Feature.Moments.Label.CommentDeleteFailed"}

local function showDeleteFailedToast(a1) -- Line: 81; upvalues: GetToastStore (val); types: a1: string
    (GetToastStore(false)).triggerToast({text = "", title = a1})
end

return function(a1)
    -- Line: 88
    -- upvalues: useLocalization (val), u176 (val), Players (val), GetCommentCollectionStore (val), React (val)
    -- upvalues: SignalsReact (val), createExpandedCommentsStore (val), FFlagMomentsCommentTranslation (val)
    -- upvalues: createToggledTranslationsStore (val), Signals (val), buildCommentRows (val)
    -- upvalues: MomentsGetMomentsCommentsStore (val), FFlagMomentsCommentTranslationShownByDefault (val)
    -- upvalues: MomentsGetMomentsReactionsStore (val), MomentsResolveEmoteId (val), ReactionType (val)
    -- upvalues: useCommentCapabilities (val), Foundation (val), ViewRecycler (val), LoadStatus (val)
    -- upvalues: CommentsListItems (val), FFlagMomentsCommentLevelEvents (val)
    -- upvalues: FFlagMomentsCommentsRevealAfterMeasure (val), FFlagMomentsCommentsAttachSheetScroller (val)
    -- upvalues: useCommentsListReveal (val), getCommentsSheetStore (val), getImpressionComments (val)
    -- upvalues: getCommentsListCoordinator (val), FFlagMomentsComments (val), EventNames (val), useMomentsHost (val)
    -- upvalues: FFlagMomentsCommentActionsRealtime (val), GetToastStore (val)
    -- upvalues: FFlagMomentsCommentsScrollToPostedComment (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local deleteFailed = useLocalization(u176).deleteFailed
    local LocalPlayer = Players.LocalPlayer
    local Name = if LocalPlayer == nil then "" else LocalPlayer.Name
    local u11 = GetCommentCollectionStore(false)
    local useMemo = React.useMemo
    local v5 = {u11, a1.feedItemId}
    local u19 = useMemo(
        function() -- Line: 93; upvalues: u11 (val), a1 (val)
            return u11.getState(a1.feedItemId)
        end,
        v5
    )
    local v6 = SignalsReact.useSignalState(u19)
    local u27 = React.useState(createExpandedCommentsStore)
    local getExpandedCommentIds = u27.getExpandedCommentIds
    local v7 = nil

    if FFlagMomentsCommentTranslation then
        v7 = React.useState(createToggledTranslationsStore)
    end

    local getToggledCommentIds = if v7 == nil then nil else v7.getToggledCommentIds
    local v8 = {u19, getExpandedCommentIds, getToggledCommentIds or false}
    local u55 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 105
                -- upvalues: Signals (upval), u19 (val), buildCommentRows (upval)
                -- upvalues: MomentsGetMomentsCommentsStore (upval), getExpandedCommentIds (val)
                -- upvalues: getToggledCommentIds (val), FFlagMomentsCommentTranslationShownByDefault (upval)
                local u0 = nil
                return (Signals.createComputed(function(a1)
                    -- Line: 107
                    -- upvalues: u19 (upval), buildCommentRows (upval), MomentsGetMomentsCommentsStore (upval), u0 (ref)
                    -- upvalues: getExpandedCommentIds (upval), getToggledCommentIds (upval)
                    -- upvalues: FFlagMomentsCommentTranslationShownByDefault (upval)
                    local v1 = buildCommentRows({
                        state = u19(a1),
                        resolveComment = function(a1_2) -- Line: 111; upvalues: MomentsGetMomentsCommentsStore (upval), a1 (val)
                            return MomentsGetMomentsCommentsStore(false).getCachedComment(a1_2).data(a1)
                        end,
                        previousRows = u0,
                        expandedCommentIds = getExpandedCommentIds(a1),
                        translation = if getToggledCommentIds == nil then
                            nil
                        else
                            {
                                showsTranslationByDefault = FFlagMomentsCommentTranslationShownByDefault,
                                toggledCommentIds = getToggledCommentIds(a1),
                            },
                    })
                    u0 = v1

                    return v1
                end))
            end,
            v8
        ))
    )
    local u58 = MomentsGetMomentsCommentsStore(false)
    local useMemo_3 = React.useMemo
    local v9 = {u58, a1.feedItemId}
    local v10 = SignalsReact.useSignalState(
        (useMemo_3(
            function() -- Line: 129; upvalues: u58 (val), a1 (val)
                return u58.getCachedMomentComments(a1.feedItemId)
            end,
            v9
        )).data
    )
    local u74 = MomentsGetMomentsReactionsStore(false)
    local v11 = {u74}
    local v12 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 135
                -- upvalues: Signals (upval), u74 (val), MomentsResolveEmoteId (upval), ReactionType (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 136
                    -- upvalues: u74 (upval), MomentsResolveEmoteId (upval), ReactionType (upval)
                    local getCachedEmojiCatalog = u74.getCachedEmojiCatalog

                    if getCachedEmojiCatalog == nil then
                        return nil
                    end

                    local v1 = getCachedEmojiCatalog(a1)

                    if v1.source == "cache" and v1.status == "Ready" then
                        return MomentsResolveEmoteId.resolveOptionalEmoteIdForReaction(v1.emojis, ReactionType.ThumbsUp)
                    end

                    return nil
                end)
            end,
            v11
        ))
    )
    local u89 = if not useCommentCapabilities().canReact then nil else v12
    local v13 = Foundation.Hooks.useTokens()
    local Small = v13.Padding.Small
    local Size_2000 = v13.Size.Size_2000
    local u101 = React.useState(function() -- Line: 158; upvalues: ViewRecycler (upval), Size_2000 (val)
        return ViewRecycler.Layout.measured({estimatedItemLength = Size_2000})
    end)
    local v14 = {u101}

    React.useEffect(
        function() -- Line: 163; upvalues: u101 (val)
            return function() -- Line: 164; upvalues: u101 (upval)
                u101.destroy()
            end
        end,
        v14
    )

    local loadMoreStatus = v6.loadMoreStatus
    local isReadOnly = a1.isReadOnly
    local v15 = {u55, loadMoreStatus, isReadOnly}
    local u122 = React.useMemo(
        function()
            -- Line: 171
            -- upvalues: u55 (val), loadMoreStatus (val), LoadStatus (upval), CommentsListItems (upval)
            -- upvalues: isReadOnly (val)
            local v1 = table.create(#u55 + 2)

            for i, j in u55 do
                v1[i] = j
            end

            if loadMoreStatus == LoadStatus.Loading or loadMoreStatus == LoadStatus.Failed then
                table.insert(v1, (CommentsListItems.loadMore(loadMoreStatus)))
            end

            if isReadOnly then
                table.insert(v1, (CommentsListItems.readOnlyNotice()))
            end

            return v1
        end,
        v15
    )
    local v16 = {u122}
    local v17 = React.useMemo(
        function() -- Line: 184; upvalues: u122 (val), CommentsListItems (upval)
            return {items = u122, getItemKey = CommentsListItems.getItemKey}
        end,
        v16
    )
    local onRevealed_2 = a1.onRevealed
    local u138 = true

    if FFlagMomentsCommentLevelEvents and FFlagMomentsCommentsRevealAfterMeasure then
        local u137
        v1, u137 = React.useState(false)
        u138 = v1
        local onRevealed = a1.onRevealed
        local v18 = {onRevealed or false}
        onRevealed_2 = React.useCallback(
            function() -- Line: 198; upvalues: u137 (val), onRevealed (val)
                u137(true)

                if onRevealed ~= nil then
                    onRevealed()
                end
            end,
            v18
        )
    end

    v1 = nil
    local v19 = nil

    if not FFlagMomentsCommentsRevealAfterMeasure then
        if FFlagMomentsCommentsRevealAfterMeasure then
            v1 = useCommentsListReveal(u101, u122, onRevealed_2)
        end
    elseif FFlagMomentsCommentsAttachSheetScroller then
        local u155 = React.useRef(onRevealed_2)
        u155.current = onRevealed_2
        local u160 = React.useCallback(
            function() -- Line: 210; upvalues: u155 (val)
                local current = u155.current

                if current ~= nil then
                    current()
                end
            end,
            {}
        )
        v19 = u160
        local v20 = {u160}

        React.useEffect(
            function() -- Line: 217; upvalues: u160 (val)
                local u3 = task.delay(1, u160)
                return function() -- Line: 219; upvalues: u3 (val)
                    pcall(task.cancel, u3)
                end
            end,
            v20
        )
    elseif FFlagMomentsCommentsRevealAfterMeasure then
        v1 = useCommentsListReveal(u101, u122, onRevealed_2)
    end

    local onVisibleRangeChanged = if v1 == nil then nil else v1.onVisibleRangeChanged
    local u187 = React.useRef(nil)
    local v21 = nil
    local u253 = nil

    if FFlagMomentsCommentLevelEvents then
        local u201 = getCommentsSheetStore(false).getRecommendationSession(a1.feedItemId, a1.sessionId)
        local u205 = React.useRef(nil)
        local u209 = React.useRef(0)
        local u213 = React.useRef(nil)
        local actionsFrame = a1.actionsFrame
        v2 = {u201 or false, u122, u101, actionsFrame or false, u138, u58}
        local u238 = React.useCallback(
            function()
                -- Line: 239
                -- upvalues: u205 (val), u201 (val), actionsFrame (val), u138 (ref), u187 (val), u209 (val), u101 (val)
                -- upvalues: u213 (val), getImpressionComments (upval), u122 (val), u58 (val)
                local current = u205.current

                if u201 ~= nil and current ~= nil and actionsFrame ~= nil and u138 then
                    local v1
                    local lastIndex = current.lastIndex
                    local current_2 = u187.current

                    if current_2 ~= nil then
                        v1 = u209.current
                            + (math.clamp(actionsFrame.AbsolutePosition.Y - current_2.AbsolutePosition.Y, 0, current_2.AbsoluteWindowSize.Y))

                        while current.firstIndex <= lastIndex do
                            if not (v1 <= u101.getItemLayout(lastIndex).startOffset) then
                                break
                            end

                            lastIndex = lastIndex - 1
                        end
                    end

                    local current_3 = u213.current

                    if current_3 ~= nil
                        and current_3.firstIndex == current.firstIndex
                        and current_3.lastIndex == lastIndex then
                        return
                    end

                    v1 = {firstIndex = current.firstIndex, lastIndex = lastIndex}
                    u213.current = v1

                    u201.setVisibleComments(
                        getImpressionComments({
                            items = u122,
                            visibleRange = v1,
                            resolveComment = function(a1) -- Line: 272; upvalues: u58 (upval)
                                return u58.getCachedComment(a1).data(false)
                            end,
                        })
                    )
                end
            end,
            v2
        )
        local useEffect_3 = React.useEffect
        v3 = {u238, a1.scrollingFrame or false}

        useEffect_3(
            function() -- Line: 286; upvalues: u213 (val), u238 (val), u187 (val), actionsFrame (val)
                u213.current = nil
                u238()

                local u4 = {}
                local current = u187.current

                if current ~= nil then
                    table.insert(u4, ((current:GetPropertyChangedSignal("AbsolutePosition")):Connect(u238)))
                    table.insert(u4, ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(u238)))
                end

                if actionsFrame ~= nil then
                    table.insert(u4, ((actionsFrame:GetPropertyChangedSignal("AbsolutePosition")):Connect(u238)))
                end

                return function() -- Line: 309; upvalues: u4 (val)
                    for i, j in u4 do
                        j:Disconnect()
                    end
                end
            end,
            v3
        )

        v3 = {u201 or false}
        React.useEffect(
            function() -- Line: 315; upvalues: u201 (val)
                return function() -- Line: 316; upvalues: u201 (upval)
                    if u201 ~= nil then
                        u201.setVisibleComments({})
                    end
                end
            end,
            v3
        )

        u253 = u238
        v3 = {u238}
        v21 = React.useCallback(
            function(a1) -- Line: 324; upvalues: u209 (val), u238 (val); types: a1: number
                u209.current = a1
                u238()
            end,
            v3
        )
        local u262 = onVisibleRangeChanged
        v4 = {u238, u262 or false}
        onVisibleRangeChanged = React.useCallback(
            function(a1) -- Line: 329; upvalues: u205 (val), u238 (val), u262 (val)
                u205.current = a1
                u238()

                if u262 ~= nil then
                    u262(a1)
                end
            end,
            v4
        )
    end

    local u273 = getCommentsListCoordinator(false)
    local useCallback_6 = React.useCallback
    local v22 = {u273, a1.feedItemId, a1.sessionId}
    local u282 = useCallback_6(
        function() -- Line: 339; upvalues: u273 (val), a1 (val)
            return u273.loadMore(a1.feedItemId, a1.sessionId)
        end,
        v22
    )
    local v23 = {u282}
    local v24 = React.useCallback(
        function() -- Line: 342; upvalues: u282 (val)
            u282()
        end,
        v23
    )
    local u292 = React.useRef(0)
    local u296 = React.useRef(0)
    local v25 = {u282}
    local u302 = React.useCallback(
        function() -- Line: 349; upvalues: u292 (val), u296 (val), u282 (val)
            if 0 < u292.current and 0 < u296.current and u296.current <= u292.current then
                u282()
            end
        end,
        v25
    )
    v2 = {u302}
    local v26 = React.useCallback(
        function(a1) -- Line: 358; upvalues: u292 (val), u302 (val); types: a1: userdata
            u292.current = a1.Y
            u302()
        end,
        v2
    )
    v3 = {u302, u253 or false}
    v25 = React.useCallback(
        function(a1) -- Line: 362; upvalues: u296 (val), u302 (val), u253 (ref); types: a1: number
            u296.current = a1
            u302()

            if u253 ~= nil then
                u253()
            end
        end,
        v3
    )
    local useCallback_11 = React.useCallback
    v4 = {u273, a1.feedItemId, a1.sessionId}
    local u324 = useCallback_11(
        function() -- Line: 370; upvalues: u273 (val), a1 (val)
            u273.retryLoadMore(a1.feedItemId, a1.sessionId)
        end,
        v4
    )
    local useCallback_12 = React.useCallback
    local v27 = {u273, a1.feedItemId, a1.sessionId}
    local u332 = useCallback_12(
        function() -- Line: 373; upvalues: u273 (val), a1 (val)
            u273.retryPendingSubmission(a1.feedItemId, a1.sessionId)
        end,
        v27
    )
    local useCallback_13 = React.useCallback
    local v28 = {u273, a1.feedItemId, a1.sessionId}
    local u340 = useCallback_13(
        function() -- Line: 376; upvalues: u273 (val), a1 (val)
            u273.editPendingSubmission(a1.feedItemId, a1.sessionId)
        end,
        v28
    )
    local u349 = if not FFlagMomentsComments then
        nil
    else
        getCommentsSheetStore(false).getAnalyticsSession(a1.feedItemId, a1.sessionId)
    local useCallback_14 = React.useCallback
    local v29 = {u273, a1.feedItemId, u349}
    local u360 = useCallback_14(
        function(a1_2, a2, a3, a4)
            -- Line: 383
            -- upvalues: FFlagMomentsComments (upval), u349 (val), EventNames (upval), u273 (val), a1 (val)
            -- types: a1_2: string, a2: string, a4: boolean
            if FFlagMomentsComments and u349 ~= nil then
                u349.logEvent(
                    EventNames.MomentCommentReactButtonClicked,
                    {commentId = a1_2, reactionSelected = tostring(not a4)}
                )
            end

            if a4 then
                return u273.ensureReactionAbsent(a1.feedItemId, a1_2, a2, a3)
            end

            return u273.ensureReactionPresent(a1.feedItemId, a1_2, a2, a3)
        end,
        v29
    )
    local useCallback_15 = React.useCallback
    local v30 = {u273, a1.feedItemId}
    local u367 = useCallback_15(
        function(a1_2, a2, a3) -- Line: 398; upvalues: u273 (val), a1 (val); types: a1_2: string, a2: string
            return u273.ensureReactionPresent(a1.feedItemId, a1_2, a2, a3)
        end,
        v30
    )
    local u386 = nil

    if FFlagMomentsCommentTranslation then
        local u378 = v7
        local v31 = {u378, u349}
        u386 = React.useCallback(
            function(a1)
                -- Line: 406
                -- upvalues: u378 (val), u349 (val), EventNames (upval)
                -- upvalues: FFlagMomentsCommentTranslationShownByDefault (upval)
                -- types: a1: string
                local v1 = u378.getToggledCommentIds(false)[a1] ~= true
                u378.toggle(a1)

                if u349 ~= nil then
                    u349.logEvent(
                        EventNames.MomentCommentTranslationToggled,
                        {
                            commentId = a1,
                            isTranslationShown = tostring(v1 ~= FFlagMomentsCommentTranslationShownByDefault),
                        }
                    )
                end
            end,
            v31
        )
    end

    v30 = useMomentsHost()
    local openMomentCommentReport = v30.openMomentCommentReport
    local channelId = v6.channelId
    local v32 = {openMomentCommentReport, channelId, u349}
    local u406 = React.useMemo(
        function()
            -- Line: 421
            -- upvalues: openMomentCommentReport (val), channelId (val), FFlagMomentsComments (upval), u349 (val)
            -- upvalues: EventNames (upval), FFlagMomentsCommentActionsRealtime (upval)
            if openMomentCommentReport ~= nil and channelId ~= nil then
                return function(a1, a2)
                    -- Line: 425
                    -- upvalues: FFlagMomentsComments (upval), u349 (upval), EventNames (upval)
                    -- upvalues: FFlagMomentsCommentActionsRealtime (upval), openMomentCommentReport (upval)
                    -- upvalues: channelId (upval)
                    -- types: a1: string, a2: string
                    if FFlagMomentsComments and u349 ~= nil then
                        u349.logEvent(
                            EventNames.MomentCommentReportClicked,
                            {commentId = a1}
                        )
                    end

                    if FFlagMomentsCommentActionsRealtime and u349 ~= nil then
                        u349.logRealtimeEvent(
                            "MomentsCommentReport",
                            {status = "clicked"}
                        )
                    end

                    openMomentCommentReport({commentId = a1, channelId = channelId, reportedUserId = a2})
                end
            end

            return nil
        end,
        v32
    )
    local openBlockUser = v30.openBlockUser
    local useMemo_8 = React.useMemo
    local v33 = {openBlockUser, u406, u273, a1.feedItemId, u349}
    local u419 = useMemo_8(
        function()
            -- Line: 440
            -- upvalues: openBlockUser (val), FFlagMomentsCommentActionsRealtime (upval), u349 (val), u273 (val)
            -- upvalues: a1 (val), u406 (val)
            if openBlockUser == nil then
                return nil
            end

            return function(a1_2, a2)
                -- Line: 444
                -- upvalues: openBlockUser (upval), FFlagMomentsCommentActionsRealtime (upval), u349 (upval)
                -- upvalues: u273 (upval), a1 (upval), u406 (upval)
                -- types: a1_2: string, a2: string
                local v1 = openBlockUser
                local v2 = {
                    userId = a2,
                    onBlockConfirmed = function()
                        -- Line: 447
                        -- upvalues: FFlagMomentsCommentActionsRealtime (upval), u349 (upval), u273 (upval), a1 (upval)
                        -- upvalues: a2 (val)
                        if FFlagMomentsCommentActionsRealtime and u349 ~= nil then
                            u349.logRealtimeEvent(
                                "MomentsCommentAuthorBlock",
                                {status = "attempted"}
                            )
                        end

                        u273.hideCommentsByAuthor(a1.feedItemId, a2)
                    end,
                    onBlockFailed = function()
                        -- Line: 453
                        -- upvalues: FFlagMomentsCommentActionsRealtime (upval), u349 (upval), u273 (upval), a1 (upval)
                        -- upvalues: a2 (val)
                        if FFlagMomentsCommentActionsRealtime and u349 ~= nil then
                            u349.logRealtimeEvent(
                                "MomentsCommentAuthorBlock",
                                {status = "failed"}
                            )
                        end

                        u273.restoreCommentsByAuthor(a1.feedItemId, a2)
                    end,
                }
                v2.onBlockSucceeded = if not FFlagMomentsCommentActionsRealtime then
                    nil
                else
                    if u349 == nil then
                        nil
                    else
                        function() -- Line: 460; upvalues: u349 (upval)
                            u349.logRealtimeEvent(
                                "MomentsCommentAuthorBlock",
                                {status = "succeeded"}
                            )
                        end
                v2.openReportUser = if u406 == nil then
                    nil
                else
                    function() -- Line: 465; upvalues: u406 (upval), a1_2 (val), a2 (val)
                        u406(a1_2, a2)
                    end

                v1(v2)
            end
        end,
        v33
    )
    local useCallback_17 = React.useCallback
    local v34 = {u273, a1.feedItemId, u349, deleteFailed}
    local u439 = useCallback_17(
        function(a1_2)
            -- Line: 472
            -- upvalues: FFlagMomentsComments (upval), u349 (val), EventNames (upval), deleteFailed (val)
            -- upvalues: GetToastStore (upval), u273 (val), a1 (val)
            -- types: a1_2: string
            return u273.deleteComment(
                a1.feedItemId,
                a1_2,
                function() -- Line: 478; upvalues: deleteFailed (upval), GetToastStore (upval)
                    local v1 = deleteFailed
                    ;(GetToastStore(false)).triggerToast({text = "", title = v1})
                end,
                if not FFlagMomentsComments then
                    nil
                else
                    if u349 == nil then
                        nil
                    else
                        function() -- Line: 474; upvalues: u349 (upval), EventNames (upval), a1_2 (val)
                            u349.logEvent(
                                EventNames.MomentCommentDeleted,
                                {commentId = a1_2}
                            )
                        end
            )
        end,
        v34
    )
    v33 = nil

    if FFlagMomentsCommentsScrollToPostedComment then
        local u445 = React.useRef(nil)
        v33 = u445
        local pendingSubmission = v6.pendingSubmission
        local clientRequestId = if pendingSubmission == nil then nil else pendingSubmission.clientRequestId
        local u454 = React.useRef(clientRequestId)
        local v35 = {clientRequestId}

        React.useEffect(
            function() -- Line: 497; upvalues: clientRequestId (val), u454 (val), u445 (val)
                if clientRequestId ~= nil and clientRequestId ~= u454.current then
                    u454.current = clientRequestId
                    local current = u445.current

                    if current ~= nil then
                        current.scrollToOffset(0)
                    end
                end
            end,
            v35
        )
    end

    local Shift_300 = v13.Color.Shift.Shift_300
    local creatorEnabled = false

    if v10 ~= nil then
        creatorEnabled = v10.creatorEnabled
    end

    local viewerCanWrite = false

    if v10 ~= nil then
        viewerCanWrite = v10.viewerCanWrite
    end

    local useMemo_9 = React.useMemo
    local v36 = {
        Name,
        a1.feedItemId,
        u89,
        creatorEnabled,
        viewerCanWrite,
        Shift_300,
        u360,
        u367,
        u406,
        u419,
        u439,
        u27,
        u386 or false,
        u332,
        u340,
        u324,
    }
    local v37 = useMemo_9(
        function()
            -- Line: 513
            -- upvalues: Name (val), a1 (val), u89 (val), creatorEnabled (val), viewerCanWrite (val), Shift_300 (val)
            -- upvalues: u187 (val), u360 (val), u367 (val), u406 (val), u419 (val), u439 (val), u27 (val), u386 (ref)
            -- upvalues: u332 (val), u340 (val), u324 (val)
            return {
                viewerUsername = Name,
                feedItemId = a1.feedItemId,
                thumbsUpEmoteId = u89,
                creatorEnabled = creatorEnabled,
                viewerCanWrite = viewerCanWrite,
                avatarBackgroundStyle = Shift_300,
                scrollingFrameRef = u187,
                onToggleReaction = u360,
                onAddReaction = u367,
                onReportComment = u406,
                onBlockCommentAuthor = u419,
                onDeleteComment = u439,
                onToggleCommentExpanded = u27.toggle,
                onToggleCommentTranslation = u386,
                onRetryPendingSubmission = u332,
                onEditPendingSubmission = u340,
                onRetryLoadMore = u324,
            }
        end,
        v36
    )
    local v38 = nil

    if not FFlagMomentsCommentsAttachSheetScroller then
        v38 = SignalsReact.useSignalBinding((getCommentsSheetStore(false)).getIsListScrollingEnabled)
    end

    return {
        data = v17,
        layout = u101,
        rowBleed = Small,
        row = v37,
        scrollingFrame = if not FFlagMomentsCommentsAttachSheetScroller then nil else a1.scrollingFrame,
        listScrollingFrameRef = u187,
        listRef = v33,
        isScrollingEnabled = v38,
        onEndReached = if not v6.hasMore then nil else v24,
        onViewportChanged = v26,
        onContentLengthChanged = v25,
        onVisibleRangeChanged = onVisibleRangeChanged,
        onScrollOffsetChanged = v21,
        onVisibleItemsPresented = v19,
    }
end