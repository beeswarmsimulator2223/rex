-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.ChatInputApp
-- Decompile time: 15.66 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local Localization_2 = require(ExpChat.Localization)
local LocalizationService = game:GetService("LocalizationService")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local tutils = require(Parent.tutils)
local Config = require(ExpChat.Config)
local InputType = require(Parent.InputType)
local getInputGroup = require(Parent.InputType).getInputGroup
local SharedFlags = require(Parent.SharedFlags)
local FocusChatHotKeyActivated = require(ExpChat.Actions.FocusChatHotKeyActivated)
local AutocompleteDropdownActivated = require(ExpChat.Actions.AutocompleteDropdownActivated)
local AutocompleteDropdownResultsChanged = require(ExpChat.Actions.AutocompleteDropdownResultsChanged)
local AutocompleteDropdownSelectionChanged = require(ExpChat.Actions.AutocompleteDropdownSelectionChanged)
local AutocompleteDropdownTypeChanged = require(ExpChat.Actions.AutocompleteDropdownTypeChanged)
local AutocompleteDropdownDeactivated = require(ExpChat.Actions.AutocompleteDropdownDeactivated)
local v1 = game:DefineFastFlag("MemoizeChatInputApp", false)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagLuaSupportMicroGamepadPreferredInput = SharedFlags.FFlagLuaSupportMicroGamepadPreferredInput
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local GetChannelTabsStore = if not FFlagExpChatUseChannelTabsStore then
    nil
else
    require(ExpChat.Stores.GetChannelTabsStore)
local Flags = ExpChat.Flags
local getFFlagUnreduxLastInputTypeChanged = require(Flags.getFFlagUnreduxLastInputTypeChanged)
local FFlagExpChatDictationFadeOverride = require(Flags.FFlagExpChatDictationFadeOverride)
local FFlagExpChatContinuousDictationIdleFade = require(Flags.FFlagExpChatContinuousDictationIdleFade)
local selectSelectedTabName = require(ExpChat.selectSelectedTabName)
local UI = script.Parent.UI
local ChatInputBar = require(UI.ChatInputBar)
local DictationState = require(UI.ChatInputBar.Dictation.DictationState)
local Localization = require(Parent.InExperienceLocales).Localization
local Cryo = require(Parent.Cryo)
local v2 = (if not getFFlagUnreduxLastInputTypeChanged() then Roact.Component else Roact.PureComponent):extend("ChatInputBarApp")
v2.defaultProps = {addTopPadding = true, LayoutOrder = 1, transparencyValue = Roact.createBinding(0.3)}

if not getFFlagUnreduxLastInputTypeChanged() then
    function v2:getPlaceholderText() -- Line: 99
        if self.props.isUsingGamepad then
            return self.props.placeholderGamepadText
        end

        if self.props.isUsingTouch then
            return self.props.placeholderTouchText
        end

        return self.props.placeholderKeyboardText
    end
else
    function v2.init(a1)
        -- Line: 64
        -- upvalues: UserInputService (val), FFlagLuaSupportMicroGamepadPreferredInput (val), getInputGroup (val)
        -- upvalues: InputType (val)
        local v1 = {isUsingTouch = UserInputService.TouchEnabled}
        local v2 = true

        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
            v2 = FFlagLuaSupportMicroGamepadPreferredInput
                and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
        end

        v1.isUsingGamepad = v2
        a1:setState(v1)

        a1.connection = UserInputService.LastInputTypeChanged:Connect(function(a1_2)
            -- Line: 73
            -- upvalues: getInputGroup (upval), a1 (val), InputType (upval)
            local v1 = getInputGroup(a1_2)
            a1:setState({
                isUsingTouch = v1 == InputType.InputTypeConstants.Touch,
                isUsingGamepad = v1 == InputType.InputTypeConstants.Gamepad,
            })
        end)
    end

    function v2:getPlaceholderText() -- Line: 83
        if self.state.isUsingGamepad then
            return self.props.placeholderGamepadText
        end

        if self.state.isUsingTouch then
            return self.props.placeholderTouchText
        end

        return self.props.placeholderKeyboardText
    end

    function v2.willUnmount(a1) -- Line: 93
        if a1.connection then
            a1.connection:Disconnect()
        end
    end
end

function v2.render(a1) -- Line: 110; upvalues: React (val), ChatInputBar (val), UserInputService (val), Config (val)
    return React.createElement(
        ChatInputBar,
        {
            userInputService = UserInputService,
            contextActionService = game:GetService("ContextActionService"),
            messageCharacterLimit = Config.MessageCharacterLimit,
            sendButtonContainerWidth = 30,
            addTopPadding = a1.props.addTopPadding,
            LayoutOrder = a1.props.LayoutOrder,
            placeholderText = a1:getPlaceholderText(),
            disabledChatPlaceholderText = a1.props.disabledChatPlaceholderText,
            size = UDim2.fromScale(1, 0),
            chatIntervention = a1.props.chatIntervention,
            onSendChat = a1.props.onSendChat,
            onSendGlobalChat = a1.props.onSendGlobalChat,
            transparencyValue = a1.props.transparencyValue,
            canLocalUserChat = a1.props.canLocalUserChat,
            targetTextChannel = a1.props.targetTextChannel,
            localTeam = a1.props.localTeam,
            localPlayer = a1.props.localPlayer,
            defaultSystemTextChannel = a1.props.defaultSystemTextChannel,
            shouldFocusChatInputBar = a1.props.shouldFocusChatInputBar,
            resetTargetChannel = a1.props.resetTargetChannel,
            focusChatHotKeyActivated = a1.props.focusChatHotKeyActivated,
            devDefinedFocusKeyCode = a1.props.devDefinedFocusKeyCode,
            visible = a1.props.visible,
            onFocus = a1.props.onFocus,
            onUnfocus = a1.props.onUnfocus,
            onHovered = a1.props.onHovered,
            onUnhovered = a1.props.onUnhovered,
            onAbsoluteSizeChanged = a1.props.onAbsoluteSizeChanged,
            onAbsolutePositionChanged = a1.props.onAbsolutePositionChanged,
            chatWindowSettings = a1.props.chatWindowSettings,
            chatInputBarSettings = a1.props.chatInputBarSettings,
            isChatHotkeyEnabled = a1.props.isChatHotkeyEnabled,
            autocompleteDropdownReducer = a1.props.autocompleteDropdownReducer,
            autocompleteDropdownActivated = a1.props.autocompleteDropdownActivated,
            autocompleteDropdownResultsChanged = a1.props.autocompleteDropdownResultsChanged,
            autocompleteDropdownSelectionChanged = a1.props.autocompleteDropdownSelectionChanged,
            autocompleteDropdownTypeChanged = a1.props.autocompleteDropdownTypeChanged,
            autocompleteDropdownDeactivated = a1.props.autocompleteDropdownDeactivated,
            autocompleteEnabled = a1.props.autocompleteEnabled,
            isChannelBarVisible = a1.props.isChannelBarVisible,
            isGlobalChatTabActive = a1.props.isGlobalChatTabActive,
            developerChannelTabsEnabled = a1.props.developerChannelTabsEnabled,
            onDictationActivityChanged = a1.props.onDictationActivityChanged,
            onDictationStateChanged = a1.props.onDictationStateChanged,
        }
    )
end

local u230 = RoactRodux.connect(
    function(a1)
        -- Line: 159
        -- upvalues: FFlagExpChatUseChannelTabsStore (val), GetFFlagTextChatEnableUniverseChatTabs (val)
        -- upvalues: selectSelectedTabName (val), Players (val), getFFlagUnreduxLastInputTypeChanged (val)
        local v1 = nil
        local channelTabsConfigurationEnabled = nil

        if not FFlagExpChatUseChannelTabsStore then
            local ChannelTabs = a1.ChannelTabs
            v1 = GetFFlagTextChatEnableUniverseChatTabs() and selectSelectedTabName(a1) == "RBXGlobal"
            channelTabsConfigurationEnabled = if not GetFFlagTextChatEnableUniverseChatTabs() then
                false
            else
                if not ChannelTabs then false else ChannelTabs.channelTabsConfigurationEnabled
        end

        return {
            targetTextChannel = a1.TextChannels.targetTextChannel,
            localPlayer = Players.LocalPlayer,
            localTeam = a1.LocalTeam,
            isUsingTouch = if getFFlagUnreduxLastInputTypeChanged() then nil else a1.isUsingTouch,
            isUsingGamepad = if getFFlagUnreduxLastInputTypeChanged() then nil else a1.isUsingGamepad,
            devDefinedFocusKeyCode = a1.ChatLayout.ChatInputBarSettings.KeyboardKeyCode,
            defaultSystemTextChannel = a1.TextChannels.allTextChannels.RBXSystem,
            shouldFocusChatInputBar = a1.shouldFocusChatInputBar,
            chatInputBarSettings = a1.ChatLayout.ChatInputBarSettings,
            chatIntervention = a1.ChatIntervention,
            isChatHotkeyEnabled = a1.ChatVisibility.isChatHotkeyEnabled.value,
            autocompleteDropdownReducer = a1.AutocompleteDropdown,
            autocompleteEnabled = a1.ChatLayout.ChatInputBarSettings.AutocompleteEnabled,
            isGlobalChatTabActive = v1,
            developerChannelTabsEnabled = channelTabsConfigurationEnabled,
        }
    end,
    function(a1)
        -- Line: 188
        -- upvalues: GetTransparencyStore (val), FFlagExpChatDictationFadeOverride (val)
        -- upvalues: FFlagExpChatContinuousDictationIdleFade (val), FocusChatHotKeyActivated (val), DictationState (val)
        -- upvalues: AutocompleteDropdownActivated (val), AutocompleteDropdownResultsChanged (val)
        -- upvalues: AutocompleteDropdownSelectionChanged (val), AutocompleteDropdownTypeChanged (val)
        -- upvalues: AutocompleteDropdownDeactivated (val)
        local u3 = GetTransparencyStore(false)
        local v1 = FFlagExpChatDictationFadeOverride and FFlagExpChatContinuousDictationIdleFade
        local v2 = {
            focusChatHotKeyActivated = function() -- Line: 201; upvalues: a1 (val), FocusChatHotKeyActivated (upval)
                return a1(FocusChatHotKeyActivated())
            end,
            onFocus = function() -- Line: 205; upvalues: u3 (val)
                return u3.setTextboxFocus()
            end,
            onUnfocus = function() -- Line: 209; upvalues: u3 (val)
                return u3.clearTextboxFocus()
            end,
            onHovered = function() -- Line: 213; upvalues: u3 (val)
                return u3.resetAllTransparency()
            end,
            onUnhovered = function() -- Line: 217; upvalues: u3 (val)
                return u3.resetAllTransparency()
            end,
        }
        v2.onDictationActivityChanged = if not FFlagExpChatDictationFadeOverride then
            nil
        else
            if v1 then
                nil
            else
                function(a1) -- Line: 192; upvalues: u3 (val); types: a1: boolean
                    if a1 then
                        u3.setDictationActive()
                        return
                    end

                    u3.clearDictationActive()
                end
        v2.onDictationStateChanged = if not v1 then
            nil
        else
            function(a1) -- Line: 227; upvalues: DictationState (upval), u3 (val)
                local v1 = true

                if a1 ~= DictationState.Recording then
                    v1 = a1 == DictationState.Transcribing
                end

                if v1 then
                    u3.setDictationActive()
                    return
                end

                u3.clearDictationActive()
            end

        function v2.autocompleteDropdownActivated(a1_2)
            -- Line: 232
            -- upvalues: a1 (val), AutocompleteDropdownActivated (upval)
            return a1(AutocompleteDropdownActivated(a1_2))
        end

        function v2.autocompleteDropdownResultsChanged(a1_2, a2)
            -- Line: 236
            -- upvalues: a1 (val), AutocompleteDropdownResultsChanged (upval)
            return a1(AutocompleteDropdownResultsChanged(a1_2, a2))
        end

        function v2.autocompleteDropdownSelectionChanged(a1_2)
            -- Line: 240
            -- upvalues: a1 (val), AutocompleteDropdownSelectionChanged (upval)
            return a1(AutocompleteDropdownSelectionChanged(a1_2))
        end

        function v2.autocompleteDropdownTypeChanged(a1_2)
            -- Line: 244
            -- upvalues: a1 (val), AutocompleteDropdownTypeChanged (upval)
            return a1(AutocompleteDropdownTypeChanged(a1_2))
        end

        function v2.autocompleteDropdownDeactivated()
            -- Line: 248
            -- upvalues: a1 (val), AutocompleteDropdownDeactivated (upval)
            return a1(AutocompleteDropdownDeactivated())
        end

        return v2
    end
)(
    Localization_2.connect(function(a1) -- Line: 252; upvalues: UserInputService (val)
        return {
            placeholderTouchText = "CoreScripts.TextChat.InputBar.Hint.Touch",
            disabledChatPlaceholderText = "CoreScripts.TextChat.InputBar.Hint.PrivacySettingsDisabled",
            placeholderKeyboardText = {
                "CoreScripts.TextChat.InputBar.Hint.MouseKeyboard",
                {KEY = UserInputService:GetStringForKeyCode(a1.devDefinedFocusKeyCode)},
            },
        }
    end)(v2)
)
local u247 = if not FFlagExpChatUseChannelTabsStore then
    u230
else
    function(a1)
        -- Line: 263
        -- upvalues: React (val), Signals (val), GetChannelTabsStore (val), GetFFlagTextChatEnableUniverseChatTabs (val)
        -- upvalues: tutils (val), SignalsReact (val), u230 (val), Cryo (val)
        return React.createElement(
            u230,
            Cryo.Dictionary.union(
                a1,
                (SignalsReact.useSignalState(
                    (React.useMemo(
                        function()
                            -- Line: 264
                            -- upvalues: Signals (upval), GetChannelTabsStore (upval)
                            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), tutils (upval)
                            return Signals.createComputed(
                                function(a1)
                                    -- Line: 265
                                    -- upvalues: GetChannelTabsStore (upval)
                                    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval)
                                    local v1 = GetChannelTabsStore(false).getChannelTabsState(a1)
                                    local v2 = {
                                        developerChannelTabsEnabled = if not GetFFlagTextChatEnableUniverseChatTabs() then
                                            false
                                        else
                                            v1.channelTabsConfigurationEnabled,
                                    }
                                    local v3 = GetFFlagTextChatEnableUniverseChatTabs()
                                        and v1.selectedTabName == "RBXGlobal"
                                    v2.isGlobalChatTabActive = v3

                                    return v2
                                end,
                                tutils.deepEqual
                            )
                        end,
                        {}
                    ))
                ))
            )
        )
    end

local function v3(a1)
    -- Line: 282
    -- upvalues: Localization (val), LocalizationService (val), FFlagEnableConsoleExpControls (val), Cryo (val)
    -- upvalues: React (val), u247 (val)
    local v1 = Localization.new(LocalizationService.RobloxLocaleId)
    return React.createElement(
        u247,
        (Cryo.Dictionary.join(
            a1,
            {
                placeholderGamepadText = if not FFlagEnableConsoleExpControls then
                    v1:Format(
                        "CoreScripts.TextChat.InputBar.Hint.Gamepad",
                        {CHAT_BUTTON = v1:Format("CoreScripts.TopBar.Chat")}
                    )
                else
                    v1:Format(
                        "CoreScripts.TextChat.InputBar.Hint.GamepadConnected",
                        {
                            CONFIRM_KEY = v1:Format("CoreScripts.TextChat.InputBar.Hint.GamepadConnectedConfirm"),
                        }
                    ),
            }
        ))
    )
end

if v1 then
    return (React.memo(v3))
end

return v3