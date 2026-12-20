-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Panel.CommentsPanelBody.useCommentsPanelBodyViewModel
-- Decompile time: 7.53 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)

local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagMomentsCommentsRevealAfterMeasure = require(Moments.Flags.FFlagMomentsCommentsRevealAfterMeasure)
local FFlagMomentsCommentsAttachSheetScroller = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local FFlagMomentsCommentLevelEvents = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local GetCommentCollectionStore = require(Moments.Components.Comments.GetCommentCollectionStore)
local getCommentsListCoordinator = require(Moments.Components.Comments.List.getCommentsListCoordinator)

require(script.Parent.Parent.getCommentsPanelState)
require(script.Parent.CommentsPanelBodyView)

local useVisibleContentHeight = require(script.Parent.useVisibleContentHeight)

return function(a1)
    -- Line: 39
    -- upvalues: React (val), GetCommentCollectionStore (val), SignalsReact (val), getCommentsListCoordinator (val)
    -- upvalues: useVisibleContentHeight (val), FFlagMomentsCommentsRevealAfterMeasure (val)
    -- upvalues: FFlagMomentsCommentsAttachSheetScroller (val), FFlagMomentsCommentLevelEvents (val)
    -- types: a1: table
    local feedItemId = a1.feedItemId
    local useMemo = React.useMemo
    local v1 = {a1.isOpen, a1.sessionId, feedItemId}
    local u9 = useMemo(
        function() -- Line: 41; upvalues: a1 (val), feedItemId (val)
            if a1.isOpen and feedItemId ~= nil and feedItemId ~= "" then
                return {feedItemId = feedItemId, sessionId = a1.sessionId}
            end

            return nil
        end,
        v1
    )
    local u13, u14 = React.useState(nil)
    local u17 = GetCommentCollectionStore(false)
    local u18 = feedItemId or ""
    local v2 = {u17, u18}
    local v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 53; upvalues: u17 (val), u18 (val)
                return u17.getState(u18)
            end,
            v2
        ))
    )
    local u32 = getCommentsListCoordinator(false)
    local v4 = {u32, u9}

    React.useEffect(
        function() -- Line: 60; upvalues: u9 (val), u32 (val), u14 (val)
            if u9 == nil then
                return
            end

            local v1 = u32.acquireSession(u9.feedItemId, u9.sessionId)
            u14(u9)

            return v1
        end,
        v4
    )

    local comments = a1.comments
    local viewerCanRead = true

    if comments ~= nil then
        viewerCanRead = comments.viewerCanRead
    end

    local pendingSubmission = v3.pendingSubmission
    local clientRequestId = if pendingSubmission == nil then "" else pendingSubmission.clientRequestId
    local status = if pendingSubmission == nil then "" else pendingSubmission.status
    local useEffect_2 = React.useEffect
    local v5 = {
        u13,
        u32,
        u9,
        viewerCanRead,
        v3.initialLoadStatus,
        v3.loadMoreStatus,
        clientRequestId,
        status,
    }

    useEffect_2(
        function() -- Line: 81; upvalues: u9 (val), u13 (val), viewerCanRead (val), u32 (val)
            if u9 ~= nil and u13 == u9 and viewerCanRead then
                u32.ensureInitialLoad(u9.feedItemId, u9.sessionId)
            end
        end,
        v5
    )

    local panelState = a1.panelState
    local useEffect_3 = React.useEffect
    local v6 = {u13, a1.onClose, panelState.shouldClose, u9}

    useEffect_3(
        function() -- Line: 100; upvalues: u9 (val), u13 (val), panelState (val), a1 (val)
            if u9 ~= nil and u13 == u9 and panelState.shouldClose then
                a1.onClose()
            end
        end,
        v6
    )

    local useCallback = React.useCallback
    v6 = {u32, a1.sessionId, feedItemId}
    local v7 = useCallback(
        function() -- Line: 113; upvalues: feedItemId (val), u32 (val), a1 (val)
            if feedItemId ~= nil and feedItemId ~= "" then
                u32.retryInitial(feedItemId, a1.sessionId)
            end
        end,
        v6
    )
    v5 = useVisibleContentHeight(a1.scrollingFrameRef, a1.actionsFrame)
    local u124 = true
    local v8 = nil
    local v9 = nil

    if FFlagMomentsCommentsRevealAfterMeasure then
        local v10
        local u117 = ("%*:%*"):format(feedItemId or "", a1.sessionId)
        local v11, u122 = React.useState(nil)
        u124 = v11 == u117
        local u133 = nil

        if FFlagMomentsCommentsAttachSheetScroller then
            local v12, v13 = React.useBinding(true)
            v9 = v12
            u133 = v13
            v10 = {u124}

            React.useLayoutEffect(
                function() -- Line: 133; upvalues: u124 (ref), u133 (ref)
                    if not u124 then
                        u133(true)
                    end
                end,
                v10
            )
        end

        v10 = {u117}
        v8 = React.useCallback(
            function() -- Line: 139; upvalues: u133 (ref), u122 (val), u117 (val)
                if u133 ~= nil then
                    u133(false)
                end

                u122(u117)
            end,
            v10
        )
        local u160 = false

        if panelState.contentState == "list" then
            u160 = feedItemId ~= nil
        end

        local v14 = {u160}
        React.useEffect(
            function() -- Line: 148; upvalues: u160 (val), u122 (val)
                if not u160 then
                    u122(nil)
                end
            end,
            v14
        )
    end

    return {
        contentState = panelState.contentState,
        isReadOnly = panelState.isReadOnly,
        canRetryInitial = panelState.canRetryInitial,
        feedItemId = feedItemId,
        sessionId = a1.sessionId,
        stateMinHeight = v5,
        onRetryInitial = v7,
        isListRevealed = u124,
        onListRevealed = v8,
        scrollingFrame = if not FFlagMomentsCommentsAttachSheetScroller then nil else a1.scrollingFrame,
        revealPlaceholdersVisible = v9,
        actionsFrame = if not FFlagMomentsCommentLevelEvents then nil else a1.actionsFrame,
    }
end