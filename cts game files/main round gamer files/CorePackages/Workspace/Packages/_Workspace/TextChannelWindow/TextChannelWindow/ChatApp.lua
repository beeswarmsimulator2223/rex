-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.ChatApp
-- Decompile time: 34.29 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.Signals)

local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local TextChatWindowInputBarHost = require(script.Parent.TextChatWindowInputBarHost)
local ChatWindowTopBanner = require(script.Parent.ChatWindowTopBanner)
local MessageListArea = require(script.Parent.MessageListArea)

require(script.Parent.Message)

local themeFromBackgroundColor = require(script.Parent.themeFromBackgroundColor)
local useChatWindowEntryHandoff = require(script.Parent.useChatWindowEntryHandoff)
local SelectionInputs = require(script.Parent.FocusNavigation.SelectionInputs)
local FFlagExpChatExpressionTrayReducedMotion = ChatUIPrimitives.Flags.FFlagExpChatExpressionTrayReducedMotion
local u73 = game:DefineFastFlag("ExpChatTCWAllowKeyboardNav", false)
local FFlagExpChatTCWMemoizeChatWindowBody = require(script.Parent.Flags.FFlagExpChatTCWMemoizeChatWindowBody)
local FFlagExpChatMessageListInlineMetrics = ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local createNextOrder = ReactUtils.createNextOrder
local u108 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local u109 = {}

if not u73 then
    u109[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
else
    for i, j in SelectionInputs.Back do
        if j.EnumType == Enum.KeyCode then
            u109[j] = FocusNavigationEventNameEnum.NavigateBack
        end
    end
end

local u127 = {}
local u128 = {
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
}

local function ChatWindowBody(a1)
    -- Line: 106
    -- upvalues: createNextOrder (val), React (val), Foundation (val), u128 (val), MessageListArea (val)
    -- upvalues: FFlagExpChatMessageListInlineMetrics (val), TextChatWindowInputBarHost (val), ChatWindowTopBanner (val)
    local v1 = createNextOrder()
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {}
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v2.Size = Size
    v2.ref = a1.focusRootRef
    v2.selectionGroup = if not a1.focusNavEnabled then nil else u128

    return createElement(
        View,
        v2,
        {
            chatView = React.createElement(
                Foundation.View,
                {tag = "col fill size-full clip"},
                {
                    messageList = React.createElement(
                        Foundation.View,
                        {tag = "fill size-full-0", LayoutOrder = v1()},
                        {
                            content = React.createElement(
                                MessageListArea,
                                {
                                    channelState = a1.channelState,
                                    messagesSignal = a1.messagesSignal,
                                    fontFace = a1.fontFace,
                                    windowName = a1.windowName,
                                    selectableRows = a1.focusNavEnabled,
                                    selectionCursor = a1.selectionCursor,
                                    onLatestUsernameChanged = a1.onLatestUsernameChanged,
                                    showAvatars = if not FFlagExpChatMessageListInlineMetrics then nil else a1.showAvatars,
                                }
                            ),
                        }
                    ),
                    inputBar = React.createElement(
                        Foundation.View,
                        {tag = "size-full-0 auto-y padding-small", LayoutOrder = v1()},
                        {
                            host = React.createElement(
                                TextChatWindowInputBarHost,
                                {
                                    targetChannel = a1.targetChannel,
                                    canLocalUserChat = a1.canLocalUserChat,
                                    localUserId = a1.localUserId,
                                    fontFace = a1.fontFace,
                                    textBoxRef = a1.inputTextBoxRef,
                                    focusNavEnabled = a1.focusNavEnabled,
                                    selectionCursor = a1.selectionCursor,
                                    onExpressionTrayOpenChanged = a1.setExpressionTrayOpen,
                                }
                            ),
                        }
                    ),
                }
            ),
            topBanner = React.createElement(
                ChatWindowTopBanner,
                {
                    ZIndex = 2,
                    messagesSignal = a1.messagesSignal,
                    targetChannel = a1.targetChannel,
                    focusNavEnabled = a1.focusNavEnabled,
                    onOpenChanged = a1.setReportMenuOpen,
                }
            ),
        }
    )
end

local u153 = if not FFlagExpChatTCWMemoizeChatWindowBody then
    ChatWindowBody
else
    React.memo(ChatWindowBody)

local function ChatAppFocusNav(a1)
    -- Line: 167
    -- upvalues: React (val), Responsive (val), u73 (val), Foundation (val), GuiService (val)
    -- upvalues: ReactFocusNavigation (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: UserInputService (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u127 (val)
    -- upvalues: u109 (val), useChatWindowEntryHandoff (val), u153 (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local v1 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local v2 = if not u73 then v1 and a1.windowInstance ~= nil else a1.windowInstance ~= nil
    local v3 = Foundation.Hooks.useCursor(Foundation.Enums.CursorType.RoundedRect)
    local v4, v5 = React.useState(false)
    local v6, v7 = React.useState(false)
    local windowInstance = a1.windowInstance
    local v8 = {windowInstance}
    local u49 = React.useCallback(
        function() -- Line: 183; upvalues: GuiService (upval), windowInstance (val)
            GuiService.SelectedCoreObject = nil

            if windowInstance and windowInstance:IsDescendantOf(game) then
                GuiService.SelectedObject = windowInstance
            end
        end,
        v8
    )
    local v9 = ReactFocusNavigation.useFocusGuiObject()
    local v10 = {u49}
    v8 = React.useMemo(
        function()
            -- Line: 191
            -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), UserInputService (upval)
            -- upvalues: u49 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 194; upvalues: UserInputService (upval), u49 (upval)
                    if UserInputService:GetFocusedTextBox() ~= nil then
                        return
                    end

                    u49()
                    a1:cancel()
                end),
            }

            return v1
        end,
        v10
    )
    v10 = {
        isAutoFocusRoot = false,
        shouldRestoreFocus = false,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
    }
    v10.eventMap = if v4 then u127 else if not v6 then u109 else u127
    v10.eventHandlers = v8
    local v11 = useFocusRoot(v10)

    useChatWindowEntryHandoff({
        enabled = v2,
        windowInstance = a1.windowInstance,
        focusTargetRef = u4,
        setSelection = v9,
    })

    local u93 = React.useRef(nil)
    local v12 = {u4}
    local v13 = React.useCallback(
        function(a1) -- Line: 227; upvalues: u4 (val), u93 (val); types: a1: userdata?
            local current = u4.current
            local current_2 = u93.current

            if current_2 ~= nil and current_2 ~= a1 then
                current_2.NextSelectionDown = nil
            end

            u93.current = a1

            if current == nil then
                return
            end

            current.NextSelectionUp = a1

            if a1 ~= nil then
                a1.NextSelectionDown = current
            end
        end,
        v12
    )
    local v14 = table.clone(a1)
    v14.focusNavEnabled = v2
    v14.selectionCursor = v3
    v14.focusRootRef = v11
    v14.onLatestUsernameChanged = v13
    v14.inputTextBoxRef = u4
    v14.setReportMenuOpen = v5
    v14.setExpressionTrayOpen = v7

    return React.createElement(u153, v14)
end

local function useReducedMotion() -- Line: 256; upvalues: React (val), UserGameSettings (val)
    local v1, u5 = React.useState(UserGameSettings.ReducedMotion)
    React.useEffect(
        function() -- Line: 258; upvalues: u5 (val), UserGameSettings (upval)
            u5(UserGameSettings.ReducedMotion)

            local u12 = (UserGameSettings:GetPropertyChangedSignal("ReducedMotion")):Connect(function()
                -- Line: 260
                -- upvalues: u5 (upval), UserGameSettings (upval)
                u5(UserGameSettings.ReducedMotion)
            end)

            return function() -- Line: 263; upvalues: u12 (val)
                u12:Disconnect()
            end
        end,
        {}
    )

    return v1
end

return function(a1)
    -- Line: 270
    -- upvalues: themeFromBackgroundColor (val), Foundation (val), FFlagExpChatExpressionTrayReducedMotion (val)
    -- upvalues: useReducedMotion (val), React (val), ReactFocusNavigation (val), u108 (val), Provider (val)
    -- upvalues: ChatAppFocusNav (val)
    -- types: a1: table
    return React.createElement(
        Foundation.FoundationProvider,
        {
            colorMode = if not a1.backgroundColor then
                Foundation.Enums.ColorMode.Dark
            else
                themeFromBackgroundColor(a1.backgroundColor),
            preferences = if not FFlagExpChatExpressionTrayReducedMotion then
                nil
            else
                {
                    reducedMotion = if not FFlagExpChatExpressionTrayReducedMotion then false else useReducedMotion(),
                },
        },
        {
            inner = React.createElement(
                ReactFocusNavigation.FocusNavigationContext.Provider,
                {value = u108},
                {
                    registryProvider = React.createElement(
                        Provider,
                        nil,
                        {inner = React.createElement(ChatAppFocusNav, a1)}
                    ),
                }
            ),
        }
    )
end