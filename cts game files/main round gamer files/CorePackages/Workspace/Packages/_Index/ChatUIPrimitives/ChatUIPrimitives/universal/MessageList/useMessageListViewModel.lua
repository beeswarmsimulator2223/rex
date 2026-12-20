-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.useMessageListViewModel
-- Decompile time: 15.58 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ViewRecycler = require(Parent.ViewRecycler)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local Sizing = require(script.Parent.Parent.Sizing)
local Display = require(script.Parent.Display)
local BubbleItemFrame = require(script.Parent.Bubble.BubbleItemFrame)
local MessageBubbleItem = require(script.Parent.Bubble.MessageBubbleItem)
local DiscussionItemFrame = require(script.Parent.Discussion.DiscussionItemFrame)
local MessageDiscussionItem = require(script.Parent.Discussion.MessageDiscussionItem)
local InlineItemFrame = require(script.Parent.Inline.InlineItemFrame)
local MessageInlineItem = require(script.Parent.Inline.MessageInlineItem)
local SystemInlineItem = require(script.Parent.Inline.SystemInlineItem)
local HeaderItem = require(script.Parent.HeaderItem)
local SystemItem = require(script.Parent.SystemItem)
local TimestampItem = require(script.Parent.TimestampItem)
local groupMessages = require(script.Parent.groupMessages)
local isScrollInput = require(script.Parent.isScrollInput)

require(script.Parent.MessageRenderedContext)

local projectMessageEnvelope = require(script.Parent.projectMessageEnvelope)
local useKeepEndOnResize = require(script.Parent.useKeepEndOnResize)
local useMessageListLayout = require(script.Parent.useMessageListLayout)
local usePropSignal = require(ChatUIPrimitives.Hooks.usePropSignal)
local FFlagExpChatMessageListScrollParity = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FFlagExpChatMessageListInlineMetrics = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local FIntExpChatMessageListOverscanRows = require(ChatUIPrimitives.Flags.FIntExpChatMessageListOverscanRows)

require(script.Parent.Parent.Types)

local u143 = ViewRecycler.ChatPreset.create()
local u144 = {viewportFraction = 1}

local function getRowKey(a1) -- Line: 84
    return a1.id
end

local u146 = {hideWhilePending = true, readiness = ViewRecycler.RecyclableViewReadiness.ReadyOnCommit}

local function createItemView(a1, a2) -- Line: 105; upvalues: ViewRecycler (val), React (val), u146 (val)
    return (ViewRecycler.createRecyclableView(
        function(a1_2) -- Line: 109; upvalues: React (upval), a2 (val), a1 (val)
            return React.createElement(
                a2,
                {},
                {
                    Item = React.createElement(
                        a1,
                        {itemSignal = a1_2.itemSignal}
                    ),
                }
            )
        end,
        u146
    ))
end

local function HeaderFrame(a1) -- Line: 119; upvalues: React (val); types: a1: table
    return React.createElement(React.Fragment, nil, a1.children)
end

local u151 = {kind = "header", id = "$header"}
local u152 = {kind = "endSpacer", id = "$endSpacer"}
local Component = HeaderItem.Component
local v1 = ViewRecycler.createRecyclableView(
    function(a1) -- Line: 109; upvalues: React (val), HeaderFrame (val), Component (val)
        return React.createElement(
            HeaderFrame,
            {},
            {
                Item = React.createElement(
                    Component,
                    {itemSignal = a1.itemSignal}
                ),
            }
        )
    end,
    u146
)
local v2 = ViewRecycler.createRecyclableView(
    function() -- Line: 131; upvalues: React (val), Foundation (val)
        return React.createElement(
            Foundation.View,
            {tag = "size-full-200", testId = "message-list-end-spacer"}
        )
    end,
    u146
)
local u164 = {}
local v3 = {
    message = ViewRecycler.createRecyclableView(
        function(a1) -- Line: 109; upvalues: React (val), InlineItemFrame (val), MessageInlineItem (val)
            return React.createElement(
                InlineItemFrame,
                {},
                {
                    Item = React.createElement(
                        MessageInlineItem,
                        {itemSignal = a1.itemSignal}
                    ),
                }
            )
        end,
        u146
    ),
    timestamp = ViewRecycler.createRecyclableView(
        function(a1) -- Line: 109; upvalues: React (val), InlineItemFrame (val), TimestampItem (val)
            return React.createElement(
                InlineItemFrame,
                {},
                {
                    Item = React.createElement(
                        TimestampItem,
                        {itemSignal = a1.itemSignal}
                    ),
                }
            )
        end,
        u146
    ),
}
local u175 = if not FFlagExpChatMessageListInlineMetrics then SystemItem else SystemInlineItem
v3.system = ViewRecycler.createRecyclableView(
    function(a1) -- Line: 109; upvalues: React (val), InlineItemFrame (val), u175 (val)
        return React.createElement(
            InlineItemFrame,
            {},
            {
                Item = React.createElement(
                    u175,
                    {itemSignal = a1.itemSignal}
                ),
            }
        )
    end,
    u146
)
v3.header = v1
u164.inline = v3
u164.bubble = {
    message = ViewRecycler.createRecyclableView(
        function(a1) -- Line: 109; upvalues: React (val), BubbleItemFrame (val), MessageBubbleItem (val)
            return React.createElement(
                BubbleItemFrame,
                {},
                {
                    Item = React.createElement(
                        MessageBubbleItem,
                        {itemSignal = a1.itemSignal}
                    ),
                }
            )
        end,
        u146
    ),
    timestamp = ViewRecycler.createRecyclableView(
        function(a1) -- Line: 109; upvalues: React (val), BubbleItemFrame (val), TimestampItem (val)
            return React.createElement(
                BubbleItemFrame,
                {},
                {
                    Item = React.createElement(
                        TimestampItem,
                        {itemSignal = a1.itemSignal}
                    ),
                }
            )
        end,
        u146
    ),
    system = ViewRecycler.createRecyclableView(
        function(a1) -- Line: 109; upvalues: React (val), BubbleItemFrame (val), SystemItem (val)
            return React.createElement(
                BubbleItemFrame,
                {},
                {
                    Item = React.createElement(
                        SystemItem,
                        {itemSignal = a1.itemSignal}
                    ),
                }
            )
        end,
        u146
    ),
    header = v1,
    endSpacer = v2,
}
u164.discussion = {
    message = ViewRecycler.createRecyclableView(
        function(a1) -- Line: 109; upvalues: React (val), DiscussionItemFrame (val), MessageDiscussionItem (val)
            return React.createElement(
                DiscussionItemFrame,
                {},
                {
                    Item = React.createElement(
                        MessageDiscussionItem,
                        {itemSignal = a1.itemSignal}
                    ),
                }
            )
        end,
        u146
    ),
    system = ViewRecycler.createRecyclableView(
        function(a1) -- Line: 109; upvalues: React (val), DiscussionItemFrame (val), SystemItem (val)
            return React.createElement(
                DiscussionItemFrame,
                {},
                {
                    Item = React.createElement(
                        SystemItem,
                        {itemSignal = a1.itemSignal}
                    ),
                }
            )
        end,
        u146
    ),
    header = v1,
    endSpacer = v2,
}

return function(a1)
    -- Line: 167
    -- upvalues: React (val), Signals (val), projectMessageEnvelope (val), usePropSignal (val)
    -- upvalues: FFlagExpChatMessageListInlineMetrics (val), Display (val), groupMessages (val), SignalsReact (val)
    -- upvalues: u164 (val), Sizing (val), useMessageListLayout (val), isScrollInput (val), u151 (val), u152 (val)
    -- upvalues: getRowKey (val), FFlagExpChatMessageListScrollParity (val), useKeepEndOnResize (val), u143 (val)
    -- upvalues: ViewRecycler (val), FIntExpChatMessageListOverscanRows (val), u144 (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.getMessageEnvelopes}
    local u6 = useMemo(
        function() -- Line: 168; upvalues: Signals (upval), a1 (val), projectMessageEnvelope (upval)
            local u0 = {}
            return (Signals.createComputed(function(a1_2)
                -- Line: 170
                -- upvalues: a1 (upval), u0 (ref), projectMessageEnvelope (upval)
                local rendered, v1
                local v2 = {}
                local v3 = {}

                for i, j in a1.getMessageEnvelopes(a1_2) do
                    v1 = u0[j.stableId]
                    rendered = if v1 == nil then
                        projectMessageEnvelope(j)
                    else
                        if v1.source ~= j then projectMessageEnvelope(j) else v1.rendered
                    v2[j.stableId] = {source = j, rendered = rendered}

                    table.insert(v3, rendered)
                end

                u0 = v2

                return v3
            end))
        end,
        v1
    )
    local u9 = usePropSignal(a1.maxGroupSize)
    local u12 = usePropSignal(a1.maxGroupGapMs)
    local u15 = usePropSignal(a1.groupingEnabled)
    local displayMode = if not FFlagExpChatMessageListInlineMetrics then
        a1.displayMode
    else
        Display.getMode(a1.display, a1.displayMode)
    local u25 = displayMode ~= "discussion"
    local v2 = {u6, u9, u12, u15, u25}
    local u48 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 203
                -- upvalues: Signals (upval), u6 (val), u15 (val), groupMessages (upval), u9 (val), u12 (val), u25 (val)
                local u0 = {}
                return (Signals.createComputed(function(a1)
                    -- Line: 205
                    -- upvalues: u6 (upval), u15 (upval), groupMessages (upval), u0 (ref), u9 (upval), u12 (upval)
                    -- upvalues: u25 (upval)
                    local v1
                    local v2 = u6(a1)
                    u0 = if (u15(a1)) ~= false then
                        groupMessages.groupMessages(
                            v2,
                            u9(a1),
                            u12(a1),
                            u0,
                            {shouldInsertTimestampRows = u25}
                        )
                    else
                        groupMessages.ungroupedRows(v2, u0)

                    return v1
                end))
            end,
            v2
        ))
    )
    local v3 = {displayMode}
    local u55 = React.useCallback(
        function(a1) -- Line: 228; upvalues: displayMode (val), u164 (upval)
            local v1

            if (if displayMode == "inline" then
                u164[displayMode]
            else
                if displayMode == "bubble" then
                    u164[displayMode]
                else
                    if displayMode ~= "discussion" then nil else u164[displayMode])
                == nil then
                error("Invalid display mode: " .. tostring(displayMode))
            end

            local v2 = v1[a1.kind]

            if v2 == nil then
                error("Invalid row kind: " .. a1.kind)
            end

            return v2
        end,
        v3
    )
    local v4 = Sizing.useMeasured()
    v3 = Sizing.useResolvedSizing(if not v4 then "regular" else v4.density, if not v4 then 1 else v4.widthUnits)
    local u80 = useMessageListLayout(if displayMode ~= "discussion" then nil else v3.discussion.estimatedRowHeight)
    local scrollBarThickness = v3.list.scrollBarThickness
    local scrollBarInset = v3.list.scrollBarInset
    local scrollBarColor = v3.list.scrollBarColor
    local onUserScrollInput = a1.onUserScrollInput
    local v5 = {scrollBarThickness, onUserScrollInput, scrollBarInset, scrollBarColor}
    local u102 = React.useMemo(
        function()
            -- Line: 257
            -- upvalues: scrollBarThickness (val), scrollBarInset (val), scrollBarColor (val), onUserScrollInput (val)
            -- upvalues: React (upval), isScrollInput (upval)
            local v1 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = scrollBarThickness,
                VerticalScrollBarInset = scrollBarInset,
                ScrollBarImageColor3 = scrollBarColor,
            }

            if onUserScrollInput ~= nil then
                local u5 = onUserScrollInput

                v1[React.Event.InputBegan] = function(a1, a2)
                    -- Line: 268
                    -- upvalues: isScrollInput (upval), u5 (val)
                    -- types: a1: userdata, a2: userdata
                    if isScrollInput(a2, false) then
                        u5()
                    end
                end

                v1[React.Event.InputChanged] = function(a1, a2)
                    -- Line: 273
                    -- upvalues: isScrollInput (upval), u5 (val)
                    -- types: a1: userdata, a2: userdata
                    if isScrollInput(a2, true) then
                        u5()
                    end
                end
            end

            return v1
        end,
        v5
    )
    local u105 = a1.header ~= nil
    local u110 = true

    if displayMode ~= "bubble" then
        u110 = displayMode == "discussion"
    end

    local v6 = {u48, u105, u110}
    local u126 = React.useMemo(
        function()
            -- Line: 284
            -- upvalues: u48 (val), u105 (val), u110 (val), u151 (upval), u152 (upval), getRowKey (upval)
            local v1 = u48

            if u105 or u110 then
                v1 = table.clone(u48)
            end

            if u105 then
                table.insert(v1, 1, u151)
            end

            if u110 then
                table.insert(v1, u152)
            end

            return {items = v1, getItemKey = getRowKey}
        end,
        v6
    )
    local u130 = React.useRef(nil)
    local u134, u135 = React.useState(nil)
    local u141 = React.useRef(a1.initialScrollPosition)

    if FFlagExpChatMessageListScrollParity then
        useKeepEndOnResize(u134, u130)
    end

    local onNearOldestMessage = a1.onNearOldestMessage
    local onNearNewestMessage = a1.onNearNewestMessage
    local v7 = {u126, u80, u55, u102, onNearOldestMessage, onNearNewestMessage}
    local v8 = React.useMemo(
        function()
            -- Line: 313
            -- upvalues: u143 (upval), u141 (val), ViewRecycler (upval), u130 (val), u135 (val), u102 (val), u126 (val)
            -- upvalues: u80 (val), u55 (val), FIntExpChatMessageListOverscanRows (upval), onNearOldestMessage (val)
            -- upvalues: u144 (upval), onNearNewestMessage (val)
            local v1 = table.clone(u143)

            if u141.current == "start" then
                v1.initialScrollAlignment = ViewRecycler.ScrollAlignment.Start
            end

            v1.listRef = u130
            v1.scrollingFrameRef = u135
            v1.scrollingFrameProps = u102
            v1.data = u126
            v1.layout = u80
            v1.axis = ViewRecycler.Axis.Y
            v1.itemType = u55
            v1.overscan = FIntExpChatMessageListOverscanRows

            if onNearOldestMessage ~= nil then
                v1.onStartReached = onNearOldestMessage
                v1.startReachedThreshold = u144
            end

            if onNearNewestMessage ~= nil then
                v1.onEndReached = onNearNewestMessage
                v1.endReachedThreshold = u144
            end

            return v1
        end,
        v7
    )
    local u180 = React.useRef(false)
    local v9 = {u134}

    React.useEffect(
        function() -- Line: 341; upvalues: u130 (val), u180 (val), u141 (val)
            local current = u130.current

            if not u180.current and current ~= nil then
                u180.current = true

                if u141.current ~= "start" then
                    return
                end

                current.scrollToStart()
            end
        end,
        v9
    )

    local onCanvasPositionChanged = a1.onCanvasPositionChanged
    local v10 = {u134, onCanvasPositionChanged}

    React.useEffect(
        function() -- Line: 356; upvalues: u134 (val), onCanvasPositionChanged (val)
            if u134 ~= nil and onCanvasPositionChanged ~= nil then
                local u2 = u134
                local u3 = onCanvasPositionChanged

                u3(u2.CanvasPosition)

                local u15 = (u2:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                    -- Line: 362
                    -- upvalues: u3 (val), u2 (val)
                    u3(u2.CanvasPosition)
                end)

                return function() -- Line: 367; upvalues: u15 (val)
                    u15:Disconnect()
                end
            end

            return nil
        end,
        v10
    )

    return {sizing = v3, isMeasured = v4 ~= nil, listProps = v8}
end