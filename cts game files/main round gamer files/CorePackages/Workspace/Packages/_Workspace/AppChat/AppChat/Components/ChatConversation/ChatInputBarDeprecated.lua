-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatInputBarDeprecated
-- Decompile time: 58.60 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibraries = require(AppChat.SocialLibraries)
local Roact = require(Parent.Roact)
local Text = require(Parent.AppCommonLib).Text
local GetTextSize = require(Parent.Style).GetTextSize
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local Interactable = UIBlox.Core.Control.Interactable
local withStyle = UIBlox.Style.withStyle
local isMessageValid = require(script.Parent.isMessageValid)
local MessageCharacterLimit = require(script.Parent.MessageCharacterLimit)
local isKeyCodePressed = require(AppChat.Components.ChatConversation.Utils.isKeyCodePressed)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local default = require(Parent.LoggingProtocol).default
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local withChatPagePadding = require(AppChat.Contexts.ChatPagePadding.withChatPagePadding)
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = (require(Parent.FocusNavigationUtils)).FocusNavigationEventNameEnum
local CallbackInputBox = SocialLibraries.Components.CallbackInputBox
local ChatInputBoxDisabled = require(AppChat.Components.ChatConversation.ChatInputBoxDisabled)
local SendButtonClickActionResult = require(AppChat.Analytics.Enums.SendButtonClickActionResult)
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local getFIntAppChatBehaviorCollectionEnabledPercentage = require(AppChat.Flags.getFIntAppChatBehaviorCollectionEnabledPercentage)
local FFlagAppChatOnConsoles = require(Parent.SharedFlags).FFlagAppChatOnConsoles
local u122 = game:DefineFastFlag("AppChatUseTextBoxTextOnSend", false)
local v1 = Roact.PureComponent:extend("ChatInputBarDeprecated")
local KeystrokeEvent = require(AppChat.Analytics.KeystrokeEvent)
v1.defaultProps = {
    initialInputText = "",
    placeholderText = "Say something",
    inputBarDisabledText = "Chat Disabled",
    sendButtonContainerSize = 45,
    LayoutOrder = 0,
    maxKeystrokeDataLength = 200,
    isDisabled = false,
    moreMenuEnabled = false,
    textChangedFallback = false,
    userInputService = UserInputService,
    onDisabledInputBarActivated = function() -- Line: 53
    end,
    maxCharacterLength = MessageCharacterLimit,
    onHeightChanged = function() -- Line: 59
    end,
    onPositionChanged = function() -- Line: 60
    end,
    onFocusLost = function() -- Line: 61
    end,
    onTextChanged = function() -- Line: 68
    end,
    eventLoggingFunc = default.logRobloxTelemetryEvent,
}

function v1.init(a1)
    -- Line: 77
    -- upvalues: Roact (val), UserInputService (val), GetTextSize (val), getAppFeaturePolicies (val)
    -- upvalues: getFIntAppChatBehaviorCollectionEnabledPercentage (val), Players (val), isMessageValid (val)
    -- upvalues: isKeyCodePressed (val), u122 (val), Text (val), SendButtonClickActionResult (val)
    -- upvalues: FFlagAppChatOnConsoles (val), isTenFootInterface (val)
    a1.isMounted = false
    a1.state = {
        showSendChat = false,
        chatBarWidth = 0,
        frameHeight = 0,
        inputText = a1.props.initialInputText,
    }
    local inputBoxRef = a1.props.inputBoxRef or Roact.createRef()
    a1.inputBoxRef = inputBoxRef
    a1.messageListRef = a1.props.messageListRef
    a1.inputBoxFocusLossKeyCodeRef = Roact.createRef()
    a1.inputBoxFocusLossKeyCodeRef.current = Enum.KeyCode.None
    local inputBarRef = a1.props.inputBarRef or Roact.createRef()
    a1.inputBarRef = inputBarRef
    a1.sendButtonRef = Roact.createRef()
    a1.eventHandlerRegistration = nil
    local textChangedFallback = a1.props.textChangedFallback
        or not UserInputService.KeyboardEnabled
    a1.textChangedFallback = textChangedFallback

    function a1.heightOfFourLines(a1, a2, a3) -- Line: 96; upvalues: GetTextSize (upval)
        return GetTextSize("A\nB\nC\nD", a2, a1, Vector2.new(a3, 10000)).Y
    end

    function a1.isMoreMenuEnabled() -- Line: 100; upvalues: a1 (val)
        return a1.props.moreMenuEnabled
    end

    function a1.calculateInputBoxHeight(a1_2, a2, a3, a4) -- Line: 104; upvalues: GetTextSize (upval), a1 (val)
        local Y = GetTextSize(a1_2, a3, a2, Vector2.new(a4, 10000)).Y
        local v1 = a1.heightOfFourLines(a2, a3, a4)
        local v2 = if not a1.isMoreMenuEnabled() then
            a3 + math.min(Y, v1) + 16
        else
            a3 + math.min(Y, v1)

        if a1.props.onHeightChanged then
            a1.props.onHeightChanged(v2)
        end

        return v2
    end

    a1.inputConnectionActive = false
    a1.inputBeganConnection = nil
    a1.inputEndedConnection = nil
    a1.keyPressedData = {}
    a1.eventTypeData = {}
    a1.timestampData = {}
    a1.shouldCollectKeystrokes = false
    local v1 = (getAppFeaturePolicies()).getKeystrokeCollectionEnabled()
    local v2 = getFIntAppChatBehaviorCollectionEnabledPercentage()

    if v2 > 0 and Players.LocalPlayer and v1 then
        a1.shouldCollectKeystrokes = Players.LocalPlayer.UserId % 100 < v2
    end

    function a1.onTextChanged(a1_2, a2, a3, a4) -- Line: 135; upvalues: a1 (val), isMessageValid (upval)
        if not a1.isMounted then
            return
        end

        local v1 = false

        if a1_2 and isMessageValid(a1_2, a1.props.maxCharacterLength) then
            v1 = true
        end

        a1:setState({
            inputText = a1_2,
            showSendChat = v1,
            frameHeight = a1.calculateInputBoxHeight(a1_2, a2, a3, a4),
        })

        a1.props.onTextChanged(a1_2)

        if a1.shouldCollectKeystrokes and a1.textChangedFallback then
            a1:recordTextChange(a1_2)
        end
    end

    function a1.onInputBeganEvent(a1_2) -- Line: 162; upvalues: a1 (val), isKeyCodePressed (upval)
        if a1.shouldCollectKeystrokes
            and not a1.textChangedFallback
            and a1_2.UserInputType == Enum.UserInputType.Keyboard then
            a1:recordKeystroke(true, a1_2.KeyCode)
        end

        if isKeyCodePressed(
                {a1_2},
                Enum.KeyCode.Return,
                Enum.KeyCode.KeypadEnter
            )
            and not isKeyCodePressed(a1.props.userInputService:GetKeysPressed(), Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift) then
            a1.onSendActivated()
        end
    end

    function a1.onInputEndedEvent(a1_2) -- Line: 181; upvalues: a1 (val)
        if a1.shouldCollectKeystrokes
            and not a1.textChangedFallback
            and a1_2.UserInputType == Enum.UserInputType.Keyboard then
            a1:recordKeystroke(false, a1_2.KeyCode)
        end
    end

    function a1.focusChanged(a1_2) -- Line: 189; upvalues: a1 (val)
        if a1_2 and not a1.inputConnectionActive then
            a1.inputBeganConnection = a1.props.userInputService.InputBegan:Connect(a1.onInputBeganEvent)
            a1.inputEndedConnection = a1.props.userInputService.InputEnded:Connect(a1.onInputEndedEvent)
            a1.inputConnectionActive = true

            return
        end

        if not a1_2 and a1.inputConnectionActive then
            a1:disconnectInputConnection()
            a1.props.onFocusLost()
        end
    end

    function a1.onSendActivated()
        -- Line: 200
        -- upvalues: u122 (upval), a1 (val), isMessageValid (upval), Text (upval), SendButtonClickActionResult (upval)
        -- upvalues: FFlagAppChatOnConsoles (upval), isTenFootInterface (upval)
        local Text_2 = if not u122 then
            a1.state.inputText
        else
            if not a1.inputBoxRef.current then "" else a1.inputBoxRef.current.Text
        local showSendChat = if not u122 then
            a1.state.showSendChat
        else
            Text_2 and isMessageValid(Text_2, a1.props.maxCharacterLength)
        local v1 = Text.Trim(Text_2)
        local None = SendButtonClickActionResult.None

        if not showSendChat or not isMessageValid(v1, a1.props.maxCharacterLength) then
            None = if showSendChat then
                SendButtonClickActionResult.MessageInvalid
            else
                SendButtonClickActionResult.ButtonInactive
        else
            local v2 = a1.inputBoxRef:getValue()
            v2.Text = ""

            if a1.focusNavigationService
                and (a1.focusNavigationService.focusedGuiObject:getValue())
                    == a1.sendButtonRef:getValue() then
                a1.focusNavigationService:focusGuiObject(a1.inputBarRef:getValue(), false)
            end

            v2 = if not FFlagAppChatOnConsoles then nil else isTenFootInterface()

            if FFlagAppChatOnConsoles and v2 then
                a1.inputBoxRef.current:ReleaseFocus()
            end

            a1:setState({inputText = "", showSendChat = false})

            if a1.props.onSendChat then
                if v1 ~= "/shrug" then
                    a1.props.onSendChat(v1)
                else
                    a1.props.onSendChat("¯\\_(ツ)_/¯")
                end

                None = SendButtonClickActionResult.WillSend
            end

            local messageListRef = a1.messageListRef
                and a1.messageListRef.current and a1.messageListRef.current._listRef

            if messageListRef then
                messageListRef:scrollToOffset({offset = 0})
            end
        end

        if a1.props.onSendBtnClicked then
            a1.props.onSendBtnClicked(None)
        end

        if a1.shouldCollectKeystrokes then
            a1:sendKeystrokeEvent("UASendPressed")
        end
    end

    function a1.chatBoxSizeChanged(a1_2, a2, a3, a4) -- Line: 267; upvalues: a1 (val)
        a1:setState({
            chatBarWidth = a1_2.AbsoluteSize.X,
            frameHeight = a1.calculateInputBoxHeight(a2, a3, a4, a1_2.AbsoluteSize.X),
        })
    end

    function a1.onDisabledInputBarActivated() -- Line: 275; upvalues: a1 (val)
        a1.props.onDisabledInputBarActivated()
    end

    function a1.focusChatInputBox() -- Line: 279; upvalues: a1 (val)
        if a1.inputBoxRef and a1.inputBoxRef.current then
            a1.inputBoxRef.current:CaptureFocus()
        end
    end

    function a1.focusNavigationEventHandler(a1_2) -- Line: 285; upvalues: a1 (val)
        if a1_2.eventData
            and a1.inputBoxFocusLossKeyCodeRef.current == a1_2.eventData.KeyCode then
            a1_2:cancel()

            a1.inputBoxFocusLossKeyCodeRef.current = Enum.KeyCode.None
        end
    end
end

function v1.render(a1) -- Line: 293; upvalues: Roact (val), ReactFocusNavigation (val)
    local isDisabled = a1.props.isDisabled
    return Roact.createElement(
        ReactFocusNavigation.FocusNavigationContext.Consumer,
        {
            render = function(a1_2) -- Line: 296; upvalues: a1 (val), isDisabled (val)
                a1.focusNavigationService = a1_2
                return a1:renderContent(isDisabled)
            end,
        }
    )
end

function v1.renderContent(a1, a2)
    -- Line: 303
    -- upvalues: withStyle (val), withChatPagePadding (val), withSelectionCursorProvider (val)
    -- upvalues: FFlagAppChatOnConsoles (val), IsVRAppBuild (val), isTenFootInterface (val), Roact (val)
    -- upvalues: ImageSetLabel (val), Images (val), Interactable (val), CursorKind (val), ChatInputBoxDisabled (val)
    -- upvalues: CallbackInputBox (val), IconSize (val)
    return withStyle(function(a1_2)
        -- Line: 304
        -- upvalues: withChatPagePadding (upval), withSelectionCursorProvider (upval), FFlagAppChatOnConsoles (upval)
        -- upvalues: IsVRAppBuild (upval), isTenFootInterface (upval), a1 (val), a2 (val), Roact (upval)
        -- upvalues: ImageSetLabel (upval), Images (upval), Interactable (upval), CursorKind (upval)
        -- upvalues: ChatInputBoxDisabled (upval), CallbackInputBox (upval), IconSize (upval)
        return withChatPagePadding(function(a1_3)
            -- Line: 305
            -- upvalues: withSelectionCursorProvider (upval), a1_2 (val), FFlagAppChatOnConsoles (upval)
            -- upvalues: IsVRAppBuild (upval), isTenFootInterface (upval), a1 (upval), a2 (upval), Roact (upval)
            -- upvalues: ImageSetLabel (upval), Images (upval), Interactable (upval), CursorKind (upval)
            -- upvalues: ChatInputBoxDisabled (upval), CallbackInputBox (upval), IconSize (upval)
            return withSelectionCursorProvider(function(a1_4)
                -- Line: 306
                -- upvalues: a1_2 (upval), FFlagAppChatOnConsoles (upval), IsVRAppBuild (upval)
                -- upvalues: isTenFootInterface (upval), a1 (upval), a1_3 (val), a2 (upval), Roact (upval)
                -- upvalues: ImageSetLabel (upval), Images (upval), Interactable (upval), CursorKind (upval)
                -- upvalues: ChatInputBoxDisabled (upval), CallbackInputBox (upval), withSelectionCursorProvider (upval)
                -- upvalues: IconSize (upval)
                local v1
                local Font_2 = a1_2.Font
                local Font = a1_2.Tokens.Typography.BodyLarge.Font
                local u11 = Font_2.BaseSize * Font_2.Body.RelativeSize
                local v2 = if not FFlagAppChatOnConsoles then
                    nil
                else
                    IsVRAppBuild() or isTenFootInterface()
                local frameHeight = a1.state.frameHeight

                if frameHeight == 0 then
                    frameHeight = a1.calculateInputBoxHeight(a1.state.inputText, Font, u11, a1.state.chatBarWidth)
                end

                local v3 = UDim.new(0, (math.max(a1_3.right - 6, 0)))

                if a2 then
                    v3 = UDim.new(0, a1_3.right)
                end

                local createElement = Roact.createElement
                local v4 = {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    LayoutOrder = a1.props.LayoutOrder,
                    Size = UDim2.new(1, 0, 0, frameHeight),
                }
                v4[Roact.Change.AbsolutePosition] = a1.props.onPositionChanged
                local v5 = {
                    layout = Roact.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                v5.flex = if not a1.isMoreMenuEnabled() then
                    nil
                else
                    Roact.createElement(
                        "UIFlexItem",
                        {FlexMode = Enum.UIFlexMode.Fill}
                    )
                v5.padding = if not a1.isMoreMenuEnabled() then
                    Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, a1_3.left),
                            PaddingRight = v3,
                            PaddingBottom = UDim.new(0, 13),
                            PaddingTop = UDim.new(0, 8),
                        }
                    )
                else
                    nil
                local createElement_5 = Roact.createElement
                local v6 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, if not a2 then -a1.props.sendButtonContainerSize else 0, 1, 0),
                    Image = Images["component_assets/circle_21_stroke_1"],
                }
                local Color3 = if not a1.props.isDisabled then
                    a1_2.Theme.Divider.Color
                else
                    a1_2.Tokens.Color.System.Alert.Color3
                v6.ImageColor3 = Color3
                v6.ScaleType = Enum.ScaleType.Slice
                v6.SliceCenter = Rect.new(8, 8, 9, 9)
                local v7 = {}
                local createElement_6 = Roact.createElement
                local v8 = {
                    Name = "inputBar",
                    SelectionImageObject = a1_4(CursorKind.RoundedRectNoInset),
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Selectable = true,
                    NextSelectionRight = a1.sendButtonRef,
                    onActivated = a1.focusChatInputBox,
                }
                v8[Roact.Ref] = a1.inputBarRef
                local v9 = {}
                local createElement_7 = Roact.createElement
                local v10 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Image = Images["component_assets/circle_21"],
                    ImageColor3 = a1_2.Theme.UIMuted.Color,
                    ImageTransparency = a1_2.Theme.UIMuted.Transparency,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 8, 9, 9),
                }
                local v11 = {}
                local createElement_8 = Roact.createElement
                local v12 = {
                    PaddingTop = if not a1.isMoreMenuEnabled() then UDim.new(0, u11 / 2.5) else nil,
                    PaddingLeft = UDim.new(0.02, 0),
                    PaddingRight = UDim.new(0.02, 0),
                }
                v11.padding = createElement_8("UIPadding", v12)

                if not a2 then
                    local createElement_10 = Roact.createElement
                    v12 = {
                        initialInputText = a1.props.initialInputText,
                        inputTextFont = Font,
                        inputTextColor3 = a1_2.Theme.TextEmphasis.Color,
                        inputTextSize = u11,
                        inputTextXAlignment = Enum.TextXAlignment.Left,
                        inputTextYAlignment = if not a1.isMoreMenuEnabled() then
                            Enum.TextYAlignment.Top
                        else
                            Enum.TextYAlignment.Center,
                        placeholderText = a1.props.placeholderText,
                        placeholderTextColor3 = a1_2.Theme.TextMuted.Color,
                        placeholderTextTransparency = a1_2.Theme.TextMuted.Transparency,
                        clipsDescendants = false,
                        multiLine = not IsVRAppBuild(),
                        manualFocusRelease = true,
                        textWrapped = true,
                        focusChangedCallback = a1.focusChanged,
                        clearButtonDisabled = true,
                        clearButtonSize = 0,
                        textChangedCallback = function(a1_2) -- Line: 429; upvalues: a1 (upval), Font (val), u11 (val)
                            a1.onTextChanged(a1_2, Font, u11, a1.state.chatBarWidth)
                        end,
                    }

                    v12[Roact.Change.AbsoluteSize] = function(a1_2)
                        -- Line: 432
                        -- upvalues: a1 (upval), Font (val), u11 (val)
                        a1.chatBoxSizeChanged(a1_2, a1.state.inputText, Font, u11)
                    end

                    v12.inputBoxRef = a1.inputBoxRef
                    v12.returnPressedFromOnScreenKeyboardCallback = if not FFlagAppChatOnConsoles then
                        if not IsVRAppBuild() then nil else a1.onSendActivated
                    else
                        if not v2 then nil else a1.onSendActivated
                    v1 = createElement_10(CallbackInputBox, v12)
                else
                    v1 = Roact.createElement(
                        ChatInputBoxDisabled,
                        {
                            bodyText = a1.props.inputBarDisabledText,
                            contentSize = u11,
                            endTimestamp = a1.props.disabledEndTimestampDisplay,
                            font = Font,
                            onActivated = a1.onDisabledInputBarActivated,
                        }
                    )
                end

                v11.inputBox = v1
                v9[1] = createElement_7(ImageSetLabel, v10, v11)
                v7.inputImage = createElement_6(Interactable, v8, v9)
                v5.inputBorder = createElement_5(ImageSetLabel, v6, v7)
                v5.sendButton = if a2 then
                    nil
                else
                    withSelectionCursorProvider(function(a1_3)
                        -- Line: 444
                        -- upvalues: Roact (upval), a1 (upval), CursorKind (upval), ImageSetLabel (upval)
                        -- upvalues: IconSize (upval), a1_2 (upval), Images (upval)
                        local createElement = Roact.createElement
                        local v1 = {
                            Name = "sendButton",
                            Size = UDim2.new(0, a1.props.sendButtonContainerSize, 1, 0),
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            Text = "",
                            SelectionImageObject = a1_3(CursorKind.RoundedRectNoInset),
                            Selectable = true,
                            NextSelectionLeft = a1.inputBarRef,
                        }
                        v1[Roact.Event.Activated] = a1.onSendActivated
                        v1[Roact.Ref] = a1.sendButtonRef
                        local v2 = {
                            layout = Roact.createElement(
                                "UIListLayout",
                                {
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                }
                            ),
                        }
                        local createElement_3 = Roact.createElement
                        local v3 = {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, IconSize.Regular, 0, IconSize.Regular),
                        }
                        local Color3 = if not a1.state.showSendChat then
                            a1_2.Tokens.Color.Content.Default.Color3
                        else
                            a1_2.Tokens.Color.Content.Emphasis.Color3
                        v3.ImageColor3 = Color3
                        v3.ImageTransparency = if not a1.state.showSendChat then 0.5 else 0
                        v3.Image = Images["icons/actions/send"]
                        v2.sendIcon = createElement_3(ImageSetLabel, v3)

                        return createElement("TextButton", v1, v2)
                    end)

                return createElement("Frame", v4, v5)
            end)
        end)
    end)
end

function v1.didMount(a1) -- Line: 480; upvalues: FocusNavigationEventNameEnum (val)
    a1.isMounted = true

    if a1.inputBoxRef and a1.inputBoxRef.current then
        a1.inputBoxRef.current.Selectable = false
        a1.focusLostConnection = a1.inputBoxRef.current.FocusLost:Connect(function(a1_2, a2)
            -- Line: 485
            -- upvalues: a1 (val)
            -- types: a1_2: boolean, a2: userdata?
            a1.inputBoxFocusLossKeyCodeRef.current = if not a2 then
                Enum.KeyCode.None
            else
                a2.KeyCode
        end)
    end

    if a1.focusNavigationService and a1.inputBarRef.current then
        a1.eventHandlerRegistration = a1.focusNavigationService:registerEventHandler(a1.inputBarRef.current, FocusNavigationEventNameEnum.NavigateBack, a1.focusNavigationEventHandler)
    end
end

function v1.willUnmount(a1) -- Line: 503
    a1.isMounted = false

    if a1.inputConnectionActive then
        a1:disconnectInputConnection()
    end

    if a1.props.onHeightChanged then
        a1.props.onHeightChanged(0)
    end

    if a1.focusLostConnection then
        a1.focusLostConnection:Disconnect()
    end

    if a1.eventHandlerRegistration then
        a1.eventHandlerRegistration:Disconnect()
    end
end

function v1:recordKeystroke(a2, a3) -- Line: 523
    if a2 then
        table.insert(self.keyPressedData, a3.Name)
        table.insert(self.eventTypeData, 0)
        table.insert(self.timestampData, (DateTime.now()).UnixTimestampMillis)
    elseif a3 == Enum.KeyCode.Return then
        if #self.keyPressedData ~= 0 then
            table.insert(self.keyPressedData, a3.Name)
            table.insert(self.eventTypeData, 1)
            table.insert(self.timestampData, (DateTime.now()).UnixTimestampMillis)
        end
    elseif a3 ~= Enum.KeyCode.KeypadEnter or #self.keyPressedData ~= 0 then
        table.insert(self.keyPressedData, a3.Name)
        table.insert(self.eventTypeData, 1)
        table.insert(self.timestampData, (DateTime.now()).UnixTimestampMillis)
    end

    if self.props.maxKeystrokeDataLength <= #self.keyPressedData then
        self:sendKeystrokeEvent("UAMaxLengthReached")
    end
end

function v1:recordTextChange(a2) -- Line: 543
    table.insert(self.keyPressedData, (a2:sub(-1)))
    table.insert(self.timestampData, (DateTime.now()).UnixTimestampMillis)

    if self.props.maxKeystrokeDataLength <= #self.keyPressedData then
        self:sendKeystrokeEvent("UAMaxLengthReached")
    end
end

function v1:sendKeystrokeEvent(a2) -- Line: 553; upvalues: default (val), KeystrokeEvent (val)
    if #self.keyPressedData >= 0 then
        self.props.eventLoggingFunc(
            default,
            KeystrokeEvent,
            {},
            {
                chatContext = a2,
                keyPressedData = table.concat(self.keyPressedData, ","),
                eventTypeData = table.concat(self.eventTypeData, ","),
                timestampData = table.concat(self.timestampData, ","),
            }
        )

        self.keyPressedData = {}
        self.eventTypeData = {}
        self.timestampData = {}
    end
end

function v1:disconnectInputConnection() -- Line: 567
    if self.inputBeganConnection then
        self.inputBeganConnection:Disconnect()

        self.inputBeganConnection = nil
    end

    if self.inputEndedConnection then
        self.inputEndedConnection:Disconnect()

        self.inputEndedConnection = nil
    end

    self.inputConnectionActive = false
end

return v1