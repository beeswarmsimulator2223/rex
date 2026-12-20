-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.ChatInputBar
-- Decompile time: 157.29 ms

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ExpChatShared = require(Parent.ExpChatShared)
local FocusUtils = require(Parent.Chrome).FocusUtils
local useFocusInputBar = require(Parent.ChatUIPrimitives).Hooks.useFocusInputBar
local useInputBarTabNavigation = require(Parent.ChatUIPrimitives).Hooks.useInputBarTabNavigation
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local GetChatTooltipStore = require(ExpChat.Stores.GetChatTooltipStore)
local UIBlox = require(Parent.UIBlox)
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local List = require(Parent.llama).List
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useCursor = UIBlox.App.SelectionCursor.useCursor
local useInterpolatedClientSettings = require(ExpChat.ClientSettings.useInterpolatedClientSettings)
local Config = require(ExpChat.Config)
local GetFocusNavigationStore = require(ExpChat.Stores.GetFocusNavigationStore)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local u108 = ExpChatShared.Logger:new("ExpChat/" .. script.Name)
local autoCastCommand = ExpChatShared.Commands.autoCastCommand
local RBXWhisperCommand = ExpChatShared.Commands.Whisper.RBXWhisperCommand
local RBXTeamCommand = ExpChatShared.Commands.RBXTeamCommand
local Localization = require(ExpChat.Localization)
local getOtherDisplayNameInWhisperChannel = require(ExpChat.getOtherDisplayNameInWhisperChannel)
local ChannelChip = require(script.Parent.ChannelChip)
local AutocompleteText = require(ExpChat.Autocomplete.AutocompleteText)
local PresetEntryText = require(ExpChat.Autocomplete.PresetEntryText)
local PresetSearch = require(ExpChat.Autocomplete.PresetSearch)
local Constants = require(ExpChat.PresetChat.Constants)
local sendPreset = require(ExpChat.PresetChat.sendPreset)
local initializeEmojis = require(ExpChat.Autocomplete.Initializations.initializeEmojis)
local initializeCommands = require(ExpChat.Autocomplete.Initializations.initializeCommands)
local initializeGlobalCommands = require(ExpChat.Autocomplete.Initializations.initializeGlobalCommands)
local initialCommands = require(ExpChat.Autocomplete.Initializations.initialCommands)
local sortEmojiResultsCallback = require(ExpChat.Autocomplete.SortingCallbacks.sortEmojiResultsCallback)
local sortCommandResultsCallback = require(ExpChat.Autocomplete.SortingCallbacks.sortCommandResultsCallback)
local ChatInput = script:FindFirstAncestor("ChatInput")
local AutocompleteDropdown = require(ChatInput.UI.AutocompleteDropdown)
local ChatInputBarV2 = require(script.Parent.ChatInputBarV2)
local ChatInputBarV2Dictation = require(script.Parent.ChatInputBarV2Dictation)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatPresetChatAutocompleteEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatAutocompleteEnabled)
local FFlagExpChatReleaseFocusClosesAutocomplete = require(ExpChat.Flags.FFlagExpChatReleaseFocusClosesAutocomplete)
local FFlagExpChatPresetChatAutocompleteAnalyticsEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatAutocompleteAnalyticsEnabled)
local FFlagExpChatEmojiDropdownShowAnalytics = require(ExpChat.Flags.FFlagExpChatEmojiDropdownShowAnalytics)
local FFlagExpChatEmojiDropdownDismissAnalytics = require(ExpChat.Flags.FFlagExpChatEmojiDropdownDismissAnalytics)
local FFlagExpChatUniverseChatPresetEnabled = require(ExpChat.Flags.FFlagExpChatUniverseChatPresetEnabled)
local FFlagExpChatUseUnifiedTooltipStore = ExpChatShared.Flags.FFlagExpChatUseUnifiedTooltipStore
local FFlagExpChatNewInputBar = require(ExpChat.Flags.FFlagExpChatNewInputBar)
local FFlagExpChatAutocompleteDropdownRedesign = require(ExpChat.Flags.FFlagExpChatAutocompleteDropdownRedesign)
local FFlagExpChatNewInputBarDictation = require(ExpChat.Flags.FFlagExpChatNewInputBarDictation)
local FFlagExpChatPresetChatGamepadEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatGamepadEnabled)
local u245 = game:DefineFastFlag("ExpChatPresetChatIXPExposure", false)
local u251 = game:DefineFastString("ExpChatPresetChatIXPLayerName", "UniverseChat.PresetChat")
local u257 = game:DefineFastFlag("ExpChatDictationIXPExposure", false)
local u263 = game:DefineFastString("ExpChatDictationIXPLayerName", "UniverseChat.Dictation")
local u269 = game:DefineFastFlag("ExpChatPresetAutocompleteIxpEnabled", false)
local u275 = game:DefineFastString("ExpChatPresetAutocompleteIxpLayer", "")
local u281 = game:DefineFastFlag("ExpChatPresetAutocompleteSearchVariants", false)
local FFlagExpChatPresetAutocompleteIxpGated = require(ExpChat.Flags.FFlagExpChatPresetAutocompleteIxpGated)

if FFlagExpChatPresetAutocompleteIxpGated then
    FFlagExpChatPresetAutocompleteIxpGated = ExpChatShared.Flags.FFlagExpChatPresetChatSendEnabled
end

local u293 = game:DefineFastFlag("ExpChatMainInputBarClickAnalytics", false)
local FFlagExpChatFixDevTextBoxReset = require(ExpChat.Flags.FFlagExpChatFixDevTextBoxReset)
local getEnableChatInputBarConfigurationAutocompleteEnabled = require(ExpChat.Flags.getEnableChatInputBarConfigurationAutocompleteEnabled)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagChromeChatGamepadSupportFix = SharedFlags.FFlagChromeChatGamepadSupportFix
local FFlagConsoleChatUseChromeFocusUtils = SharedFlags.FFlagConsoleChatUseChromeFocusUtils
local u315 = game:DefineFastFlag("ChatOptimizeCommandProcessing", false)
local u321 = game:DefineFastFlag("ExpChatDoNotSetCursorPosition", false)
local FFlagExpChatBackspaceExitsTargetChannelInGlobalTabs = require(ExpChat.Flags.FFlagExpChatBackspaceExitsTargetChannelInGlobalTabs)
local FFlagExpChatFixBackspaceNilTargetChannel = ExpChatShared.Flags.FFlagExpChatFixBackspaceNilTargetChannel
local FFlagExpChatChannelChipMaxWidth = require(ExpChat.Flags.FFlagExpChatChannelChipMaxWidth)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatDictation = SharedFlags.FFlagExpChatDictation
local FFlagExpChatContinuousDictation = SharedFlags.FFlagExpChatContinuousDictation
local FFlagExpChatTabShortcutNav = SharedFlags.FFlagExpChatTabShortcutNav
local u338 = FFlagExpChatDictation or FFlagExpChatContinuousDictation
local DictationInputBar = require(script.Parent.Dictation.DictationInputBar)
local useSendTelemetry = require(script.Parent.Dictation.useSendTelemetry)
local usePresetAutocompleteAnalytics = require(script.Parent.usePresetAutocompleteAnalytics)
local ExpChatPresetChatAutocompleteExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatAutocompleteExperimentation
local ActionBindableEvent = ExpChatShared.ActionBindableEvent
local u364 = GetFocusNavigationStore(false)
local u367 = ExpChatShared.Flags.FIntPresetChatCooldownLuaMs / 1000

local function setTransparency(a1, a2) -- Line: 134
    return a2:map(function(a1_2) -- Line: 135; upvalues: a1 (val); types: a1_2: number
        return a1 + a1_2 * (1 - a1)
    end)
end

local u369 = nil
local u370 = nil
local u371 = nil
local u372 = nil
local u373 = nil

local function onChatInputBarFocusLost(a1, a2, a3)
    -- Line: 146
    -- upvalues: UserInputService (val), GuiService (val)
    -- types: a1: function?, a2: table?
    local v1 = {Enum.KeyCode.ButtonB}
    local u5 = a2 or v1
    local u6 = nil
    u6 = (UserInputService.InputBegan:Connect(function(a1_2)
        -- Line: 150
        -- upvalues: u5 (val), GuiService (upval), a3 (val), a1 (val), u6 (ref)
        local KeyCode = if not a1_2 then nil else a1_2.KeyCode

        for i, j in u5 do
            if KeyCode == j then
                GuiService:SetMenuIsOpen(false, "ExperienceChat")
                a3()

                if not a1 then
                    GuiService.SelectedCoreObject = nil
                else
                    a1()
                end

                if not u6 then
                    break
                end

                u6:Disconnect()

                u6 = nil

                return
            end
        end
    end))

    return u6
end

local function useEffectChatInputBarFocus(a1, a2, a3, a4, a5)
    -- Line: 174
    -- upvalues: FFlagConsoleChatUseChromeFocusUtils (val), React (val), Signals (val), u364 (val), GuiService (val)
    -- upvalues: UserInputService (val), FocusUtils (val), FFlagChromeChatGamepadSupportFix (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), onChatInputBarFocusLost (val), ActionBindableEvent (val)
    if FFlagConsoleChatUseChromeFocusUtils then
        React.useEffect(
            function()
                -- Line: 176
                -- upvalues: Signals (upval), u364 (upval), a2 (val), a1 (val), a3 (val), GuiService (upval), a4 (val)
                -- upvalues: UserInputService (upval), FocusUtils (upval), a5 (val)
                local u0 = {}
                local u1 = nil
                local u5 = Signals.createEffect(function(a1_2)
                    -- Line: 180
                    -- upvalues: u364 (upval), a2 (upval), a1 (upval), a3 (upval), GuiService (upval), a4 (upval)
                    -- upvalues: u1 (ref), UserInputService (upval), u0 (val), FocusUtils (upval), a5 (upval)
                    local v1 = u364.getChatInputBarFocused(a1_2)
                    local current = if not a2.current then a1.current else a2.current
                    local v2 = current or a3.current

                    if not v2 then
                        return
                    end

                    if v1 then
                        GuiService:SetMenuIsOpen(true, "ExperienceChat")
                        a4()

                        GuiService.SelectedCoreObject = v2

                        if u1 then
                            return
                        end

                        u1 = UserInputService.InputBegan:Connect(function(a1)
                            -- Line: 199
                            -- upvalues: u0 (upval), FocusUtils (upval), u364 (upval)
                            if a1 and u0[a1.KeyCode] then
                                FocusUtils.FocusOnChrome(
                                    function() -- Line: 202; upvalues: u364 (upval)
                                        u364.unfocusChatInputBar()
                                    end,
                                    "chat"
                                )
                            end
                        end)

                        return
                    end

                    if GuiService.MenuIsOpen then
                        GuiService:SetMenuIsOpen(false, "ExperienceChat")
                        a5()

                        if u1 then
                            u1:Disconnect()

                            u1 = nil
                        end
                    end
                end)

                return function() -- Line: 218; upvalues: u5 (val), u1 (ref)
                    u5()

                    if u1 then
                        u1:Disconnect()

                        u1 = nil
                    end
                end
            end,
            {}
        )
        return
    end

    if FFlagChromeChatGamepadSupportFix then
        local useEffect_2 = React.useEffect
        local v1 = {a1.current, a2.current}

        useEffect_2(
            function()
                -- Line: 228
                -- upvalues: a2 (val), a1 (val), FFlagEnableConsoleExpControls (upval), GuiService (upval), a4 (val)
                -- upvalues: onChatInputBarFocusLost (upval), a5 (val), ActionBindableEvent (upval)
                local u0 = nil
                local u1 = nil
                local u8 = ActionBindableEvent.Event:Connect(function(a1_2)
                    -- Line: 232
                    -- upvalues: a2 (upval), a1 (upval), FFlagEnableConsoleExpControls (upval), GuiService (upval)
                    -- upvalues: a4 (upval), u1 (ref), u0 (ref), onChatInputBarFocusLost (upval), a5 (upval)
                    local current = if not a2.current then a1.current else a2.current

                    if FFlagEnableConsoleExpControls and a1_2.type == "ChatTopBarFocusSelect" and current then
                        GuiService:SetMenuIsOpen(true, "ExperienceChat")
                        a4()

                        GuiService.SelectedCoreObject = current
                        u1 = task.delay(
                            0,
                            function()
                                -- Line: 244
                                -- upvalues: u1 (upval), u0 (upval), onChatInputBarFocusLost (upval), a1_2 (val)
                                -- upvalues: a5 (upval)
                                u1 = nil

                                if u0 then
                                    u0:Disconnect()
                                end

                                u0 = onChatInputBarFocusLost(a1_2.onSelectionLost, a1_2.keybinds, a5)
                            end
                        )
                    end
                end)

                return function() -- Line: 258; upvalues: u8 (val), u1 (ref), u0 (ref)
                    u8:disconnect()

                    if u1 then
                        task.cancel(u1)

                        u1 = nil
                    end

                    if u0 then
                        u0:Disconnect()

                        u0 = nil
                    end
                end
            end,
            v1
        )
    end
end

return (React.memo(
    (Localization.connect(function(a1) -- Line: 1925; upvalues: getOtherDisplayNameInWhisperChannel (val)
        local v1 = nil

        if a1.targetTextChannel then
            local v2

            for k, v in pairs({
                RBXTeam = "CoreScripts.TextChat.TeamChat.PrefixText",
                RBXWhisper = "CoreScripts.TextChat.WhisperChat.PrefixText.Outgoing",
            }) do
                if string.match(a1.targetTextChannel.Name, k) then
                    if k ~= "RBXWhisper" then
                        v1 = v
                    else
                        v2 = getOtherDisplayNameInWhisperChannel(a1.targetTextChannel, a1.localPlayer)

                        if v2 then
                            v1 = {v, {RBX_NAME = v2}}
                        end
                    end
                end
            end
        end

        return {targetTextChannelDisplayName = v1}
    end)(function(a1)
        -- Line: 274
        -- upvalues: React (val), FFlagExpChatUseUnifiedTooltipStore (val), GetChatTooltipStore (val), u293 (val)
        -- upvalues: u338 (val), useSendTelemetry (val), FFlagExpChatEmojiDropdownDismissAnalytics (val)
        -- upvalues: ReactFocusNavigation (val), SignalsReact (val), u364 (val), GetMessagesStore (val)
        -- upvalues: FFlagExpChatPresetChatEnabled (val), GetPresetChatStore (val), FFlagExpChatTabShortcutNav (val)
        -- upvalues: useFocusInputBar (val), useInputBarTabNavigation (val), Signals (val), TextChatService (val)
        -- upvalues: u370 (ref), AutocompleteText (val), initializeCommands (val)
        -- upvalues: getEnableChatInputBarConfigurationAutocompleteEnabled (val), u369 (ref), initializeEmojis (val)
        -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), u371 (ref), initializeGlobalCommands (val)
        -- upvalues: initialCommands (val), u108 (val), FFlagExpChatDictation (val)
        -- upvalues: FFlagExpChatPresetChatGamepadEnabled (val), GuiService (val)
        -- upvalues: FFlagExpChatPresetChatAutocompleteAnalyticsEnabled (val), usePresetAutocompleteAnalytics (val)
        -- upvalues: PresetSearch (val), u367 (val), sendPreset (val), ExpChatShared (val), Constants (val)
        -- upvalues: FFlagExpChatAutocompleteDropdownRedesign (val), FFlagExpChatPresetChatAutocompleteEnabled (val)
        -- upvalues: PresetEntryText (val), u321 (val), FFlagExpChatFixDevTextBoxReset (val), u245 (val)
        -- upvalues: IXPServiceWrapper (val), u251 (val), FFlagExpChatBackspaceExitsTargetChannelInGlobalTabs (val)
        -- upvalues: FFlagExpChatFixBackspaceNilTargetChannel (val), Config (val)
        -- upvalues: FFlagExpChatReleaseFocusClosesAutocomplete (val), Players (val)
        -- upvalues: FFlagEnableConsoleExpControls (val), FFlagChromeChatGamepadSupportFix (val)
        -- upvalues: onChatInputBarFocusLost (val), ActionBindableEvent (val), useEffectChatInputBarFocus (val)
        -- upvalues: FFlagExpChatUniverseChatPresetEnabled (val), u281 (val)
        -- upvalues: ExpChatPresetChatAutocompleteExperimentation (val), sortCommandResultsCallback (val)
        -- upvalues: sortEmojiResultsCallback (val), List (val), u372 (ref), RBXTeamCommand (val), u373 (ref)
        -- upvalues: RBXWhisperCommand (val), u315 (val), autoCastCommand (val), Promise (val), useCursor (val)
        -- upvalues: u257 (val), u263 (val), u269 (val), u275 (val), FFlagExpChatPresetAutocompleteIxpGated (val)
        -- upvalues: useInterpolatedClientSettings (val), FFlagExpChatNewInputBar (val), AutocompleteDropdown (val)
        -- upvalues: setTransparency (val), FFlagExpChatEmojiDropdownShowAnalytics (val)
        -- upvalues: FFlagExpChatNewInputBarDictation (val), ChatInputBarV2Dictation (val), ChatInputBarV2 (val)
        -- upvalues: DictationInputBar (val), ChannelChip (val), FFlagExpChatChannelChipMaxWidth (val)
        -- upvalues: ImageSetLabel (val), Images (val)
        local v1, v2, v3
        local u4 = React.useRef("")

        if FFlagExpChatUseUnifiedTooltipStore then
            local setIsChatInputBarVisible = GetChatTooltipStore(false).setIsChatInputBarVisible
            local useEffect = React.useEffect
            local v4 = {a1.visible, setIsChatInputBarVisible}

            useEffect(
                function() -- Line: 282; upvalues: a1 (val), setIsChatInputBarVisible (val)
                    if a1.visible == nil then
                        setIsChatInputBarVisible(true)
                    else
                        setIsChatInputBarVisible(a1.visible)
                    end

                    return function() -- Line: 291; upvalues: setIsChatInputBarVisible (upval)
                        setIsChatInputBarVisible(false)
                    end
                end,
                v4
            )
        end

        local u24, u25 = React.useState("")
        local v5, v6 = React.useState(0)
        local u31 = v5
        local u32 = v6
        v5, v6 = React.useState(0)
        local u38 = v5
        local u39 = v6
        local u45 = if not u293 then nil else React.useRef(false)
        local u49, u50 = React.useState(false)
        local v7 = React.useState(true)
        local v8, u60 = React.useBinding(0)
        local u64 = React.useRef(false)
        local u68 = React.useRef(nil)
        local u72 = React.useRef(nil)
        local u78 = if not u338 then
            nil
        else
            useSendTelemetry({enabled = u338, textBoxRef = u68, customTextBoxRef = u72})
        local v9 = React.useRef(nil)
        local u86 = React.useRef(nil)
        local u93 = nil

        if FFlagExpChatEmojiDropdownDismissAnalytics then
            u93 = React.useRef(nil)
        end

        local u97 = React.useRef(nil)
        local u101 = React.useRef(nil)
        local u105 = React.useRef(false)
        local u108_2 = ReactFocusNavigation.useFocusGuiObject()
        local u113 = SignalsReact.useSignalState(u364.getChatInputBarFocused)
        local u120 = SignalsReact.useSignalState((GetMessagesStore(false)).getCanLocalUserChat)
        local u129 = if not FFlagExpChatPresetChatEnabled then
            nil
        else
            SignalsReact.useSignalState(GetPresetChatStore(false).getIsTrayOpen)
        local v10 = if not FFlagExpChatPresetChatEnabled then
            nil
        else
            SignalsReact.useSignalState(GetPresetChatStore(false).getIsEnabled)
        local u142 = React.useRef(false)
        local useEffect_2 = React.useEffect
        local v11 = {
            if a1.chatInputBarSettings.TextBox == nil then
                "nil"
            else
                a1.chatInputBarSettings.TextBox,
        }

        useEffect_2(
            function() -- Line: 357; upvalues: u72 (val), a1 (val)
                u72.current = a1.chatInputBarSettings.TextBox
            end,
            v11
        )

        local focus = nil

        if FFlagExpChatTabShortcutNav then
            local v12 = if a1.chatInputBarSettings.TextBox == nil then u68 else u72
            focus = useFocusInputBar(v12).focus

            useInputBarTabNavigation(v12, a1.userInputService)
        end

        local v13 = {focus}
        React.useEffect(
            function()
                -- Line: 375
                -- upvalues: FFlagExpChatTabShortcutNav (upval), Signals (upval), u364 (upval), focus (ref)
                if not FFlagExpChatTabShortcutNav then
                    return
                end

                return Signals.createEffect(function(a1) -- Line: 379; upvalues: u364 (upval), focus (upval)
                    local v1 = u364.getChatInputBarFocusRequestTime(a1)

                    if v1 == nil then
                        return
                    end

                    if os.clock() - v1 <= 5 then
                        focus()
                    end

                    u364.clearChatInputBarFocusRequest()
                end)
            end,
            v13
        )

        React.useEffect(
            function()
                -- Line: 392
                -- upvalues: a1 (val), TextChatService (upval), u370 (upval), AutocompleteText (upval)
                -- upvalues: initializeCommands (upval), getEnableChatInputBarConfigurationAutocompleteEnabled (upval)
                -- upvalues: u369 (upval), initializeEmojis (upval), GetFFlagTextChatEnableUniverseChatTabs (upval)
                -- upvalues: u371 (upval), initializeGlobalCommands (upval), initialCommands (upval)
                if not a1.autocompleteEnabled then
                    return
                end

                local u2 = {}
                local u8 = TextChatService.DescendantAdded:Connect(function(a1)
                    -- Line: 397
                    -- upvalues: u370 (upval), AutocompleteText (upval), initializeCommands (upval), u2 (val)
                    -- types: a1: userdata
                    if a1:IsA("TextChatCommand") and string.sub(a1.PrimaryAlias, 1, 1) == "/" then
                        u370 = AutocompleteText.new(initializeCommands)
                        table.insert(
                            u2,
                            ((a1:GetPropertyChangedSignal("AutocompleteVisible")):Connect(function()
                                -- Line: 403
                                -- upvalues: u370 (upval), AutocompleteText (upval), initializeCommands (upval)
                                u370 = AutocompleteText.new(initializeCommands)
                            end))
                        )
                    end
                end)
                local u14 = TextChatService.DescendantRemoving:Connect(function(a1)
                    -- Line: 410
                    -- upvalues: u370 (upval), AutocompleteText (upval), initializeCommands (upval)
                    -- types: a1: userdata
                    if a1:IsA("TextChatCommand") and string.sub(a1.PrimaryAlias, 1, 1) == "/" then
                        u370 = AutocompleteText.new(initializeCommands)
                    end
                end)

                if getEnableChatInputBarConfigurationAutocompleteEnabled() then
                    u370 = AutocompleteText.new(initializeCommands)
                    u369 = AutocompleteText.new(initializeEmojis)

                    if GetFFlagTextChatEnableUniverseChatTabs() then
                        u371 = AutocompleteText.new(initializeGlobalCommands)
                    end

                    local v1 = initialCommands()

                    if v1 then
                        for i, j in v1 do
                            table.insert(
                                u2,
                                ((j:GetPropertyChangedSignal("AutocompleteVisible")):Connect(function()
                                    -- Line: 427
                                    -- upvalues: u370 (upval), AutocompleteText (upval), initializeCommands (upval)
                                    u370 = AutocompleteText.new(initializeCommands)
                                end))
                            )
                        end
                    end
                end

                return function() -- Line: 435; upvalues: u14 (val), u8 (val), u2 (val)
                    if u14 then
                        u14:Disconnect()
                    end

                    u8:Disconnect()

                    for i, v in ipairs(u2) do
                        v:Disconnect()
                    end

                    table.clear(u2)
                end
            end,
            {}
        )

        local useCallback = React.useCallback
        v13 = {}
        local current = u72.current
        local canLocalUserChat_2 = a1.canLocalUserChat
        local isGlobalChatTabActive = a1.isGlobalChatTabActive
        local v14 = a1.onSendChat or false
        local v15 = a1.onSendGlobalChat or false
        local v16 = a1.targetTextChannel or false
        local targetTextChannelDisplayName = a1.targetTextChannelDisplayName
        local consumeOnSend = if not u78 then false else u78.consumeOnSend
        v13[1] = u24
        v13[2] = current
        v13[3] = u120
        v13[4] = canLocalUserChat_2
        v13[5] = isGlobalChatTabActive
        v13[6] = v14
        v13[7] = v15
        v13[8] = v16
        v13[9] = targetTextChannelDisplayName
        v13[10] = consumeOnSend
        local u278 = useCallback(
            function()
                -- Line: 448
                -- upvalues: u108 (upval), u24 (val), u120 (val), u64 (val), u68 (val), u72 (val), u78 (val)
                -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), a1 (val), FFlagExpChatDictation (upval)
                -- upvalues: u25 (val), FFlagExpChatPresetChatGamepadEnabled (upval), GuiService (upval), u105 (val)
                u108:trace("onSendActivated with input text: '{}'", u24)

                local v1 = u120

                if u64.current and v1 then
                    if not u68.current and not u72.current then
                        u108:debug("onSendActivated could not send message because textBoxRef.current was nil")
                        return
                    end

                    local Text = if not u72.current then
                        u68.current.Text
                    else
                        u72.current.Text
                    local v2 = if not u78 then nil else u78.consumeOnSend(Text)
                    local onSendGlobalChat = if not GetFFlagTextChatEnableUniverseChatTabs() then
                        a1.onSendChat
                    else
                        if not a1.isGlobalChatTabActive then
                            a1.onSendChat
                        else
                            if not a1.onSendGlobalChat then
                                a1.onSendChat
                            else
                                a1.onSendGlobalChat

                    if not onSendGlobalChat or string.find(Text, "%S") == nil then
                        u108:debug("onSendActivated could not send message. text: '{}' canLocalUserChat: {}", Text, v1)
                    elseif not FFlagExpChatDictation then
                        onSendGlobalChat(Text)
                    else
                        onSendGlobalChat(Text, v2, v2 ~= nil)
                    end

                    if u72.current then
                        u72.current.Text = ""
                        u72.current:ReleaseFocus()
                    end

                    if u68.current then
                        u68.current.Text = ""
                        u68.current:ReleaseFocus()
                    end

                    u25("")

                    if FFlagExpChatPresetChatGamepadEnabled then
                        local current = u72.current or u68.current

                        if current then
                            GuiService.SelectedCoreObject = current
                        end
                    end

                    if a1.targetTextChannel and a1.targetTextChannelDisplayName ~= "" then
                        u105.current = true
                        return
                    end

                    return
                end

                u108:debug("onSendActivated could not send message. isMounted: {} canLocalUserChat: {}", tostring(u64.current), v1)
            end,
            v13
        )

        if not u338 then
            v11 = nil
        else
            local useCallback_2 = React.useCallback
            local v17 = {}
            local current_2 = u72.current
            local canLocalUserChat_3 = a1.canLocalUserChat
            local isGlobalChatTabActive_2 = a1.isGlobalChatTabActive
            v14 = a1.onSendChat or false
            v15 = a1.onSendGlobalChat or false
            v16 = a1.targetTextChannel or false
            v17[1] = current_2
            v17[2] = u120
            v17[3] = canLocalUserChat_3
            v17[4] = isGlobalChatTabActive_2
            v17[5] = v14
            v17[6] = v15
            v17[7] = v16
            v17[8] = a1.targetTextChannelDisplayName
            v11 = useCallback_2(
                function(a1_2)
                    -- Line: 535
                    -- upvalues: u120 (val), u64 (val), GetFFlagTextChatEnableUniverseChatTabs (upval), a1 (val)
                    -- upvalues: u72 (val), u68 (val), u25 (val), FFlagExpChatPresetChatGamepadEnabled (upval)
                    -- upvalues: GuiService (upval), u105 (val)
                    -- types: a1_2: table?
                    if u64.current and u120 then
                        local textSent = a1_2 and a1_2.textSent or ""
                        local onSendGlobalChat = if not GetFFlagTextChatEnableUniverseChatTabs() then
                            a1.onSendChat
                        else
                            if not a1.isGlobalChatTabActive then
                                a1.onSendChat
                            else
                                if not a1.onSendGlobalChat then
                                    a1.onSendChat
                                else
                                    a1.onSendGlobalChat

                        if onSendGlobalChat and string.find(textSent, "%S") ~= nil then
                            onSendGlobalChat(textSent, a1_2, true)
                        end

                        if u72.current then
                            u72.current.Text = ""
                            u72.current:ReleaseFocus()
                        end

                        if u68.current then
                            u68.current.Text = ""
                            u68.current:ReleaseFocus()
                        end

                        u25("")

                        if FFlagExpChatPresetChatGamepadEnabled then
                            local current = u72.current or u68.current

                            if current then
                                GuiService.SelectedCoreObject = current
                            end
                        end

                        if a1.targetTextChannel and a1.targetTextChannelDisplayName ~= "" then
                            u105.current = true
                        end
                    end
                end,
                v17
            )
        end

        local recordPresetChosen = nil

        if FFlagExpChatPresetChatAutocompleteAnalyticsEnabled then
            recordPresetChosen = usePresetAutocompleteAnalytics({
                isFocused = u49,
                autocompleteEnabled = a1.autocompleteEnabled,
                autocompleteDropdownReducer = a1.autocompleteDropdownReducer,
            }).recordPresetChosen
        end

        local function sendSelectedPreset(a1_2)
            -- Line: 592
            -- upvalues: GetPresetChatStore (upval), PresetSearch (upval), u108 (upval), u367 (upval)
            -- upvalues: sendPreset (upval), a1 (val), ExpChatShared (upval), Constants (upval)
            -- upvalues: FFlagExpChatPresetChatAutocompleteAnalyticsEnabled (upval)
            -- types: a1_2: string
            local v1 = GetPresetChatStore(false)
            local v2 = PresetSearch.getPresetIdForValue(v1, a1_2)

            if v2 == nil then
                u108:warning("Could not resolve a preset id for autocomplete entry '{}'; skipping send.", a1_2)
                return
            end

            v1.setPresetCooldownEndsAt(os.clock() + u367)

            local v3 = sendPreset(v2, a1.targetTextChannel)

            if v3 ~= "Sent" then
                v1.setPresetCooldownEndsAt(nil)
                u108:warning("Could not send preset {} from autocomplete: {}", v2, v3)

                return
            end

            local Analytics = ExpChatShared.Analytics
            local ExpChatPresetActionConfig = ExpChatShared.Analytics.ExpChatPresetActionConfig
            local v4 = {event_type = Constants.Analytics.EventTypes.Click}
            local AutocompleteDropdown = if not FFlagExpChatPresetChatAutocompleteAnalyticsEnabled then
                Constants.Analytics.Components.PresetAutocomplete
            else
                Constants.Analytics.Components.AutocompleteDropdown
            v4.component = AutocompleteDropdown
            v4.preset_id = v2

            Analytics:TelemetryLogEvent(ExpChatPresetActionConfig, v4, if not FFlagExpChatPresetChatAutocompleteAnalyticsEnabled then ExpChatShared.Analytics.DefaultStandardizedFields else Constants.Analytics.ExtendedStandardizedFields)
        end

        local useCallback_3 = React.useCallback
        local v18 = {}
        v16 = u31
        local autocompleteDropdownActivated = a1.autocompleteDropdownActivated
        local autocompleteDropdownDeactivated = a1.autocompleteDropdownDeactivated
        local autocompleteDropdownReducer = a1.autocompleteDropdownReducer
            and a1.autocompleteDropdownReducer.autocompleteType
        local autocompleteDropdownResultsChanged = a1.autocompleteDropdownResultsChanged
        local v19 = if not FFlagExpChatPresetChatAutocompleteEnabled then
            nil
        else
            a1.targetTextChannel or false
        local TextSize = if not FFlagExpChatPresetChatAutocompleteEnabled then
            nil
        else
            a1.chatInputBarSettings.TextSize
        local autocompleteDropdownReducer_2 = if not FFlagExpChatAutocompleteDropdownRedesign then
            nil
        else
            a1.autocompleteDropdownReducer and a1.autocompleteDropdownReducer.results
        v18[1] = u113
        v18[2] = u108_2
        v18[3] = v7
        v18[4] = v16
        v18[5] = autocompleteDropdownActivated
        v18[6] = autocompleteDropdownDeactivated
        v18[7] = autocompleteDropdownReducer
        v18[8] = autocompleteDropdownResultsChanged
        v18[9] = v19
        v18[10] = TextSize
        v18[11] = if not FFlagExpChatPresetChatAutocompleteAnalyticsEnabled then nil else recordPresetChosen
        v18[12] = if not FFlagExpChatEmojiDropdownDismissAnalytics then nil else u93
        v18[13] = autocompleteDropdownReducer_2
        local u515 = useCallback_3(
            function(a1_2)
                -- Line: 630
                -- upvalues: FFlagExpChatAutocompleteDropdownRedesign (upval), a1 (val)
                -- upvalues: FFlagExpChatPresetChatAutocompleteEnabled (upval), PresetEntryText (upval)
                -- upvalues: FFlagExpChatPresetChatAutocompleteAnalyticsEnabled (upval), recordPresetChosen (ref)
                -- upvalues: FFlagExpChatEmojiDropdownDismissAnalytics (upval), u93 (ref), u72 (val), u68 (val)
                -- upvalues: u31 (ref), u25 (val), u64 (val), u293 (upval), u45 (val), u113 (val), u108_2 (val)
                -- upvalues: u321 (upval), sendSelectedPreset (val), u108 (upval)
                local v1 = if not FFlagExpChatAutocompleteDropdownRedesign then
                    nil
                else
                    a1.autocompleteDropdownReducer.results[a1_2.Parent.LayoutOrder]
                local v2 = if not FFlagExpChatPresetChatAutocompleteEnabled then
                    nil
                else
                    if a1.autocompleteDropdownReducer.autocompleteType ~= "presets" then
                        nil
                    else
                        if not FFlagExpChatAutocompleteDropdownRedesign then
                            PresetEntryText.undecorate(a1_2.TextLabel.Text, a1.chatInputBarSettings.TextSize)
                        else
                            v1

                if FFlagExpChatPresetChatAutocompleteAnalyticsEnabled
                    and recordPresetChosen ~= nil
                    and v2 ~= nil then
                    recordPresetChosen(v2)
                end

                if FFlagExpChatEmojiDropdownDismissAnalytics
                    and u93
                    and a1.autocompleteDropdownReducer.autocompleteType == "emojis" then
                    u93.current = if not FFlagExpChatAutocompleteDropdownRedesign then
                        a1_2.TextLabel.Text
                    else
                        v1
                end

                a1.autocompleteDropdownActivated(false)
                a1.autocompleteDropdownResultsChanged({})

                local current = if not u72.current then u68.current else u72.current

                if not current then
                    u108:error("Could not find textBox")
                    return
                end

                local Text_2 = current.Text
                local v3 = string.sub(Text_2, 1, u31 - 1)
                local v4 = string.sub(Text_2, u31, #Text_2)

                if FFlagExpChatPresetChatAutocompleteEnabled and v2 ~= nil then
                    v4 = ""
                end

                local v5 = ""

                if a1.autocompleteDropdownReducer.autocompleteType == "emojis" then
                    v5 = string.gsub(v3, ":[^:]*$", a1_2.EmojiLabel.Text)
                elseif a1.autocompleteDropdownReducer.autocompleteType == "commands" then
                    v5 = string.gsub(v3, "(/.*)", if not FFlagExpChatAutocompleteDropdownRedesign then a1_2.TextLabel.Text else v1)
                end

                if v4 ~= "" then
                    v5 = v5 .. v4
                end

                current.Text = v5
                u25(v5)

                if u64.current then
                    if u293 and u45 and not current:IsFocused() then
                        u45.current = true
                    end

                    current:CaptureFocus()

                    if u113 then
                        u108_2(current)
                    end

                    if v4 ~= "" and not u321 then
                        current.CursorPosition = #v5 - #v4 + 1
                    end
                end

                a1.autocompleteDropdownDeactivated()

                if FFlagExpChatPresetChatAutocompleteEnabled and v2 ~= nil then
                    sendSelectedPreset(v2)
                end
            end,
            v18
        )
        local useEffect_5 = React.useEffect
        local v20 = if not FFlagExpChatFixDevTextBoxReset then
            {a1.shouldFocusChatInputBar, u72.current}
        else
            {a1.shouldFocusChatInputBar}

        useEffect_5(
            function() -- Line: 757; upvalues: u64 (val), u72 (val), u68 (val), u108 (upval)
                if u64.current then
                    local current = if not u72.current then u68.current else u72.current

                    if current then
                        current:CaptureFocus()
                        return
                    end

                    u108:error("Could not focus chat input bar because textBox not found")
                end
            end,
            v20
        )

        if FFlagExpChatPresetChatEnabled then
            v20 = {u129}
            React.useEffect(
                function() -- Line: 773; upvalues: u129 (val), u72 (val), u68 (val)
                    if not u129 then
                        return
                    end

                    local current = if not u72.current then u68.current else u72.current

                    if current and current:IsFocused() then
                        current:ReleaseFocus()
                    end
                end,
                v20
            )
        end

        React.useEffect(
            function()
                -- Line: 784
                -- upvalues: u108 (upval), u64 (val), u245 (upval), IXPServiceWrapper (upval), u251 (upval)
                u108:trace("Mounted")

                u64.current = true

                if u245 then
                    IXPServiceWrapper:LogUserLayerExposure(u251)
                end

                return function() -- Line: 792; upvalues: u108 (upval), u64 (upval)
                    u108:trace("Unmounting")

                    u64.current = false
                end
            end,
            {}
        )

        local useEffect_8 = React.useEffect
        v20 = {u72.current}

        useEffect_8(
            function() -- Line: 798; upvalues: a1 (val), u72 (val), u68 (val), u32 (ref)
                local u18 = nil

                if a1.autocompleteEnabled then
                    local current = if not u72.current then u68.current else u72.current

                    if current then
                        u18 = (current:GetPropertyChangedSignal("CursorPosition")):Connect(function()
                            -- Line: 803
                            -- upvalues: current (val), u32 (upval)
                            local CursorPosition = current.CursorPosition

                            if CursorPosition and CursorPosition ~= -1 then
                                u32(CursorPosition)
                            end
                        end)
                    end
                end

                return function() -- Line: 812; upvalues: u18 (ref)
                    if u18 then
                        u18:Disconnect()
                    end
                end
            end,
            v20
        )

        local useEffect_9 = React.useEffect
        v20 = {a1.userInputService, a1.autocompleteDropdownReducer}

        useEffect_9(
            function() -- Line: 820; upvalues: a1 (val), u101 (val)
                if not a1.autocompleteEnabled then
                    return function() -- Line: 852
                    end
                end

                u101.current = a1.userInputService.InputBegan:connect(function(a1_2, a2)
                    -- Line: 822
                    -- upvalues: a1 (upval)
                    local activated = a1.autocompleteDropdownReducer.activated
                        and (Enum.KeyCode.Up or Enum.KeyCode.Down)

                    if activated then
                        if a1_2
                            and a1_2.KeyCode == Enum.KeyCode.Up
                            and 1 < a1.autocompleteDropdownReducer.selectedIndex then
                            a1.autocompleteDropdownSelectionChanged(a1.autocompleteDropdownReducer.selectedIndex - 1)
                        end

                        if a1_2
                            and a1_2.KeyCode == Enum.KeyCode.Down
                            and a1.autocompleteDropdownReducer.selectedIndex
                                < #a1.autocompleteDropdownReducer.results then
                            a1.autocompleteDropdownSelectionChanged(a1.autocompleteDropdownReducer.selectedIndex + 1)
                        end
                    end
                end)

                return function() -- Line: 844; upvalues: u101 (upval)
                    local current = u101.current

                    if current and current.Connected then
                        current:Disconnect()
                    end

                    u101.current = nil
                end
            end,
            v20
        )

        local useEffect_10 = React.useEffect
        v20 = {
            a1.userInputService,
            u72.current,
            a1.isChannelBarVisible,
            a1.targetTextChannelDisplayName,
            a1.resetTargetChannel,
            if not FFlagExpChatBackspaceExitsTargetChannelInGlobalTabs then
                nil
            else
                a1.developerChannelTabsEnabled,
            if not FFlagExpChatFixBackspaceNilTargetChannel then nil else a1.isGlobalChatTabActive,
        }

        useEffect_10(
            function()
                -- Line: 856
                -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), a1 (val)
                -- upvalues: FFlagExpChatBackspaceExitsTargetChannelInGlobalTabs (upval), u97 (val), u72 (val)
                -- upvalues: u68 (val), u105 (val), FFlagExpChatFixBackspaceNilTargetChannel (upval), u108 (upval)
                -- upvalues: u24 (val)
                local v1 = GetFFlagTextChatEnableUniverseChatTabs()
                    and not a1.developerChannelTabsEnabled
                local u13 = if not FFlagExpChatBackspaceExitsTargetChannelInGlobalTabs then
                    not a1.isChannelBarVisible
                else
                    not a1.isChannelBarVisible or v1
                u97.current = a1.userInputService.InputEnded:connect(function(a1_2, a2)
                    -- Line: 864
                    -- upvalues: u72 (upval), u68 (upval), a1 (upval), u105 (upval), u13 (val)
                    -- upvalues: FFlagExpChatFixBackspaceNilTargetChannel (upval), u108 (upval), u24 (upval)
                    local current = if not u72.current then
                        u68.current
                            and u68.current:IsFocused()
                                and a1_2 and a1_2.KeyCode == Enum.KeyCode.Backspace
                    else
                        u72.current
                            and u72.current:IsFocused()
                                and a1_2 and a1_2.KeyCode == Enum.KeyCode.Backspace

                    if current then
                        local v1 = (a1.targetTextChannelDisplayName or "") ~= ""

                        if u105.current
                            and u13
                            and (if not FFlagExpChatFixBackspaceNilTargetChannel then true else v1) then
                            a1.resetTargetChannel(if not FFlagExpChatFixBackspaceNilTargetChannel then nil else a1.isGlobalChatTabActive)
                            u108:debug("ChatInputBar ChatInputBarResetTargetChannel()")

                            u105.current = false

                            return
                        end

                        if u24 == ""
                            and (if not FFlagExpChatFixBackspaceNilTargetChannel then
                                a1.targetTextChannelDisplayName ~= ""
                            else
                                v1) then
                            u105.current = true
                        end
                    end
                end)

                return function() -- Line: 905; upvalues: u97 (upval)
                    local current = u97.current

                    if current and current.Connected then
                        current:Disconnect()
                    end

                    u97.current = nil
                end
            end,
            v20
        )

        local useEffect_11 = React.useEffect
        v20 = {
            a1.isChatHotkeyEnabled,
            a1.devDefinedFocusKeyCode,
            u142.current,
            u72.current,
        }

        useEffect_11(
            function() -- Line: 923; upvalues: a1 (val), Config (upval), u72 (val), u68 (val), u142 (val)
                local contextActionService = a1.contextActionService
                local Keyboard = Enum.UserInputType.Keyboard

                contextActionService:BindCoreAction(
                    "FocusChat",
                    function(a1_2, a2, a3)
                        -- Line: 924
                        -- upvalues: a1 (upval), Config (upval), u72 (upval), u68 (upval), u142 (upval)
                        -- types: a1_2: string, a3: userdata
                        if a1.isChatHotkeyEnabled and a3 then
                            if a3.KeyCode ~= Config.ChatInputBarDefaultFocusKeyCode
                                and a3.KeyCode ~= a1.devDefinedFocusKeyCode then
                                return Enum.ContextActionResult.Pass
                            end

                            local current = if not u72.current then u68.current else u72.current

                            if current
                                and a2 == Enum.UserInputState.Begin
                                and current
                                and not current:IsFocused() then
                                task.delay(
                                    0,
                                    function() -- Line: 946; upvalues: current (val)
                                        current:CaptureFocus()
                                    end
                                )

                                a1.focusChatHotKeyActivated()

                                u142.current = true

                                return Enum.ContextActionResult.Sink
                            end
                        end

                        return Enum.ContextActionResult.Pass
                    end,
                    false,
                    Keyboard
                )

                return function() -- Line: 970; upvalues: a1 (upval)
                    a1.contextActionService:UnbindCoreAction("FocusChat")
                end
            end,
            v20
        )

        local function v21(a1) -- Line: 977; upvalues: TextChatService (upval); types: a1: boolean
            local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

            if ChatInputBarConfiguration then
                ChatInputBarConfiguration.IsFocusedWrite = a1
            end
        end

        local useCallback_4 = React.useCallback
        v14 = {a1.onFocus}
        local u770 = useCallback_4(
            function()
                -- Line: 984
                -- upvalues: u50 (val), a1 (val), TextChatService (upval), u293 (upval), u45 (val)
                -- upvalues: ExpChatShared (upval), Constants (upval)
                u50(true)
                a1.onFocus()

                local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                if ChatInputBarConfiguration then
                    ChatInputBarConfiguration.IsFocusedWrite = true
                end

                if u293 and u45 then
                    if u45.current then
                        u45.current = false
                        return
                    end

                    ExpChatShared.Analytics:TelemetryLogEvent(
                        ExpChatShared.Analytics.ExpChatPresetActionConfig,
                        {
                            event_type = Constants.Analytics.EventTypes.Click,
                            component = Constants.Analytics.Components.MainInputBar,
                        },
                        Constants.Analytics.ExtendedStandardizedFields
                    )
                end
            end,
            v14
        )
        local u821 = React.useCallback(function(a1_2, a2, a3)
            -- Line: 1008
            -- upvalues: u108 (upval), u86 (val), a1 (val), FFlagExpChatPresetChatAutocompleteEnabled (upval)
            -- upvalues: u515 (val), u278 (val), u64 (val), u72 (val), u68 (val), u31 (ref), u293 (upval), u45 (val)
            -- upvalues: u321 (upval), FFlagExpChatReleaseFocusClosesAutocomplete (upval), u50 (val)
            -- upvalues: TextChatService (upval), u142 (val), Players (upval)
            -- types: a2: boolean, a3: userdata
            local ChatInputBarConfiguration, LocalPlayer, TextBox, X, X_2, Y, Y_2, current, current_2, v1, v2, v3
            local dispatch = 0

            while true do
                if dispatch < 28 then
                    if dispatch < 15 then
                        if dispatch < 6 then
                            if not (dispatch < 3) then
                                dispatch = if dispatch < 4 then
                                    if a3.KeyCode ~= Enum.KeyCode.KeypadEnter then 20 else 4
                                else
                                    if dispatch < 5 then
                                        if not a1.autocompleteEnabled then 16 else 5
                                    else
                                        if not current then 16 else 6
                            elseif dispatch < 1 then
                                u108:debug("Focus lost with enter: {}", (tostring(a2)))

                                current = u86.current
                                dispatch = if a2 then 4 else 1
                            else
                                dispatch = if dispatch < 2 then
                                    if not a3 then 20 else 2
                                else
                                    if a3.KeyCode == Enum.KeyCode.Return then 4 else 3
                            end
                        elseif dispatch < 9 then
                            dispatch = if dispatch < 7 then
                                if not a1.autocompleteDropdownReducer.activated then 16 else 7
                            else
                                if dispatch < 8 then
                                    if not (#a1.autocompleteDropdownReducer.results > 0) then 16 else 8
                                else
                                    if not FFlagExpChatPresetChatAutocompleteEnabled then 10 else 9
                        elseif dispatch < 10 then
                            dispatch = if not (0 < a1.autocompleteDropdownReducer.selectedIndex) then
                                16
                            else
                                10
                        else
                            if not (dispatch < 13) then
                                u515(i3.TextLabelButton)
                                return
                            end

                            local dispatchExit = nil

                            for i2, i3 in ipairs(current.ScrollBarFrame.ScrollViewFrame.ScrollView.OffsetFrame:GetChildren()) do
                                local dispatch2 = 11

                                while true do
                                    if not (dispatch2 < 12) then
                                        if i3.LayoutOrder
                                            ~= a1.autocompleteDropdownReducer.selectedIndex then
                                            break
                                        end

                                        u515(i3.TextLabelButton)

                                        return
                                    end

                                    if i3.ClassName ~= "Frame" then
                                        break
                                    else
                                        dispatch2 = 12
                                    end
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 15
                        end
                    elseif dispatch < 21 then
                        if dispatch < 18 then
                            if dispatch < 16 then
                                dispatch = 20
                            elseif dispatch < 17 then
                                u278()

                                dispatch = if not FFlagExpChatPresetChatAutocompleteEnabled then 20 else 17
                            else
                                dispatch = if not a1.autocompleteEnabled then 20 else 18
                            end
                        elseif dispatch < 19 then
                            dispatch = if a1.autocompleteDropdownReducer.autocompleteType
                                ~= "presets" then
                                20
                            else
                                19
                        elseif dispatch < 20 then
                            a1.autocompleteDropdownDeactivated()

                            dispatch = 20
                        else
                            dispatch = if not u64.current then 46 else 21
                        end
                    elseif dispatch < 24 then
                        dispatch = if dispatch < 22 then
                            if not a1.autocompleteEnabled then 45 else 22
                        else
                            if dispatch < 23 then
                                if not current then 45 else 23
                            else
                                if not a1.autocompleteDropdownReducer.activated then 45 else 24
                    elseif dispatch < 26 then
                        dispatch = if dispatch < 25 then
                            if not a3 then 43 else 25
                        else
                            if a3.KeyCode ~= Enum.KeyCode.Escape then 38 else 26
                    elseif dispatch < 27 then
                        a1.autocompleteDropdownActivated(false)

                        dispatch = if not u72.current then 28 else 27
                    else
                        current_2 = u72.current
                        dispatch = 29
                    end
                elseif dispatch < 40 then
                    if dispatch < 34 then
                        if dispatch < 31 then
                            if dispatch < 29 then
                                current_2 = u68.current
                                dispatch = 29
                            elseif dispatch < 30 then
                                dispatch = if not current_2 then 37 else 30
                            else
                                v1 = u31
                                dispatch = if not u293 then 34 else 31
                            end
                        elseif dispatch < 32 then
                            dispatch = if not u45 then 34 else 32
                        elseif dispatch < 33 then
                            dispatch = if current_2:IsFocused() then 34 else 33
                        else
                            u45.current = true
                            dispatch = 34
                        end
                    elseif dispatch < 37 then
                        if dispatch < 35 then
                            current_2:CaptureFocus()

                            dispatch = if u321 then 36 else 35
                        else
                            if not (dispatch < 36) then
                                return
                            end

                            current_2.CursorPosition = v1
                            dispatch = 36
                        end
                    elseif dispatch < 38 then
                        u108:error("Could not focus chat input bar because textBox not found")

                        dispatch = 46
                    elseif dispatch < 39 then
                        X = a3.Position.X
                        Y = a3.Position.Y
                        X_2 = current.AbsolutePosition.X
                        v2 = X_2 + current.AbsoluteSize.X
                        Y_2 = current.AbsolutePosition.Y
                        v3 = Y_2 + current.AbsoluteSize.Y
                        dispatch = if X < X_2 then 42 else 39
                    else
                        dispatch = if v2 < X then 42 else 40
                    end
                elseif dispatch < 46 then
                    if dispatch < 43 then
                        if dispatch < 41 then
                            dispatch = if Y < Y_2 then 42 else 41
                        elseif dispatch < 42 then
                            dispatch = if not (v3 < Y) then 46 else 42
                        else
                            a1.autocompleteDropdownActivated(false)

                            dispatch = 46
                        end
                    elseif dispatch < 44 then
                        dispatch = if not FFlagExpChatReleaseFocusClosesAutocomplete then 46 else 44
                    else
                        if dispatch < 45 then
                            a1.autocompleteDropdownActivated(false)
                        end

                        u50(false)

                        dispatch = 46
                    end
                elseif dispatch < 49 then
                    if dispatch < 47 then
                        a1.onUnfocus()

                        ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                        dispatch = if not ChatInputBarConfiguration then 48 else 47
                    elseif dispatch < 48 then
                        ChatInputBarConfiguration.IsFocusedWrite = false
                        dispatch = 48
                    else
                        dispatch = if not u142.current then 52 else 49
                    end
                elseif not (dispatch < 51) then
                    if not (dispatch < 52) then
                        return
                    end

                    u142.current = false
                    dispatch = 52
                elseif dispatch < 50 then
                    LocalPlayer = Players.LocalPlayer
                    dispatch = if not LocalPlayer then 51 else 50
                else
                    TextBox = Instance.new("TextBox")
                    TextBox.Visible = false
                    TextBox.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")

                    TextBox:CaptureFocus()
                    TextBox:ReleaseFocus()
                    TextBox:Destroy()

                    dispatch = 51
                end
            end
        end)
        local useEffect_12 = React.useEffect
        v16 = {u68.current, u72.current}

        useEffect_12(
            function()
                -- Line: 1140
                -- upvalues: FFlagEnableConsoleExpControls (upval), u72 (val), u68 (val)
                -- upvalues: FFlagChromeChatGamepadSupportFix (upval), GuiService (upval), u770 (val)
                -- upvalues: onChatInputBarFocusLost (upval), u821 (val), ActionBindableEvent (upval)
                local u0 = nil
                local u1 = nil
                local u8 = ActionBindableEvent.Event:Connect(function(a1)
                    -- Line: 1144
                    -- upvalues: FFlagEnableConsoleExpControls (upval), u72 (upval), u68 (upval)
                    -- upvalues: FFlagChromeChatGamepadSupportFix (upval), GuiService (upval), u770 (upval), u1 (ref)
                    -- upvalues: u0 (ref), onChatInputBarFocusLost (upval), u821 (upval)
                    local current = nil

                    if FFlagEnableConsoleExpControls then
                        current = if not u72.current then u68.current else u72.current
                    end

                    if a1.type == "ChatTopBarFocusActivated" then
                        if not FFlagEnableConsoleExpControls then
                            current = if not u72.current then u68.current else u72.current
                        end

                        if current then
                            task.delay(
                                0,
                                function() -- Line: 1155; upvalues: current (ref)
                                    current:CaptureFocus()
                                end
                            )
                        end
                    elseif not FFlagChromeChatGamepadSupportFix
                        and FFlagEnableConsoleExpControls
                        and a1.type == "ChatTopBarFocusSelect"
                        and current then
                        GuiService:SetMenuIsOpen(true, "ExperienceChat")
                        u770()

                        GuiService.SelectedCoreObject = current
                        u1 = task.delay(
                            0,
                            function()
                                -- Line: 1170
                                -- upvalues: u1 (upval), u0 (upval), onChatInputBarFocusLost (upval), a1 (val)
                                -- upvalues: u821 (upval)
                                u1 = nil

                                if u0 then
                                    u0:Disconnect()
                                end

                                u0 = onChatInputBarFocusLost(a1.onSelectionLost, a1.keybinds, u821)
                            end
                        )
                    end
                end)

                return function() -- Line: 1184; upvalues: u8 (val), u1 (ref), u0 (ref)
                    u8:disconnect()

                    if u1 then
                        task.cancel(u1)

                        u1 = nil
                    end

                    if u0 then
                        u0:Disconnect()

                        u0 = nil
                    end
                end
            end,
            v16
        )

        useEffectChatInputBarFocus(u68, u72, v9, u770, u821)

        local function handlePresetAutocomplete(a1_2, a2)
            -- Line: 1205
            -- upvalues: a1 (val), FFlagExpChatUniverseChatPresetEnabled (upval), PresetSearch (upval)
            -- upvalues: GetPresetChatStore (upval), u281 (upval), ExpChatPresetChatAutocompleteExperimentation (upval)
            -- upvalues: FFlagExpChatAutocompleteDropdownRedesign (upval)
            -- types: a1_2: string, a2: number
            if a2 < 1 then
                return
            end

            local v1 = string.sub(a1_2, 1, a2 - 1)
            local v2 = {}

            if a1.targetTextChannel ~= nil or FFlagExpChatUniverseChatPresetEnabled then
                v2 = PresetSearch.findMatchingPresets(GetPresetChatStore(false), v1, if not u281 then nil else ExpChatPresetChatAutocompleteExperimentation.getSearchVariant())
            end

            if #v2 == 0 then
                if a1.autocompleteDropdownReducer.autocompleteType == "presets" then
                    a1.autocompleteDropdownDeactivated()
                end

                return
            end

            a1.autocompleteDropdownTypeChanged("presets")
            a1.autocompleteDropdownActivated(true)
            a1.autocompleteDropdownResultsChanged(v2, if not FFlagExpChatAutocompleteDropdownRedesign then nil else v1)
            a1.autocompleteDropdownSelectionChanged(0)
        end

        local function handleAutocomplete(a1_2, a2, a3)
            -- Line: 1251
            -- upvalues: a1 (val), u371 (upval), u370 (upval), sortCommandResultsCallback (upval)
            -- upvalues: FFlagExpChatAutocompleteDropdownRedesign (upval), u369 (upval)
            -- upvalues: sortEmojiResultsCallback (upval), u38 (ref), List (upval), u25 (val), u321 (upval), u86 (val)
            -- upvalues: u515 (val), u39 (ref), FFlagExpChatPresetChatAutocompleteEnabled (upval)
            -- upvalues: handlePresetAutocomplete (val)
            local TextLabel, TextLabelButton, TextLabelButton_2, v1, v2, v3

            if a3 == "/" and a1_2.CursorPosition == 2 then
                a1.autocompleteDropdownTypeChanged("commands")
                a1.autocompleteDropdownActivated(true)

                if a3 ~= "" and a3 ~= " " then
                    v1 = string.sub(a2, 1, a1_2.CursorPosition - 1):lower()
                    v2 = (if not a1.isGlobalChatTabActive then u370 else if not u371 then u370 else u371):getResults(v1, sortCommandResultsCallback)

                    a1.autocompleteDropdownResultsChanged(v2, if not FFlagExpChatAutocompleteDropdownRedesign then nil else v1)

                    if v1 ~= v2[1] then
                        return
                    end

                    a1.autocompleteDropdownActivated(false)
                    a1.autocompleteDropdownResultsChanged({})

                    return
                end

                a1.autocompleteDropdownDeactivated()

                return
            end

            if a1.autocompleteDropdownReducer.autocompleteType == "commands" and a3 ~= ":" then
                a1.autocompleteDropdownTypeChanged("commands")
                a1.autocompleteDropdownActivated(true)

                if a3 ~= "" and a3 ~= " " then
                    v1 = string.sub(a2, 1, a1_2.CursorPosition - 1):lower()
                    v2 = (if not a1.isGlobalChatTabActive then u370 else if not u371 then u370 else u371):getResults(v1, sortCommandResultsCallback)

                    a1.autocompleteDropdownResultsChanged(v2, if not FFlagExpChatAutocompleteDropdownRedesign then nil else v1)

                    if v1 ~= v2[1] then
                        return
                    end

                    a1.autocompleteDropdownActivated(false)
                    a1.autocompleteDropdownResultsChanged({})

                    return
                end

                a1.autocompleteDropdownDeactivated()

                return
            end

            if not a1.autocompleteDropdownReducer.activated then
                v1 = #a1.autocompleteDropdownReducer.results

                if not (v1 > 0) then
                    v1 = string.find(a2, ":[^:]*$")

                    if a3 ~= ":" then
                        if FFlagExpChatPresetChatAutocompleteEnabled then
                            handlePresetAutocomplete(a2, a1_2.CursorPosition)
                        end

                        return
                    end

                    a1.autocompleteDropdownTypeChanged("emojis")
                    a1.autocompleteDropdownActivated(true)
                    a1.autocompleteDropdownResultsChanged({})
                    u39(v1)

                    return
                end
            end

            if a1.autocompleteDropdownReducer.autocompleteType ~= "emojis" then
                v1 = string.find(a2, ":[^:]*$")

                if a3 == ":" then
                    a1.autocompleteDropdownTypeChanged("emojis")
                    a1.autocompleteDropdownActivated(true)
                    a1.autocompleteDropdownResultsChanged({})
                    u39(v1)

                    return
                end

                if FFlagExpChatPresetChatAutocompleteEnabled then
                    handlePresetAutocomplete(a2, a1_2.CursorPosition)
                end

                return
            end

            a1.autocompleteDropdownActivated(true)

            local v4 = string.find(string.sub(a2, 1, a1_2.CursorPosition - 1), ":[^:]*$")

            if a3 ~= "" and a3 ~= ":" and a3 ~= " " and v4 then
                v2 = string.sub(a2, v4 + 1, a1_2.CursorPosition - 1):lower()
                v3 = {}

                if v2 and 1 < (string.len(v2)) then
                    v3 = u369:getResults(v2, sortEmojiResultsCallback)
                end

                a1.autocompleteDropdownResultsChanged(v3, if not FFlagExpChatAutocompleteDropdownRedesign then nil else v2)

                return
            end

            if a3 ~= ":" then
                if a3 == " " then
                    a1.autocompleteDropdownActivated(false)
                    a1.autocompleteDropdownResultsChanged({})

                    return
                end

                a1.autocompleteDropdownDeactivated()
                u39(0)

                return
            end

            if v4 == u38 then
                a1.autocompleteDropdownResultsChanged({})
                return
            end

            v2 = string.sub(a2, u38 + 1, a1_2.CursorPosition - 2):lower()

            if not List.includes(a1.autocompleteDropdownReducer.results, v2) then
                a1.autocompleteDropdownActivated(false)
                a1.autocompleteDropdownResultsChanged({})

                return
            end

            v3 = string.sub(a2, a1_2.CursorPosition, #a2)
            local v5 = string.sub(a2, 1, a1_2.CursorPosition - 2) .. v3
            a1_2.Text = v5

            u25(v5)

            if not u321 then
                a1_2.CursorPosition = a1_2.CursorPosition - 1
            end

            local current = u86.current

            if not current then
                return
            end

            for i, v in ipairs(current.ScrollBarFrame.ScrollViewFrame.ScrollView.OffsetFrame:GetChildren()) do
                if not FFlagExpChatAutocompleteDropdownRedesign then
                    if v.ClassName == "Frame" then
                        TextLabelButton_2 = v:FindFirstChild("TextLabelButton")

                        if TextLabelButton_2 then
                            TextLabel = TextLabelButton_2:FindFirstChild("TextLabel")

                            if TextLabel and TextLabel.Text and TextLabel.Text == v2 then
                                u515(TextLabelButton_2)
                                return
                            end
                        end
                    end
                elseif v.ClassName == "Frame"
                    and a1.autocompleteDropdownReducer.results[v.LayoutOrder] == v2 then
                    TextLabelButton = v:FindFirstChild("TextLabelButton")

                    if TextLabelButton then
                        u515(TextLabelButton)
                        return
                    end
                end
            end
        end

        React.useEffect(
            function()
                -- Line: 1390
                -- upvalues: TextChatService (upval), u372 (upval), RBXTeamCommand (upval), u373 (upval)
                -- upvalues: RBXWhisperCommand (upval)
                if TextChatService.CreateDefaultCommands then
                    u372 = TextChatService:FindFirstChild(RBXTeamCommand.name, true)
                    u373 = TextChatService:FindFirstChild(RBXWhisperCommand.name, true)
                end
            end,
            {}
        )

        v16 = React.useCallback(function(a1_2)
            -- Line: 1397
            -- upvalues: a1 (val), u25 (val), u108 (upval), u24 (val)
            -- upvalues: getEnableChatInputBarConfigurationAutocompleteEnabled (upval), handleAutocomplete (val)
            -- upvalues: u105 (val), u315 (upval), u4 (val), u372 (upval), autoCastCommand (upval)
            -- upvalues: RBXTeamCommand (upval), u373 (upval), RBXWhisperCommand (upval), Promise (upval)
            local v1, v2, v3, v4
            local Text = a1_2.Text

            if a1.autocompleteEnabled then
                v1 = string.find(Text, "\r")
                v2 = a1_2.CursorPosition < #Text + 1

                if v1 then
                    v3 = string.gsub(Text, "\r", "")
                    a1_2.Text = v3

                    u25(v3)

                    if v2 then
                        a1_2.CursorPosition = a1_2.CursorPosition - 1
                    end

                    return
                end
            end

            v1 = string.sub(Text, a1_2.CursorPosition - 1, a1_2.CursorPosition - 1)
            u108:trace("Input: {}", Text)

            v2 = if not utf8.len(Text) then
                string.len(Text)
            else
                utf8.len(utf8.nfcnormalize(Text))

            if v2 and a1.messageCharacterLimit < v2 then
                u108:debug("Message is over the character limit of {}", (tostring(a1.messageCharacterLimit)))

                a1_2.Text = u24

                return
            end

            u25(Text)

            if getEnableChatInputBarConfigurationAutocompleteEnabled() and a1.autocompleteEnabled then
                handleAutocomplete(a1_2, Text, v1)
            end

            v3 = u105
            local current = false

            if #Text == 0 then
                current = u105.current
            end

            v3.current = current

            if not u315 then
                if a1.localPlayer then
                    local UserId_2 = a1.localPlayer.UserId
                    v4 = {}

                    if u372 and u372.Enabled then
                        table.insert(v4, (autoCastCommand(RBXTeamCommand, UserId_2, Text)))
                    end

                    if u373 and u373.Enabled then
                        table.insert(v4, (autoCastCommand(RBXWhisperCommand, UserId_2, Text)))
                    end

                    if #v4 == 0 then
                        v4 = {Promise.reject()}
                    end

                    ;((Promise.any(v4)):andThen(function()
                        -- Line: 1482
                        -- upvalues: a1_2 (val), u25 (upval), u105 (upval)
                        a1_2.Text = ""
                        u25("")

                        u105.current = true
                    end)):catch(function(a1) -- Line: 1488; upvalues: u108 (upval)
                        u108:trace("Could not send autoCastCommand. Error: {}", a1)
                    end)
                end

                return
            end

            if string.sub(Text, 1, 1) == "/" and a1.localPlayer and Text ~= u4.current then
                u4.current = Text
                local UserId = a1.localPlayer.UserId
                v4 = {}

                if u372 and u372.Enabled then
                    table.insert(v4, (autoCastCommand(RBXTeamCommand, UserId, Text)))
                end

                if u373 and u373.Enabled then
                    table.insert(v4, (autoCastCommand(RBXWhisperCommand, UserId, Text)))
                end

                if #v4 == 0 then
                    v4 = {Promise.reject()}
                end

                ;((Promise.any(v4)):andThen(function() -- Line: 1453; upvalues: a1_2 (val), u25 (upval), u105 (upval)
                    a1_2.Text = ""
                    u25("")

                    u105.current = true
                end)):catch(function(a1) -- Line: 1459; upvalues: u108 (upval)
                    u108:trace("Could not send autoCastCommand. Error: {}", a1)
                end)

                return
            end

            if string.sub(Text, 1, 1) == "/" then
                return
            end

            u4.current = ""
        end)
        local useCallback_7 = React.useCallback
        local v22 = {u68.current, u72.current}
        local v23 = useCallback_7(
            function() -- Line: 1495; upvalues: u72 (val), u68 (val)
                local current = if not u72.current then u68.current else u72.current

                if current then
                    current:ReleaseFocus(true)
                end
            end,
            v22
        )
        local v24 = React.useCallback(function(a1) -- Line: 1502; upvalues: u60 (val)
            u60(a1.Visible and a1.AbsoluteSize.X or 0)
        end)
        v22 = useCursor()
        local v25 = React.useCallback(function(a1_2) -- Line: 1508; upvalues: a1 (val)
            a1.autocompleteDropdownSelectionChanged(a1_2.LayoutOrder)
        end)
        local v26 = u24 == "" and not u49
        local chatInputBarSettings = a1.chatInputBarSettings
        local chatWindowSettings = a1.chatWindowSettings
        local canLocalUserChat = if u120 == nil then a1.canLocalUserChat else u120
        local v27 = {canLocalUserChat}

        React.useEffect(
            function()
                -- Line: 1521
                -- upvalues: u257 (upval), canLocalUserChat (val), IXPServiceWrapper (upval), u263 (upval)
                if u257 and canLocalUserChat then
                    IXPServiceWrapper:LogUserLayerExposure(u263)
                end
            end,
            v27
        )

        local useEffect_15 = React.useEffect
        v27 = {u49, a1.autocompleteEnabled, v10}

        useEffect_15(
            function()
                -- Line: 1527
                -- upvalues: u269 (upval), u49 (val), getEnableChatInputBarConfigurationAutocompleteEnabled (upval)
                -- upvalues: a1 (val), GetPresetChatStore (upval), Constants (upval), IXPServiceWrapper (upval)
                -- upvalues: u275 (upval)
                if u269 and u49 then
                    if getEnableChatInputBarConfigurationAutocompleteEnabled() and a1.autocompleteEnabled then
                        local v1 = GetPresetChatStore(false)

                        if v1.getIsEnabled(false)
                            and (v1.getAccessLevel(false)) == Constants.AccessLevel.Enabled then
                            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u275)
                        end
                    end
                end
            end,
            v27
        )

        local useEffect_16 = React.useEffect
        v27 = {u49, a1.autocompleteEnabled, v10}

        useEffect_16(
            function()
                -- Line: 1551
                -- upvalues: FFlagExpChatPresetAutocompleteIxpGated (upval), u49 (val)
                -- upvalues: getEnableChatInputBarConfigurationAutocompleteEnabled (upval), a1 (val)
                -- upvalues: GetPresetChatStore (upval), Constants (upval)
                -- upvalues: ExpChatPresetChatAutocompleteExperimentation (upval)
                if FFlagExpChatPresetAutocompleteIxpGated and u49 then
                    if getEnableChatInputBarConfigurationAutocompleteEnabled() and a1.autocompleteEnabled then
                        local v1 = GetPresetChatStore(false)

                        if v1.getIsEnabled(false)
                            and (v1.getAccessLevel(false)) == Constants.AccessLevel.Enabled then
                            ExpChatPresetChatAutocompleteExperimentation.logExposure()
                        end
                    end
                end
            end,
            v27
        )

        local BackgroundTransparency = useInterpolatedClientSettings(chatInputBarSettings).BackgroundTransparency
        local BackgroundTransparency_2 = useInterpolatedClientSettings(chatWindowSettings).BackgroundTransparency
        local BackgroundColor3 = (useInterpolatedClientSettings(chatWindowSettings)).BackgroundColor3
        local isSpatialUIEnabled = a1.isSpatialUIEnabled
        local createElement = React.createElement
        local v28 = {AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = BackgroundColor3}
        v28.BackgroundTransparency = if not FFlagExpChatNewInputBar then
            a1.transparencyValue:map(function(a1)
                -- Line: 135
                -- upvalues: BackgroundTransparency_2 (val)
                -- types: a1: number
                return BackgroundTransparency_2 + a1 * (1 - BackgroundTransparency_2)
            end)
        else
            1
        v28.BorderSizePixel = 0
        v28.LayoutOrder = a1.LayoutOrder
        v28.Size = a1.size
        v28.Visible = a1.visible
        v28.ZIndex = 2
        v28[React.Event.MouseEnter] = a1.onHovered
        v28[React.Event.MouseLeave] = a1.onUnhovered
        v28[React.Change.AbsoluteSize] = (React.useCallback(function(a1_2)
            -- Line: 1594
            -- upvalues: TextChatService (upval), a1 (val)
            local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

            if ChatInputBarConfiguration and a1.onAbsoluteSizeChanged then
                a1.onAbsoluteSizeChanged(a1_2, ChatInputBarConfiguration)
            end
        end))
        v28[React.Change.AbsolutePosition] = (React.useCallback(function(a1_2)
            -- Line: 1600
            -- upvalues: TextChatService (upval), a1 (val)
            local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

            if ChatInputBarConfiguration and a1.onAbsolutePositionChanged then
                a1.onAbsolutePositionChanged(a1_2, ChatInputBarConfiguration)
            end
        end))
        local v29 = {}

        if not getEnableChatInputBarConfigurationAutocompleteEnabled() or not a1.autocompleteEnabled then
            v1 = nil
        else
            local createElement_2 = React.createElement
            v2 = {
                chatInputBarSettings = chatInputBarSettings,
                chatWindowSettings = chatWindowSettings,
                setTransparency = setTransparency,
                transparencyValue = a1.transparencyValue,
                activated = a1.autocompleteDropdownReducer.activated and u49,
                isChatInputBarVisible = if not FFlagExpChatEmojiDropdownShowAnalytics then nil else a1.visible,
                chosenEmojiForAnalyticsRef = if not FFlagExpChatEmojiDropdownDismissAnalytics then nil else u93,
                results = a1.autocompleteDropdownReducer.results,
                query = if not FFlagExpChatAutocompleteDropdownRedesign then
                    nil
                else
                    a1.autocompleteDropdownReducer.query,
                selectedIndex = a1.autocompleteDropdownReducer.selectedIndex,
                autocompleteType = a1.autocompleteDropdownReducer.autocompleteType,
                onAutocompleteDropdownHover = v25,
                onAutocompleteSelected = u515,
                autocompleteDropdownRef = u86,
            }
            v3 = if not chatInputBarSettings.TextBox then u68 else u72
            v2.textBoxRef = v3
            v1 = createElement_2(AutocompleteDropdown, v2) or nil
        end

        v29.AutocompleteDropdown = v1
        v29.UISizeConstraint = React.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(Config.ChatWindowMaxWidth, (1 / 0))}
        )
        local createElement_4 = React.createElement
        v2 = {PaddingLeft = if not FFlagExpChatNewInputBar then UDim.new(0, 8) else nil}
        v2.PaddingRight = if not FFlagExpChatNewInputBar then UDim.new(0, 8) else nil
        v3 = a1.addTopPadding and UDim.new(0, 8) or UDim.new(0, 0)
        v2.PaddingTop = v3
        v2.PaddingBottom = UDim.new(0, 1)
        v29.UIPadding = createElement_4("UIPadding", v2)
        v29.ChatInputBarV2 = if not FFlagExpChatNewInputBar then
            nil
        else
            if not FFlagExpChatNewInputBarDictation or not u338 or not canLocalUserChat then
                React.createElement(
                    ChatInputBarV2,
                    {
                        transparencyValue = a1.transparencyValue,
                        sendButtonContainerWidth = a1.sendButtonContainerWidth,
                        resetTargetChannel = a1.resetTargetChannel,
                        targetTextChannel = a1.targetTextChannel,
                        targetTextChannelDisplayName = a1.targetTextChannelDisplayName,
                        isChannelBarVisible = a1.isChannelBarVisible,
                        developerChannelTabsEnabled = a1.developerChannelTabsEnabled,
                        canLocalUserChat = a1.canLocalUserChat,
                        disabledChatPlaceholderText = a1.disabledChatPlaceholderText,
                        placeholderText = a1.placeholderText,
                        setTransparency = setTransparency,
                        chatInputBarSettings = chatInputBarSettings,
                        chatInputBarBackgroundTransparency = BackgroundTransparency,
                        isSpatialUIEnabled = isSpatialUIEnabled,
                        canLocalUserChatDerived = u120,
                        targetChannelWidth = v8,
                        showPlaceholderText = v26,
                        hasEmptyInputText = v19,
                        shouldTruncatePlaceholder = if not FFlagExpChatPresetChatEnabled then nil else v10,
                        cursor = v22,
                        placeholderRef = v9,
                        textBoxRef = u68,
                        customTextBoxRef = u72,
                        onAbsoluteSizeChanged = v24,
                        onFocused = u770,
                        onFocusLost = u821,
                        onTextChanged = v16,
                        onReturnPressedFromOnScreenKeyboard = v23,
                        onSendActivated = u278,
                        isGlobalChatTabActive = if not FFlagExpChatFixBackspaceNilTargetChannel then
                            nil
                        else
                            a1.isGlobalChatTabActive,
                    }
                )
            else
                React.createElement(
                    ChatInputBarV2Dictation,
                    {
                        transparencyValue = a1.transparencyValue,
                        sendButtonContainerWidth = a1.sendButtonContainerWidth,
                        resetTargetChannel = a1.resetTargetChannel,
                        targetTextChannel = a1.targetTextChannel,
                        targetTextChannelDisplayName = a1.targetTextChannelDisplayName,
                        isChannelBarVisible = a1.isChannelBarVisible,
                        developerChannelTabsEnabled = a1.developerChannelTabsEnabled,
                        canLocalUserChat = a1.canLocalUserChat,
                        disabledChatPlaceholderText = a1.disabledChatPlaceholderText,
                        placeholderText = a1.placeholderText,
                        setTransparency = setTransparency,
                        chatInputBarSettings = chatInputBarSettings,
                        chatInputBarBackgroundTransparency = BackgroundTransparency,
                        isSpatialUIEnabled = isSpatialUIEnabled,
                        canLocalUserChatDerived = u120,
                        targetChannelWidth = v8,
                        showPlaceholderText = v26,
                        hasEmptyInputText = v19,
                        shouldTruncatePlaceholder = if not FFlagExpChatPresetChatEnabled then nil else v10,
                        cursor = v22,
                        placeholderRef = v9,
                        textBoxRef = u68,
                        customTextBoxRef = u72,
                        onAbsoluteSizeChanged = v24,
                        onFocused = u770,
                        onFocusLost = u821,
                        onTextChanged = v16,
                        onReturnPressedFromOnScreenKeyboard = v23,
                        onSendActivated = u278,
                        onSendRecordingTap = v11,
                        onTranscriptionStaged = if not u78 then nil else u78.stageTranscription,
                        inputText = u24,
                        setInputText = u25,
                        isGlobalChatTabActive = a1.isGlobalChatTabActive,
                        onDictationActivityChanged = a1.onDictationActivityChanged,
                        onDictationStateChanged = a1.onDictationStateChanged,
                    }
                )

        if FFlagExpChatNewInputBar then
            v1 = nil
        elseif not u338 or not canLocalUserChat then
            local v30
            local createElement_8 = React.createElement
            v2 = {
                AutomaticSize = Enum.AutomaticSize.XY,
                BackgroundColor3 = chatInputBarSettings.BackgroundColor3,
            }
            v2.BackgroundTransparency = if not FFlagExpChatNewInputBar then
                a1.transparencyValue:map(function(a1)
                    -- Line: 135
                    -- upvalues: BackgroundTransparency (val)
                    -- types: a1: number
                    return BackgroundTransparency + a1 * (1 - BackgroundTransparency)
                end)
            else
                1
            v2.Size = UDim2.new(1, 0, 0, 0)
            v3 = {}
            local createElement_9 = React.createElement
            local v31 = {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = Config.ChatInputBarBorderColor3,
            }
            local ChatInputBarBorderTransparency = Config.ChatInputBarBorderTransparency
            v31.Transparency = a1.transparencyValue:map(function(a1)
                -- Line: 135
                -- upvalues: ChatInputBarBorderTransparency (val)
                -- types: a1: number
                return ChatInputBarBorderTransparency + a1 * (1 - ChatInputBarBorderTransparency)
            end)
            v3.Border = createElement_9("UIStroke", v31)
            v3.Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 3)}
            )
            local createElement_11 = React.createElement
            v31 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(1, 0),
            }
            local v32 = {}
            local createElement_12 = React.createElement
            local v33 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y}
            v33.Size = UDim2.new(1, -a1.sendButtonContainerWidth, 0, 0)
            local v34 = {}
            local createElement_13 = React.createElement
            local v35 = {}
            local transparencyValue_4 = a1.transparencyValue
            local u1961 = 0
            v35.transparency = transparencyValue_4:map(function(a1)
                -- Line: 135
                -- upvalues: u1961 (val)
                -- types: a1: number
                return u1961 + a1 * (1 - u1961)
            end)
            v35.onAbsoluteSizeChanged = v24
            v35.onChannelChipActivated = if not FFlagExpChatFixBackspaceNilTargetChannel then
                a1.resetTargetChannel
            else
                function() -- Line: 1796; upvalues: a1 (val)
                    a1.resetTargetChannel(a1.isGlobalChatTabActive)
                end
            v35.targetTextChannelDisplayName = a1.targetTextChannelDisplayName or ""
            v35.isChannelBarVisible = a1.isChannelBarVisible
            v35.developerChannelTabsEnabled = a1.developerChannelTabsEnabled
            v34.TargetChannelChip = createElement_13(ChannelChip, v35)
            local v36 = not u120

            if v36 then
                v36 = React.createElement
                v35 = {
                    BackgroundTransparency = 1,
                    Selectable = true,
                    TextWrapped = true,
                    AnchorPoint = Vector2.new(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Font = Config.ChatInputBarFont,
                    Text = a1.disabledChatPlaceholderText,
                    Position = UDim2.fromScale(1, 0),
                    Size = v8:map(function(a1) -- Line: 1811; types: a1: number
                        return UDim2.new(1, -(a1 + 8), 0, 0)
                    end),
                }
                v30 = v26 and chatInputBarSettings.PlaceholderColor3
                    or chatInputBarSettings.TextColor3
                v35.TextColor3 = v30
                v30 = if not isSpatialUIEnabled then
                    chatInputBarSettings.TextSize
                else
                    chatInputBarSettings.SpatialPanelTextSize
                v35.TextSize = v30
                local u2040 = if not v26 then 0 else 0.5
                v35.TextTransparency = a1.transparencyValue:map(function(a1)
                    -- Line: 135
                    -- upvalues: u2040 (val)
                    -- types: a1: number
                    return u2040 + a1 * (1 - u2040)
                end)
                v35.SelectionImageObject = v22
                v35.TextXAlignment = Enum.TextXAlignment.Left
                v35.TextYAlignment = Enum.TextYAlignment.Top
                v35.ref = v9
                v36 = v36("TextLabel", v35)
            end

            v34.DisabledPlaceholderLabel = v36
            v36 = u120

            if v36 then
                v36 = React.createElement
                v35 = {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Position = UDim2.fromScale(1, 0),
                    Size = v8:map(function(a1) -- Line: 1837; types: a1: number
                        return UDim2.new(1, -(a1 + 8), 0, 0)
                    end),
                }
                v30 = {}
                local v37 = u120

                if v37 then
                    v37 = React.createElement
                    local v38 = {
                        AnchorPoint = Vector2.new(0, 0),
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BackgroundTransparency = 1,
                        ClearTextOnFocus = false,
                        FontFace = chatInputBarSettings.FontFace,
                    }
                    v38.PlaceholderText = v26 and a1.placeholderText or ""
                    v38.Selectable = if not FFlagEnableConsoleExpControls then nil else true
                    v38.SelectionImageObject = v22
                    v38.Size = UDim2.fromScale(1, 0)
                    v38.Text = ""
                    v38.PlaceholderColor3 = chatInputBarSettings.PlaceholderColor3
                    v38.TextColor3 = chatInputBarSettings.TextColor3
                    local v39 = if not isSpatialUIEnabled then
                        chatInputBarSettings.TextSize
                    else
                        chatInputBarSettings.SpatialPanelTextSize
                    v38.TextSize = v39
                    local u2171 = if not v26 then 0 else 0.5
                    v38.TextTransparency = a1.transparencyValue:map(function(a1)
                        -- Line: 135
                        -- upvalues: u2171 (val)
                        -- types: a1: number
                        return u2171 + a1 * (1 - u2171)
                    end)
                    local TextStrokeTransparency = chatInputBarSettings.TextStrokeTransparency
                    v38.TextStrokeTransparency = a1.transparencyValue:map(function(a1)
                        -- Line: 135
                        -- upvalues: TextStrokeTransparency (val)
                        -- types: a1: number
                        return TextStrokeTransparency + a1 * (1 - TextStrokeTransparency)
                    end)
                    v38.TextStrokeColor3 = chatInputBarSettings.TextStrokeColor3
                    v38.TextTruncate = if not FFlagExpChatChannelChipMaxWidth then
                        nil
                    else
                        if not v26 then nil else Enum.TextTruncate.AtEnd
                    v38.TextWrapped = if not FFlagExpChatChannelChipMaxWidth then true else not v26
                    v38.TextXAlignment = Enum.TextXAlignment.Left
                    v38.TextYAlignment = Enum.TextYAlignment.Top
                    v38.ZIndex = 2
                    v38[React.Event.Focused] = u770
                    v38[React.Event.FocusLost] = u821
                    v38[React.Change.Text] = v16
                    v38[React.Event.ReturnPressedFromOnScreenKeyboard] = v23
                    v39 = if not chatInputBarSettings.TextBox then u68 else u72
                    v38.ref = v39
                    v37 = v37("TextBox", v38)
                end

                v30.TextBox = v37
                v36 = v36("Frame", v35, v30)
            end

            v34.TextBoxContainer = v36
            v34.UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingBottom = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10),
                    PaddingTop = UDim.new(0, 10),
                }
            )
            v32.TextContainer = createElement_12("Frame", v33, v34)
            local v40 = React.createElement
            v33 = {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Position = UDim2.fromScale(1, 0),
                Selectable = false,
                Size = UDim2.new(0, a1.sendButtonContainerWidth, 1, 0),
                Text = "",
                [React.Event.Activated] = u278,
            }
            v34 = {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }
            v36 = React.createElement
            v35 = {BackgroundTransparency = 1, ZIndex = 2}
            v30 = v19 and chatInputBarSettings.PlaceholderColor3 or chatInputBarSettings.TextColor3
            v35.ImageColor3 = v30
            local u2589 = if not v19 then 0 else 0.5
            v35.ImageTransparency = a1.transparencyValue:map(function(a1)
                -- Line: 135
                -- upvalues: u2589 (val)
                -- types: a1: number
                return u2589 + a1 * (1 - u2589)
            end)
            v35.Image = Images["icons/actions/send"]
            v35.Size = UDim2.new(0, 30, 0, 30)
            v34.SendIcon = v36(ImageSetLabel, v35)
            v32.SendButton = v40("TextButton", v33, v34)
            v3.Container = createElement_11("Frame", v31, v32)
            v1 = createElement_8("Frame", v2, v3)
        else
            v1 = React.createElement(
                DictationInputBar,
                {
                    chatInputBarSettings = chatInputBarSettings,
                    transparencyValue = a1.transparencyValue,
                    chatInputBarBackgroundTransparency = BackgroundTransparency,
                    inputText = u24,
                    setInputText = u25,
                    canLocalUserChat = canLocalUserChat,
                    disabledChatPlaceholderText = a1.disabledChatPlaceholderText,
                    targetChannelWidth = v8,
                    showPlaceholderText = v26,
                    placeholderText = a1.placeholderText,
                    cursor = v22,
                    placeholderRef = v9,
                    textBoxRef = u68,
                    customTextBoxRef = u72,
                    onFocused = u770,
                    onFocusLost = u821,
                    onTextChanged = v16,
                    onReturnPressedFromOnScreenKeyboard = v23,
                    onChannelChipAbsoluteSizeChanged = v24,
                    onChannelChipActivated = if not FFlagExpChatFixBackspaceNilTargetChannel then
                        a1.resetTargetChannel
                    else
                        function() -- Line: 1747; upvalues: a1 (val)
                            a1.resetTargetChannel(a1.isGlobalChatTabActive)
                        end,
                    targetTextChannel = a1.targetTextChannel,
                    targetTextChannelDisplayName = a1.targetTextChannelDisplayName or "",
                    isChannelBarVisible = a1.isChannelBarVisible,
                    isGlobalChatTabActive = a1.isGlobalChatTabActive,
                    developerChannelTabsEnabled = a1.developerChannelTabsEnabled,
                    onDictationActivityChanged = a1.onDictationActivityChanged,
                    onDictationStateChanged = a1.onDictationStateChanged,
                    onSendActivated = u278,
                    onSendRecordingTap = v11,
                    onTranscriptionStaged = if not u78 then nil else u78.stageTranscription,
                    isSpatialUIEnabled = isSpatialUIEnabled,
                    isTextBoxSelectable = if not FFlagEnableConsoleExpControls then nil else true,
                    isPlaceholderSelectable = true,
                    placeholderSelectionImageObject = v22,
                }
            )
        end

        v29.Background = v1

        return (createElement("Frame", v28, v29))
    end))
))