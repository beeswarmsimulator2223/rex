-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.MessageLayoutContainer
-- Decompile time: 7.84 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local useMessagePool = require(script.Parent.useMessagePool)
local useMessagesMap = require(script.Parent.useMessagesMap)
local BottomLockedScrollView = require(script.Parent.BottomLockedScrollView)
local TextLineEntry = require(script.Parent.TextLineEntry)
local BubbleEntry = require(script.Parent.BubbleEntry)

require(ChatUIPrimitives.Types)

local FFlagExpChatLatestUsernameWithoutRender = require(ChatUIPrimitives.Flags.FFlagExpChatLatestUsernameWithoutRender)
local FFlagExpChatTCWMessageRowsSubscription = require(ChatUIPrimitives.Flags.FFlagExpChatTCWMessageRowsSubscription)

local function createSlotElementFactory(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 40
    -- upvalues: React (val)
    -- types: a3: userdata?, a4: boolean?, a6: boolean?, a8: function?
    return function(a1_2)
        -- Line: 50
        -- upvalues: React (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val), a8 (val)
        return React.createElement(
            a1,
            {
                getMessageId = a1_2.getMessageId,
                getLayoutOrder = a1_2.getLayoutOrder,
                getMessagesMap = a2,
                fontFace = a3,
                selectableRows = a4,
                selectionCursor = a5,
                isTranslationSettingEnabled = a6,
                getLatestMessageId = a7,
                reportLatestUsername = a8,
            }
        )
    end
end

local u57 = Signals.createSignal({})
local u58 = {}
u58.left = UDim.new(0, 8)
u58.right = UDim.new(0, 8)

local function MessageRows(a1) -- Line: 98; upvalues: SignalsReact (val), React (val); types: a1: table
    local u4 = SignalsReact.useSignalState(a1.getChildComponents)
    return React.createElement(
        React.Fragment,
        nil,
        (React.useMemo(
            function() -- Line: 101; upvalues: u4 (val), React (upval)
                local v1 = table.clone(u4)
                v1["$layout"] = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 2),
                    }
                )

                return v1
            end,
            {u4}
        ))
    )
end

return React.memo(function(a1)
    -- Line: 113
    -- upvalues: u57 (val), React (val), Signals (val), FFlagExpChatLatestUsernameWithoutRender (val)
    -- upvalues: useMessagesMap (val), BubbleEntry (val), TextLineEntry (val), useMessagePool (val)
    -- upvalues: FFlagExpChatTCWMessageRowsSubscription (val), MessageRows (val), Foundation (val)
    -- upvalues: BottomLockedScrollView (val), u58 (val), SignalsReact (val)
    -- types: a1: table
    local messagesSignal = a1.messagesSignal

    if not messagesSignal then
        messagesSignal = u57
    end

    local v1 = {messagesSignal}
    local u9 = React.useMemo(
        function() -- Line: 117; upvalues: Signals (upval), messagesSignal (val)
            return Signals.createComputed(function(a1) -- Line: 118; upvalues: messagesSignal (upval)
                local v1 = {}

                for i, j in (messagesSignal(a1)) do
                    v1[#v1 + 1] = j.messageId
                end

                return v1
            end)
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v2 = {u9, a1.selectableRows}
    local u17 = useMemo_2(
        function() -- Line: 132; upvalues: a1 (val), Signals (upval), u9 (val)
            if not a1.selectableRows then
                return nil
            end

            return Signals.createComputed(function(a1) -- Line: 136; upvalues: u9 (upval)
                local v1 = u9(a1)
                return v1[#v1]
            end)
        end,
        v2
    )

    if FFlagExpChatLatestUsernameWithoutRender then
        local onLatestUsernameChanged = a1.onLatestUsernameChanged
        local v3 = {u17, onLatestUsernameChanged}

        React.useEffect(
            function() -- Line: 147; upvalues: u17 (val), onLatestUsernameChanged (val), Signals (upval)
                if u17 ~= nil and onLatestUsernameChanged ~= nil then
                    return Signals.createEffect(function(a1)
                        -- Line: 151
                        -- upvalues: u17 (upval), onLatestUsernameChanged (upval)
                        if u17(a1) == nil then
                            onLatestUsernameChanged(nil)
                        end
                    end)
                end

                return nil
            end,
            v3
        )
    end

    local u30 = useMessagesMap(messagesSignal)
    local u34 = if a1.layoutStyle ~= "bubble" then TextLineEntry else BubbleEntry
    local useMemo_3 = React.useMemo
    local v4 = {}
    local v5 = a1.fontFace or false
    local v6 = a1.selectableRows or false
    local v7 = a1.selectionCursor or false
    local v8 = a1.isTranslationSettingEnabled or false
    v4[1] = u34
    v4[2] = u30
    v4[3] = v5
    v4[4] = v6
    v4[5] = v7
    v4[6] = v8
    v4[7] = u17
    v4[8] = a1.onLatestUsernameChanged or false
    v4 = {
        messageIdsSignal = u9,
        createSlotElement = useMemo_3(
            function() -- Line: 168; upvalues: u34 (val), u30 (val), a1 (val), u17 (val), React (upval)
                local u0 = u34
                local u1 = u30
                local fontFace = a1.fontFace
                local selectableRows = a1.selectableRows
                local selectionCursor = a1.selectionCursor
                local isTranslationSettingEnabled = a1.isTranslationSettingEnabled
                local u10 = u17
                local onLatestUsernameChanged = a1.onLatestUsernameChanged

                return function(a1)
                    -- Line: 50
                    -- upvalues: React (upval), u0 (val), u1 (val), fontFace (val), selectableRows (val)
                    -- upvalues: selectionCursor (val), isTranslationSettingEnabled (val), u10 (val)
                    -- upvalues: onLatestUsernameChanged (val)
                    return React.createElement(
                        u0,
                        {
                            getMessageId = a1.getMessageId,
                            getLayoutOrder = a1.getLayoutOrder,
                            getMessagesMap = u1,
                            fontFace = fontFace,
                            selectableRows = selectableRows,
                            selectionCursor = selectionCursor,
                            isTranslationSettingEnabled = isTranslationSettingEnabled,
                            getLatestMessageId = u10,
                            reportLatestUsername = onLatestUsernameChanged,
                        }
                    )
                end
            end,
            v4
        ),
    }
    local u62 = useMessagePool(v4)

    if FFlagExpChatTCWMessageRowsSubscription then
        local v9 = {u62}
        v4 = React.useMemo(
            function() -- Line: 200; upvalues: React (upval), MessageRows (upval), u62 (val)
                return {
                    rows = React.createElement(
                        MessageRows,
                        {getChildComponents = u62}
                    ),
                }
            end,
            v9
        )
        local createElement = React.createElement
        local View = Foundation.View
        v5 = {tag = "fill padding-y-xsmall"}
        local Size = a1.Size or UDim2.fromScale(1, 1)
        v5.Size = Size
        v6 = {}
        local createElement_2 = React.createElement
        local v10 = {Size = UDim2.fromScale(1, 1)}
        local contentPadding = a1.contentPadding or u58
        v10.contentPadding = contentPadding
        v10.children = v4
        v10.onScroll = a1.onScroll
        v10.selectableRows = a1.selectableRows
        v6.scrollView = createElement_2(BottomLockedScrollView, v10)

        return createElement(View, v5, v6)
    end

    local u114 = SignalsReact.useSignalState(u62)
    v5 = {u114}
    local v11 = React.useMemo(
        function() -- Line: 228; upvalues: u114 (val), React (upval)
            local v1 = table.clone(u114)
            v1["$layout"] = React.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2)}
            )

            return v1
        end,
        v5
    )
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    v6 = {tag = "fill padding-y-xsmall"}
    local Size_2 = a1.Size or UDim2.fromScale(1, 1)
    v6.Size = Size_2
    v7 = {}
    local createElement_4 = React.createElement
    local v12 = {Size = UDim2.fromScale(1, 1)}
    local contentPadding_2 = a1.contentPadding or u58
    v12.contentPadding = contentPadding_2
    v12.children = v11
    v12.onScroll = a1.onScroll
    v12.selectableRows = a1.selectableRows
    v7.scrollView = createElement_4(BottomLockedScrollView, v12)

    return createElement_3(View_2, v6, v7)
end)