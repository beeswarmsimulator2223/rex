-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Sheet.useCommentsSheetViewModel
-- Decompile time: 11.66 ms

local LocalizationService = game:GetService("LocalizationService")
local UserInputService = game:GetService("UserInputService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local MomentsGetMomentsCommentsStore = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)

require(Moments.Components.Comments.Composer.CommentsComposerContainer)
require(Moments.Components.Comments.Panel.CommentsPanelBody.CommentsPanelBodyContainer)

local GetCommentCollectionStore = require(Moments.Components.Comments.GetCommentCollectionStore)
local getCommentsPanelState = require(Moments.Components.Comments.Panel.getCommentsPanelState)

require(Moments.Components.SheetShim)

local useCommentCapabilities = require(Moments.Components.Comments.useCommentCapabilities)
local FFlagMomentsCommentsAttachSheetScroller = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local FFlagMomentsCommentsTitleLoadedCountFloor = require(Moments.Flags.FFlagMomentsCommentsTitleLoadedCountFloor)

require(script.Parent.CommentsSheetView)

local getCommentsSheetStore = require(script.Parent.getCommentsSheetStore)
local getCommentsVideoLift = require(script.Parent.getCommentsVideoLift)
local useSheetContentScrollingFrame = require(script.Parent.useSheetContentScrollingFrame)
local useLocalization = Localization.Hooks.useLocalization

return function()
    -- Line: 36
    -- upvalues: getCommentsSheetStore (val), SignalsReact (val), MomentsGetMomentsCommentsStore (val), React (val)
    -- upvalues: useCommentCapabilities (val), GetCommentCollectionStore (val)
    -- upvalues: FFlagMomentsCommentsTitleLoadedCountFloor (val), Localization (val), LocalizationService (val)
    -- upvalues: getCommentsPanelState (val), FFlagMomentsCommentsAttachSheetScroller (val)
    -- upvalues: useSheetContentScrollingFrame (val), useLocalization (val), Foundation (val)
    -- upvalues: getCommentsVideoLift (val), UserInputService (val)
    local countIsCapped, v1, v2, v3
    local v4 = getCommentsSheetStore(false)
    local u6 = SignalsReact.useSignalState(v4.getIsOpen)
    local u10 = SignalsReact.useSignalState(v4.getFeedItemId)
    local v5 = SignalsReact.useSignalState(v4.getOpenSessionId)
    local u17 = MomentsGetMomentsCommentsStore(false)
    local v6 = {u17, u10}
    local v7 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 42; upvalues: u17 (val), u10 (val)
                return u17.getCachedMomentComments(u10 or "")
            end,
            v6
        )).data
    )
    local u30 = useCommentCapabilities()
    local close = v4.close
    local useEffect = React.useEffect
    local v8 = {u6, u30.canRead, close}

    useEffect(
        function() -- Line: 49; upvalues: u6 (val), u30 (val), close (val)
            if u6 and not u30.canRead then
                close()
            end
        end,
        v8
    )

    local v9 = React.useRef(nil)
    v1, v8 = React.useState(nil)
    local u51 = GetCommentCollectionStore(false)
    local u52 = u10 or ""
    local v10 = {u51, u52}
    local v11 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 58; upvalues: u51 (val), u52 (val)
                return u51.getState(u52)
            end,
            v10
        ))
    )
    v10 = if v11.pendingSubmission == nil then 0 else 1
    local v12 = if v11.initialLoadStatus ~= "Success" or v11.hasMore then
        nil
    else
        math.max(0, #v11.orderedCommentIds - v10)
    local count = if v7 == nil then v12 else if v7.count == nil then v12 else v7.count
    local v13 = false

    if FFlagMomentsCommentsTitleLoadedCountFloor then
        v2 = false

        if v7 ~= nil then
            v2 = v7.countIsCapped == true
        end

        v13 = v2

        if count ~= nil and v12 ~= nil and count < v12 then
            count = v12
            v13 = false
        end
    end

    v2 = if count == nil then
        nil
    else
        Localization.abbreviateCount(count, LocalizationService.RobloxLocaleId)
    local v14 = getCommentsPanelState(v7, v11)
    local v15 = false

    if v14.contentState == "list" then
        v15 = u10 ~= nil
    end

    local v16 = nil
    local v17 = nil

    if FFlagMomentsCommentsAttachSheetScroller then
        local v18
        v18, v3 = useSheetContentScrollingFrame(v15)
        v16 = v18
        v17 = v3
    end

    if not FFlagMomentsCommentsTitleLoadedCountFloor then
        countIsCapped = false

        if v7 ~= nil then
            countIsCapped = v7.countIsCapped
        end
    else
        countIsCapped = v13
    end

    v3 = "Feature.Moments.Title.Comments"

    if count ~= nil and count > 0 and v2 ~= nil then
        v3 = {
            if not countIsCapped then
                "Feature.Moments.Title.CommentsWithCount"
            else
                "Feature.Moments.Title.CommentsWithCappedCount",
            count = v2,
        }
    end

    local title = useLocalization({title = v3}).title
    local canRead = u6

    if canRead then
        canRead = false

        if u10 ~= nil then
            canRead = false

            if u10 ~= "" then
                canRead = u30.canRead and u30.canWrite and v14.canCompose
            end
        end
    end

    local setSnapPointIndex = v4.setSnapPointIndex
    local v19 = {setSnapPointIndex}
    local v20 = React.useCallback(
        function(a1, a2) -- Line: 105; upvalues: setSnapPointIndex (val); types: a1: number, a2: number
            setSnapPointIndex(a2)
        end,
        v19
    )
    local u245 = Foundation.Hooks.useOverlay()
    local getVideoLift = v4.getVideoLift
    local setVideoLift = v4.setVideoLift
    local v21 = {u245, getVideoLift, setVideoLift}
    local v22 = React.useCallback(
        function(a1)
            -- Line: 112
            -- upvalues: u245 (val), setVideoLift (val), getCommentsVideoLift (upval), UserInputService (upval)
            -- upvalues: getVideoLift (val)
            if u245 == nil then
                setVideoLift(nil)
                return
            end

            setVideoLift(
                getCommentsVideoLift(
                    {
                        sheetInset = a1.bottom,
                        overlayTop = u245.AbsolutePosition.Y,
                        overlayHeight = u245.AbsoluteSize.Y,
                        isKeyboardVisible = UserInputService.OnScreenKeyboardVisible,
                    },
                    getVideoLift(false)
                )
            )
        end,
        v21
    )
    local v23 = {setVideoLift}

    React.useEffect(
        function() -- Line: 125; upvalues: setVideoLift (val)
            return function() -- Line: 126; upvalues: setVideoLift (upval)
                setVideoLift(nil)
            end
        end,
        v23
    )

    return {
        isOpen = u6,
        title = title,
        onClose = v4.close,
        onSnapPointChanged = v20,
        onContentInsetChanged = v22,
        isListDisplayed = v15,
        scrollingFrameRef = v9,
        onScrollingFrameChanged = v17,
        actionsRef = v8,
        panelBodyProps = {
            isOpen = u6,
            feedItemId = u10,
            comments = v7,
            panelState = v14,
            sessionId = v5,
            scrollingFrameRef = v9,
            scrollingFrame = v16,
            actionsFrame = v1,
            onClose = v4.close,
        },
        composerProps = if not canRead then nil else {feedItemId = u10, sessionId = v5},
    }
end