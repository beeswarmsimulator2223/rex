-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatInputBar
-- Decompile time: 88.21 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")
local SocialLibraries = require(AppChat.SocialLibraries)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local Text = require(Parent.AppCommonLib).Text
local UIBlox = require(Parent.UIBlox)
local BuilderIcons = require(Parent.BuilderIcons)
local useStyle = UIBlox.Core.Style.useStyle
local isKeyCodePressed = require(AppChat.Components.ChatConversation.Utils.isKeyCodePressed)
local default = (require(Parent.LoggingProtocol)).default
local Cryo = require(Parent.Cryo)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = (require(Parent.FocusNavigationUtils)).FocusNavigationEventNameEnum
local CallbackInputBox = SocialLibraries.Components.CallbackInputBox
local ChatInputBoxDisabled = require(script.Parent.ChatInputBoxDisabled)
local isMessageValid = require(script.Parent.isMessageValid)
local MessageCharacterLimit = require(script.Parent.MessageCharacterLimit)
local useKeystrokeCollection = require(script.Parent.Hooks.useKeystrokeCollection)
local useInputConnections = require(script.Parent.Hooks.useInputConnections)
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local useIsSpatial = require(Parent.Responsive).useIsSpatial
local SendButtonClickActionResult = require(AppChat.Analytics.Enums.SendButtonClickActionResult)

require(AppChat.types)

local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local useChatWideModeFocus = require(AppChat.Contexts.ChatWideModeFocus.useChatWideModeFocus)
local u112 = {
    initialInputText = "",
    placeholderText = "Write a message",
    inputBarDisabledText = "Chat Disabled",
    LayoutOrder = 0,
    maxKeystrokeDataLength = 200,
    isDisabled = false,
    textChangedFallback = false,
    moreMenuEnabled = false,
    userInputService = UserInputService,
}

function u112.onDisabledInputBarActivated() -- Line: 66
end

u112.maxCharacterLength = MessageCharacterLimit

function u112.onHeightChanged(a1) -- Line: 71
end

function u112.onPositionChanged(a1) -- Line: 72; types: a1: userdata
end

function u112.onFocusLost() -- Line: 73
end

function u112.onSendBtnClicked(a1) -- Line: 76
end

function u112.onSendChat(a1) -- Line: 77
end

function u112.onTextChanged(a1) -- Line: 78
end

u112.eventLoggingFunc = default.logRobloxTelemetryEvent

local function heightOfNLines(a1, a2, a3, a4)
    -- Line: 88
    -- upvalues: GetTextSize (val)
    -- types: a1: number, a4: number?
    return GetTextSize(string.rep("A\n", a1 - 1), a3, a2, Vector2.new(a4 or 10000, 10000)).Y
end

return React.memo(function(a1)
    -- Line: 92
    -- upvalues: Cryo (val), u112 (val), React (val), ReactFocusNavigation (val), FocusNavigationEventNameEnum (val)
    -- upvalues: UserInputService (val), useChatPagePadding (val), FFlagAppChatConsoleFocusFixes (val)
    -- upvalues: useChatWideModeFocus (val), Foundation (val), useStyle (val), GetTextSize (val)
    -- upvalues: useKeystrokeCollection (val), isMessageValid (val), Text (val), SendButtonClickActionResult (val)
    -- upvalues: isKeyCodePressed (val), useInputConnections (val), useIsSpatial (val), ChatInputBoxDisabled (val)
    -- upvalues: CallbackInputBox (val), BuilderIcons (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u112, a1)
    local u10, u11 = React.useState(0)
    local v1, u16 = React.useState(0)
    local v2, u21 = React.useState(false)
    local inputBoxRef = React.useRef(nil)

    if u6.inputBoxRef then
        inputBoxRef = u6.inputBoxRef
    end

    local inputBarRef = React.useRef(nil)
    local u35 = React.useRef(nil)

    if u6.inputBarRef then
        inputBarRef = u6.inputBarRef
    end

    local u42 = React.useRef(Enum.KeyCode.None)
    local v3 = ReactFocusNavigation.useEventHandler(
        FocusNavigationEventNameEnum.NavigateBack,
        function(a1) -- Line: 111; upvalues: u42 (val)
            if a1.eventData and u42.current == a1.eventData.KeyCode then
                a1:cancel()

                u42.current = Enum.KeyCode.None
            end
        end,
        "Bubble",
        inputBarRef
    )
    local u57 = React.useRef(u6.initialInputText or "")
    local u61 = React.useRef(false)
    local u70 = React.useRef(u6.textChangedFallback or not UserInputService.KeyboardEnabled)
    local v4, u80 = React.useBinding(u57.current ~= "")

    useChatPagePadding()

    local v5 = if not FFlagAppChatConsoleFocusFixes then nil else useChatWideModeFocus()
    local u90 = Foundation.Hooks.useTokens()
    local v6 = useStyle()
    local Font = u90.Typography.BodyLarge.Font
    local u101 = v6.Font.BaseSize * v6.Font.Body.RelativeSize
    local v7 = {Font, u101, u10}
    local u114 = React.useMemo(
        function() -- Line: 133; upvalues: Font (val), u101 (val), u10 (val), GetTextSize (upval)
            return GetTextSize(string.rep("A\n", 3), u101, Font, Vector2.new(u10 or 10000, 10000)).Y
        end,
        v7
    )
    local v8 = {Font, u101}
    local v9 = React.useMemo(
        function() -- Line: 136; upvalues: Font (val), u101 (val), GetTextSize (upval)
            return GetTextSize(string.rep("A\n", 0), u101, Font, Vector2.new(10000, 10000)).Y
        end,
        v8
    )
    local u129 = useKeystrokeCollection({
        eventLoggingFunc = u6.eventLoggingFunc,
        maxKeystrokeDataLength = u6.maxKeystrokeDataLength,
    })
    local useCallback = React.useCallback
    local v10 = {u6.maxCharacterLength}
    local u137 = useCallback(
        function() -- Line: 145; upvalues: u57 (val), isMessageValid (upval), u6 (val)
            return u57.current and isMessageValid(u57.current, u6.maxCharacterLength)
        end,
        v10
    )
    local u142 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    local useCallback_2 = React.useCallback
    local v11 = {
        u137,
        u6.onSendChat,
        u6.onSendBtnClicked,
        u129.sendKeystrokeEventOnSend,
        u142,
    }
    local u165 = useCallback_2(
        function()
            -- Line: 151
            -- upvalues: u57 (val), inputBoxRef (ref), Text (upval), SendButtonClickActionResult (upval), u137 (val)
            -- upvalues: isMessageValid (upval), u6 (val), u142 (val), u35 (val), inputBarRef (ref), u80 (val)
            -- upvalues: u129 (val)
            local WillSend
            local current = u57.current

            if inputBoxRef.current then
                current = inputBoxRef.current.Text or ""
            end

            local v1 = Text.Trim(current)
            local None = SendButtonClickActionResult.None

            if not u137() or not isMessageValid(v1, u6.maxCharacterLength) then
                WillSend = if u137() then
                    SendButtonClickActionResult.MessageInvalid
                else
                    SendButtonClickActionResult.ButtonInactive
            else
                if inputBoxRef.current then
                    inputBoxRef.current.Text = ""
                end

                if u142 and (u142.focusedGuiObject:getValue()) == u35.current then
                    u142:focusGuiObject(inputBarRef.current, false)
                end

                u57.current = ""
                u80(false)

                if v1 ~= "/shrug" then
                    u6.onSendChat(v1)
                else
                    u6.onSendChat("¯\\_(ツ)_/¯")
                end

                WillSend = SendButtonClickActionResult.WillSend
                local messageListRef = u6.messageListRef
                    and u6.messageListRef.current and u6.messageListRef.current._listRef

                if messageListRef then
                    messageListRef:scrollToOffset({offset = 0})
                end
            end

            u6.onSendBtnClicked(WillSend)
            u129.sendKeystrokeEventOnSend()
        end,
        v11
    )
    local useCallback_3 = React.useCallback
    local v12 = {u129.recordKeystroke}
    local v13 = useCallback_3(
        function(a1, a2) -- Line: 214; upvalues: u129 (val), u70 (val)
            if u129
                and not u70.current
                and a1.UserInputType == Enum.UserInputType.Keyboard then
                u129.recordKeystroke(false, a1.KeyCode)
            end
        end,
        v12
    )
    local useCallback_4 = React.useCallback
    local v14 = {
        u6.userInputService,
        u129.recordKeystroke,
        u129.sendKeystrokeEventOnSend,
        u165,
    }
    v12 = useInputConnections({
        userInputService = u6.userInputService,
        onInputBegan = useCallback_4(
            function(a1, a2)
                -- Line: 225
                -- upvalues: u129 (val), u70 (val), isKeyCodePressed (upval), u6 (val), u165 (val)
                if u129
                    and not u70.current
                    and a1.UserInputType == Enum.UserInputType.Keyboard then
                    u129.recordKeystroke(true, a1.KeyCode)
                end

                if isKeyCodePressed(
                        {a1},
                        Enum.KeyCode.Return,
                        Enum.KeyCode.KeypadEnter
                    )
                    and not isKeyCodePressed(u6.userInputService:GetKeysPressed(), Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift) then
                    u165()
                end
            end,
            v14
        ),
        onInputEnded = v13,
        onFocusLost = u6.onFocusLost,
    })
    local useCallback_5 = React.useCallback
    local v15 = {u90, u114, u6.onHeightChanged, Font, u101}
    local u197 = useCallback_5(
        function(a1, a2)
            -- Line: 260
            -- upvalues: GetTextSize (upval), u101 (val), u90 (val), u114 (val), u6 (val)
            -- types: a1: string, a2: number
            local v1 = u101
                + math.min((GetTextSize(a1, u101, u90.Typography.BodyLarge.Font, (Vector2.new(a2, 10000)))).Y, u114)

            if u6.onHeightChanged then
                u6.onHeightChanged(v1)
            end

            return v1
        end,
        v15
    )
    local useCallback_6 = React.useCallback
    local v16 = {u129.recordTextChange, u197, u6.onTextChanged, u10}
    local v17 = useCallback_6(
        function(a1)
            -- Line: 275
            -- upvalues: u61 (val), u57 (val), u80 (val), u21 (val), u137 (val), u129 (val), u70 (val), u197 (val)
            -- upvalues: u10 (val), u16 (val), u6 (val)
            -- types: a1: string
            if not u61.current then
                return
            end

            u57.current = a1
            u80(a1 ~= "")
            u21(u137())

            if u129 and u70.current then
                u129.recordTextChange(a1)
            end

            u16((u197(a1, u10)))

            if u6.onTextChanged then
                u6.onTextChanged(a1)
            end
        end,
        v16
    )
    local v18 = {u197}
    v15 = React.useCallback(
        function(a1) -- Line: 298; upvalues: u197 (val), u57 (val), u11 (val), u16 (val)
            local v1 = u197(u57.current, a1.AbsoluteSize.X)
            u11(a1.AbsoluteSize.X)
            u16(v1)
        end,
        v18
    )
    v16 = React.useCallback(
        function() -- Line: 304; upvalues: inputBoxRef (ref)
            if inputBoxRef.current then
                inputBoxRef.current:CaptureFocus()
            end
        end,
        {}
    )
    local useEffect = React.useEffect
    local v19 = {u6.onHeightChanged}

    useEffect(
        function() -- Line: 310; upvalues: u61 (val), u6 (val)
            u61.current = true
            return function() -- Line: 312; upvalues: u61 (upval), u6 (upval)
                u61.current = false

                if u6.onHeightChanged then
                    u6.onHeightChanged(0)
                end
            end
        end,
        v19
    )

    React.useEffect(
        function() -- Line: 321; upvalues: inputBoxRef (ref), u42 (val)
            local u14 = nil

            if inputBoxRef and inputBoxRef.current then
                inputBoxRef.current.Selectable = false
                u14 = inputBoxRef.current.FocusLost:Connect(function(a1, a2)
                    -- Line: 326
                    -- upvalues: u42 (upval)
                    -- types: a1: boolean, a2: userdata?
                    u42.current = if not a2 then Enum.KeyCode.None else a2.KeyCode
                end)
            end

            return function() -- Line: 333; upvalues: u14 (ref)
                if u14 then
                    u14:Disconnect()
                end
            end
        end,
        {}
    )

    local moreMenuEnabled = u6.moreMenuEnabled
    local v20 = useIsSpatial()
    local v21 = u101 + v9
    local isDisabled = u6.isDisabled
    local createElement = React.createElement
    local View = Foundation.View
    local v22 = {tag = {["padding-x-xlarge"] = not moreMenuEnabled, fill = moreMenuEnabled}}
    v22.Size = UDim2.new(if not moreMenuEnabled then 1 else 0, 0, 0, if v1 == 0 then u197(u57.current, u10) else v1)
    v22.LayoutOrder = u6.LayoutOrder
    v22.onAbsolutePositionChanged = u6.onPositionChanged
    local v23 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v24 = {
        LayoutOrder = 1,
        tag = {
            ["row size-full"] = true,
            ["stroke-emphasis stroke-thick"] = not isDisabled,
            ["stroke-alert"] = isDisabled,
        },
        onActivated = v16,
        ref = v3,
        cornerRadius = UDim.new(0, v21 / 2),
    }
    local v25 = {Selectable = true, NextSelectionRight = u35}
    v25.NextSelectionLeft = if not FFlagAppChatConsoleFocusFixes then
        nil
    else
        if not v5 then nil else v5.conversationListRef
    v24.selection = v25
    v24.cursor = {offset = 0, radius = UDim.new(0, v21 / 2)}
    v25 = {}
    local createElement_3 = React.createElement
    local View_3 = Foundation.View
    local v26 = {
        tag = "size-0-full fill padding-left-large",
        LayoutOrder = 1,
        padding = {top = UDim.new(0, u101 / 2), bottom = UDim.new(0, u101 / 2)},
    }
    local v27 = {}
    local v28 = if not isDisabled then
        React.createElement(
            CallbackInputBox,
            {
                initialInputText = u6.initialInputText,
                inputTextFont = Font,
                inputTextColor3 = v6.Theme.TextEmphasis.Color,
                inputTextSize = u101,
                inputTextXAlignment = Enum.TextXAlignment.Left,
                inputTextYAlignment = Enum.TextYAlignment.Center,
                placeholderText = u6.placeholderText,
                placeholderTextColor3 = v6.Theme.TextMuted.Color,
                placeholderTextTransparency = v6.Theme.TextMuted.Transparency,
                clipsDescendants = false,
                multiLine = not v20,
                manualFocusRelease = true,
                textWrapped = true,
                focusChangedCallback = v12.focusChanged,
                clearButtonDisabled = true,
                clearButtonSize = 0,
                textChangedCallback = v17,
                [React.Change.AbsoluteSize] = v15,
                ["inputBoxRef"] = inputBoxRef,
                ["returnPressedFromOnScreenKeyboardCallback"] = if not v20 then nil else u165,
            }
        )
    else
        React.createElement(
            ChatInputBoxDisabled,
            {
                bodyText = u6.inputBarDisabledText,
                font = Font,
                contentSize = u101,
                endTimestamp = u6.disabledEndTimestampDisplay,
                onActivated = u6.onDisabledInputBarActivated,
            }
        )
    v27.inputBox = v28
    v25.inputBoxWrapper = createElement_3(View_3, v26, v27)
    v25.sendButtonColumn = React.createElement(
        Foundation.View,
        {tag = "col size-0-full auto-x align-y-bottom", LayoutOrder = 2, Visible = v4},
        {
            sendButtonWrapper = React.createElement(
                Foundation.View,
                {tag = "col flex-around padding-small", Size = UDim2.new(0, v21, 0, v21)},
                {
                    sendButton = React.createElement(
                        Foundation.View,
                        {
                            tag = {
                                ["col radius-circle flex-around"] = true,
                                ["bg-action-emphasis"] = v2,
                                ["bg-action-standard"] = not v2,
                            },
                            Size = UDim2.new(0, v21 - u90.Padding.Small, 0, v21 - u90.Padding.Small),
                            isDisabled = not v2,
                            onActivated = u165,
                            selection = {Selectable = true, NextSelectionLeft = inputBarRef},
                            cursor = {
                                radius = UDim.new(0, v21 / 2),
                                offset = u90.Padding.Small / 2,
                            },
                            ref = u35,
                        },
                        {
                            sendButtonIcon = React.createElement(
                                Foundation.Icon,
                                {
                                    style = u90.Color.ActionEmphasis.Foreground,
                                    size = Foundation.Enums.IconSize.Small,
                                    name = BuilderIcons.Icon.ArrowLargeUp,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
    v23.inputBar = createElement_2(View_2, v24, v25)

    return (createElement(View, v22, v23))
end)