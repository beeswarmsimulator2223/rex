-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppLayout.AppLayout
-- Decompile time: 125.13 ms

local u324, v1
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local TextChatService = game:GetService("TextChatService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local FocusUtils = require(Parent.Chrome).FocusUtils
local Otter = require(Parent.Otter)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Roact = require(Parent.Roact)
local Signals = require(Parent.Signals)
local tutils = require(Parent.tutils)
local SocialUpsell = require(Parent.SocialUpsell)
local createEffect = Signals.createEffect
local SharedFlags = require(Parent.SharedFlags)
local ExpChatShared = require(Parent.ExpChatShared)
local UIBlox = require(Parent.UIBlox)
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local CursorProvider = UIBlox.App.SelectionCursor.CursorProvider
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local Foundation = require(Parent.Foundation)
local ChatInput = require(ExpChat.ChatInput)
local ChatWindow = require(ExpChat.ChatWindow)
local ChannelBar = require(ExpChat.ChannelBar)
local Config = require(ExpChat.Config)
local EnableChatButton = require(ExpChat.EnableChatButton)
local FriendsChatMain = require(Parent.FriendsChat.FriendsChatMain)
local ChatPlatformProvider = require(ExpChat.ChatPlatform.ChatPlatformProvider)
local FriendsChatDependencyBridge = require(ExpChat.FriendsChatDependencyBridge)
local GetFriendsChatRealtimeStore = require(Parent.FriendsChat.GetFriendsChatRealtimeStore)
local PresetChatTray = require(ExpChat.PresetChat.PresetChatTray)
local PresetChatButton = require(ExpChat.PresetChat.PresetChatButton)
local PresetChatFlyOut = require(ExpChat.PresetChat.PresetChatFlyOut)
local PresetChatGate = require(ExpChat.PresetChat.PresetChatGate)
local Constants = require(ExpChat.PresetChat.Constants)
local ChatWindowLayoutRules = require(script.Parent.ChatWindowLayoutRules)
local ChatWindowLayoutCounters = require(script.Parent.ChatWindowLayoutCounters)
local resolveChatWindowLayout = require(script.Parent.resolveChatWindowLayout)
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local Display = require(Parent.Display)
local GetChatConfigurationStore = require(ExpChat.Stores.GetChatConfigurationStore)
local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local GetChatLayoutStore = require(ExpChat.Stores.GetChatLayoutStore)
local Timer = require(ExpChat.Timer)
local SpatialUI = require(ExpChat.SpatialUI)
local ClientSettingsUtility = require(ExpChat.ClientSettings.ClientSettingsUtility)
local canPlatformEnableChat = require(ExpChat.canPlatformEnableChat)
local isChatRegionLocked = require(ExpChat.isChatRegionLocked)
local showChatEnabledUI = require(ExpChat.showChatEnabledUI)
local AppChat = Parent.AppChat
local GetConversationMessageStore = require(AppChat.GetConversationMessageStore)
local GetConversationMessageListStore = require(AppChat.GetConversationMessageListStore)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local getFFlagExpChatConditionallyMountAppLayout = require(ExpChat.Flags.getFFlagExpChatConditionallyMountAppLayout)
local FFlagExpChatEnableV2ChatWindow = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local FFlagExpChatKeepV2PoolMounted = require(ExpChat.Flags.FFlagExpChatKeepV2PoolMounted)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatCenterMobilePresetButton = require(ExpChat.Flags.FFlagExpChatCenterMobilePresetButton)
local FFlagExpChatPresetFullWidthButtonFixes = require(ExpChat.Flags.FFlagExpChatPresetFullWidthButtonFixes)
local FFlagExpChatPresetChatSendEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatSendEnabled
local FFlagExpChatUniverseChatPresetEnabled = require(ExpChat.Flags.FFlagExpChatUniverseChatPresetEnabled)
local FFlagExpChatPresetButtonGlobalTabFix = require(ExpChat.Flags.FFlagExpChatPresetButtonGlobalTabFix)
local FFlagExpChatPresetChatGamepadEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatGamepadEnabled)
local FFlagLuaSupportMicroGamepadPreferredInput = SharedFlags.FFlagLuaSupportMicroGamepadPreferredInput
local FFlagDebugForceEnableChatButtonOn = require(ExpChat.Flags.FFlagDebugForceEnableChatButtonOn)
local FFlagExpChatUseChatConfigStore = SharedFlags.FFlagExpChatUseChatConfigStore
local FFlagExpChatTabShortcutNav = SharedFlags.FFlagExpChatTabShortcutNav
local FFlagExpChatGenericChatFocus = require(ExpChat.Flags.FFlagExpChatGenericChatFocus)
local FocusNavigationExperiment = require(ExpChat.ShortcutNav.FocusNavigationExperiment)
local InputType = require(Parent.InputType)
local FFlagExpChatNewInputBar = require(ExpChat.Flags.FFlagExpChatNewInputBar)
local u254 = game:DefineFastFlag("ExpChatPresetButtonOldInputBarV2", false)
local u260 = game:DefineFastFlag("ExpChatPresetFixChatHotkey", false)
local u266 = game:DefineFastFlag("ExpChatFixTopPaddingColor", false)
local u272 = game:DefineFastFlag("ExpChatPresetChatFixesEnabled", false)
local FFlagDebugFriendsChat = require(Parent.FriendsChat.FFlagDebugFriendsChat)
local FFlagDebugExpChatPerf = require(ExpChat.Flags.FFlagDebugExpChatPerf)
local FStringDebugFriendsChatConversationId = require(Parent.FriendsChat.FStringDebugFriendsChatConversationId)
local manuallyInvokeAmpUpsell = SocialUpsell.Utils.manuallyInvokeAmpUpsell
local isInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local getFFlagExpChatTriggerWindowStatusEvent = require(ExpChat.Flags.getFFlagExpChatTriggerWindowStatusEvent)
local FFlagExpChatWindowStatusEventFixes = require(ExpChat.Flags.FFlagExpChatWindowStatusEventFixes)
local FFlagExpChatClearStaleSelectionOnClose = require(ExpChat.Flags.FFlagExpChatClearStaleSelectionOnClose)
local FFlagExpChatWindowLayoutRules = require(ExpChat.Flags.FFlagExpChatWindowLayoutRules)

if not isInExperienceUIVREnabled then
    u324 = nil
else
    u324 = {}
    u324.DEFAULT = UDim2.fromScale(0.95, 0.94)
    u324.WITH_CHANNEL_BAR = UDim2.fromScale(0.95, 0.78)
    u324.WITH_CHATINPUT_BAR = UDim2.fromScale(0.95, 0.76)
    u324.WITH_CHANNEL_CHATINPUT_BAR = UDim2.fromScale(0.95, 0.6098)
end

local GetFocusNavigationStore = require(ExpChat.Stores.GetFocusNavigationStore)
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local GetChatWindowStatusStore = require(ExpChat.Stores.GetChatWindowStatusStore)

local function PresetChatInputRow(a1)
    -- Line: 117
    -- upvalues: Config (val), Foundation (val), FFlagExpChatPresetButtonGlobalTabFix (val), Roact (val), u272 (val)
    -- upvalues: Constants (val), PresetChatButton (val), FFlagExpChatCenterMobilePresetButton (val)
    -- upvalues: PresetChatFlyOut (val), EnableChatButton (val), u260 (val), ChatInput (val)
    local v1
    local ButtonWidth = if not a1.showEnableChatButton then 47 else Config.PresetChat.ButtonWidth
    local Small = if not a1.showEnableChatButton then
        Foundation.Enums.InputSize.Medium
    else
        Foundation.Enums.InputSize.Small
    local v2 = if not a1.showEnableChatButton then 3 else 5

    if FFlagExpChatPresetButtonGlobalTabFix and a1.isPresetButtonHidden then
        ButtonWidth = 0
    end

    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 3,
        ZIndex = 2,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
    }
    local isChatInputBarVisible = a1.isChatInputBarVisible or a1.showEnableChatButton
    v3.Visible = isChatInputBarVisible
    local v4 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 0),
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v5 = {
        BorderSizePixel = 0,
        ClipsDescendants = false,
        LayoutOrder = 1,
        BackgroundColor3 = a1.backgroundColor3,
    }
    v5.BackgroundTransparency = a1.transparencyValue:map(function(a1_2)
        -- Line: 147
        -- upvalues: a1 (val)
        -- types: a1_2: number
        return a1.backgroundTransparency + a1_2 * (1 - a1.backgroundTransparency)
    end)
    v5.Size = UDim2.new(0, ButtonWidth, 1, 0)
    v5.Visible = if not u272 then nil else a1.isChatWindowVisible or a1.isChatInputBarVisible
    local v6 = {}
    local createElement_4 = Roact.createElement
    local v7 = {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5)}
    v7.Position = UDim2.new(0.5, v2, 0.5, if not u272 then -1 else 0)
    v7.AutomaticSize = Enum.AutomaticSize.XY
    v7.GroupTransparency = a1.transparencyValue
    v6.ButtonOrFlyOut = createElement_4(
        "CanvasGroup",
        v7,
        {
            Content = if not FFlagExpChatPresetButtonGlobalTabFix then
                if a1.presetLayoutMode ~= Constants.LayoutMode.Tray then
                    Roact.createElement(
                        PresetChatFlyOut,
                        {
                            buttonIsCircular = false,
                            addTopPadding = a1.isChatWindowVisible,
                            textChannel = a1.targetTextChannel,
                            buttonSize = Small,
                            onSendChat = a1.onSendChat,
                            onSendGlobalChat = a1.onSendGlobalChat,
                        }
                    )
                else
                    Roact.createElement(
                        PresetChatButton,
                        {
                            isCircular = false,
                            size = Small,
                            addTopPadding = if not FFlagExpChatCenterMobilePresetButton then nil else a1.isChatWindowVisible,
                        }
                    )
            else
                if a1.isPresetButtonHidden then
                    nil
                else
                    if a1.presetLayoutMode ~= Constants.LayoutMode.Tray then
                        Roact.createElement(
                            PresetChatFlyOut,
                            {
                                buttonIsCircular = false,
                                addTopPadding = a1.isChatWindowVisible,
                                textChannel = a1.targetTextChannel,
                                buttonSize = Small,
                                onSendChat = a1.onSendChat,
                                onSendGlobalChat = a1.onSendGlobalChat,
                            }
                        )
                    else
                        Roact.createElement(
                            PresetChatButton,
                            {
                                isCircular = false,
                                size = Small,
                                addTopPadding = if not FFlagExpChatCenterMobilePresetButton then
                                    nil
                                else
                                    a1.isChatWindowVisible,
                            }
                        ),
        }
    )
    v4.PresetButton = createElement_3("Frame", v5, v6)
    local createElement_7 = Roact.createElement
    v5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, -ButtonWidth, 0, 0),
    }
    v6 = {}

    if not a1.showEnableChatButton then
        v1 = nil
    else
        local createElement_8 = Roact.createElement
        v7 = {
            chatWindowSettings = a1.chatWindowSettings,
            transparencyValue = a1.transparencyValue,
            addTopPadding = a1.isChatWindowVisible,
            onHovered = a1.onHovered,
            onUnhovered = a1.onUnhovered,
            isSpatialUIEnabled = a1.isSpatialUIEnabled,
        }
        local isChatWindowVisible_3 = a1.isChatWindowVisible or a1.isChatInputBarVisible
        v7.visible = isChatWindowVisible_3
        v7.onActivated = a1.onEnableChatActivated
        v1 = createElement_8(EnableChatButton, v7)
    end

    v6.EnableChatButton = v1
    v6.InputBar = if u260 then
        Roact.createElement(
            ChatInput,
            {
                addTopPadding = a1.isChatWindowVisible,
                onSendChat = a1.onSendChat,
                onSendGlobalChat = a1.onSendGlobalChat,
                transparencyValue = a1.transparencyValue,
                canLocalUserChat = a1.canLocalUserChat,
                resetTargetChannel = a1.resetTargetChannel,
                visible = a1.isChatInputBarVisible,
                onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                chatWindowSettings = a1.chatWindowSettings,
                isChannelBarVisible = a1.isChannelBarVisible,
                isSpatialUIEnabled = a1.isSpatialUIEnabled,
            }
        )
    else
        if not a1.isChatInputBarVisible then
            nil
        else
            Roact.createElement(
                ChatInput,
                {
                    addTopPadding = a1.isChatWindowVisible,
                    onSendChat = a1.onSendChat,
                    onSendGlobalChat = a1.onSendGlobalChat,
                    transparencyValue = a1.transparencyValue,
                    canLocalUserChat = a1.canLocalUserChat,
                    resetTargetChannel = a1.resetTargetChannel,
                    visible = a1.isChatInputBarVisible,
                    onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                    onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                    chatWindowSettings = a1.chatWindowSettings,
                    isChannelBarVisible = a1.isChannelBarVisible,
                    isSpatialUIEnabled = a1.isSpatialUIEnabled,
                }
            )
    v4.FillArea = createElement_7("Frame", v5, v6)

    return createElement("Frame", v3, v4)
end

local v2 = Roact.PureComponent:extend("AppLayout")
v2.defaultProps = {
    addTopPadding = true,
    canLocalUserChat = false,
    isChatInputBarVisible = true,
    isChatWindowVisible = true,
    isChannelBarVisible = false,
    renderingFriends = false,
    isExperienceChatRendered = true,
    LayoutOrder = 1,
    isSpatialUIEnabled = false,
    textTimer = Timer.new(Config.ChatWindowTextFadeOutTime),
    timer = Timer.new(Config.ChatWindowBackgroundFadeOutTime),
    canPlatformEnableChat = canPlatformEnableChat,
}
local u365 = {frequency = 1.25, dampingRatio = 1}

function v2.init(a1)
    -- Line: 253
    -- upvalues: FFlagDebugFriendsChat (val), Roact (val), FFlagExpChatTabShortcutNav (val)
    -- upvalues: FFlagExpChatGenericChatFocus (val), GetFocusNavigationStore (val), FFlagDebugExpChatPerf (val)
    -- upvalues: UserInputService (val), Otter (val), GetTransparencyStore (val)
    -- upvalues: getFFlagExpChatTriggerWindowStatusEvent (val), GetChatWindowStatusStore (val)
    -- upvalues: FFlagExpChatWindowStatusEventFixes (val), Players (val), TextChatService (val)
    -- upvalues: FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val), u365 (val), createEffect (val)
    -- upvalues: GetChatStatusStore (val), FFlagExpChatPresetChatEnabled (val), GetPresetChatStore (val)
    -- upvalues: Constants (val), FFlagExpChatPresetChatGamepadEnabled (val)
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), FFlagExpChatPresetChatSendEnabled (val)
    -- upvalues: FFlagExpChatUniverseChatPresetEnabled (val), FFlagExpChatPresetButtonGlobalTabFix (val)
    -- upvalues: GetChatLayoutStore (val), ReactFocusNavigation (val), InputType (val), GuiService (val)
    -- upvalues: FocusUtils (val)
    a1.state = {}
    a1.debugContainerRef = if not FFlagDebugFriendsChat then nil else Roact.createRef()

    function a1.setChatContainerRef(a1_2)
        -- Line: 263
        -- upvalues: FFlagDebugFriendsChat (upval), a1 (val), FFlagExpChatTabShortcutNav (upval)
        -- upvalues: FFlagExpChatGenericChatFocus (upval), GetFocusNavigationStore (upval)
        -- types: a1_2: userdata?
        if FFlagDebugFriendsChat and a1.debugContainerRef then
            a1.debugContainerRef.current = a1_2
        end

        if FFlagExpChatTabShortcutNav or FFlagExpChatGenericChatFocus then
            GetFocusNavigationStore(false).setChatRoot(a1_2)
        end
    end

    if FFlagDebugFriendsChat or FFlagDebugExpChatPerf then
        a1.debugInjectionThread = nil
        a1.debugKeybindConnection = UserInputService.InputBegan:Connect(function(a1_2, a2)
            -- Line: 281
            -- upvalues: a1 (val), FFlagDebugFriendsChat (upval)
            if a2 then
                return
            end

            if a1_2.KeyCode == Enum.KeyCode.K
                and a1_2:IsModifierKeyDown(Enum.ModifierKey.Ctrl) then
                a1:debugInjectFakeMessages()
                return
            end

            if FFlagDebugFriendsChat and a1_2.KeyCode == Enum.KeyCode.BackSlash then
                a1:debugSeedFocusNavigation()
            end
        end)
    end

    local v1, v2 = Roact.createBinding(0)
    a1.transparencyValue = v1
    a1.updateBackgroundTransparency = v2
    a1.backgroundTransparencyMotor = Otter.createSingleMotor(0)

    a1.backgroundTransparencyMotor:onStep(a1.updateBackgroundTransparency)

    v1, v2 = Roact.createBinding(0)
    a1.textTransparencyValue = v1
    a1.updateTextTransparencyValue = v2
    a1.textTransparencyMotor = Otter.createSingleMotor(0)

    a1.textTransparencyMotor:onStep(a1.updateTextTransparencyValue)

    local u51 = GetTransparencyStore(false)
    a1.ChatWindowStatusStore = if not getFFlagExpChatTriggerWindowStatusEvent() then
        nil
    else
        GetChatWindowStatusStore(false)

    if FFlagExpChatWindowStatusEventFixes then
        v2 = a1.ChatWindowStatusStore.getCurrentChatWindowState(false)
        a1.lastTrackedChatVisible = if v2 ~= "unknown" then v2 ~= "closed" else nil
    elseif getFFlagExpChatTriggerWindowStatusEvent() then
        a1.localPlayerLeavingConnection = Players.PlayerRemoving:Connect(function(a1_2)
            -- Line: 310
            -- upvalues: Players (upval), a1 (val), TextChatService (upval)
            if a1_2 == Players.LocalPlayer then
                a1.ChatWindowStatusStore.setPreviousChatWindowState(a1.ChatWindowStatusStore.getCurrentChatWindowState(false))

                local v1 = a1.ChatWindowStatusStore.getDurationUpdates(false)
                TextChatService:SendExpChatWindowStatusChange(v1.closedDuration, v1.openDuration, v1.backgroundIdleDuration, v1.textIdleDuration)
            end
        end)
    end

    if FFlagExpChatUseChatConfigStore then
        a1.ChatConfigurationStore = GetChatConfigurationStore(false)
    end

    function a1.isChatSurfaceVisibleForStatusTracking() -- Line: 332; upvalues: a1 (val)
        return a1.props.isChatWindowVisible or a1.props.isChatInputBarVisible
    end

    function a1.stampOpenForStatusTrackingIfNeeded()
        -- Line: 338
        -- upvalues: FFlagExpChatWindowStatusEventFixes (upval), a1 (val)
        if FFlagExpChatWindowStatusEventFixes
            and a1:isChatSurfaceVisibleForStatusTracking()
            and a1.ChatWindowStatusStore.getCurrentChatWindowState(false) ~= "open" then
            a1.ChatWindowStatusStore.setOpenTimerStarted(os.clock())
        end
    end

    function a1.stampBackgroundIdleForStatusTrackingIfNeeded()
        -- Line: 351
        -- upvalues: FFlagExpChatWindowStatusEventFixes (upval), a1 (val)
        if FFlagExpChatWindowStatusEventFixes
            and a1:isChatSurfaceVisibleForStatusTracking()
            and a1.ChatWindowStatusStore.getCurrentChatWindowState(false) == "textIdle" then
            a1.ChatWindowStatusStore.setBackgroundTimerStarted(os.clock())
        end
    end

    function a1.resetBackgroundTransparency()
        -- Line: 361
        -- upvalues: u51 (val), a1 (val), Otter (upval), FFlagExpChatWindowStatusEventFixes (upval)
        -- upvalues: getFFlagExpChatTriggerWindowStatusEvent (upval), u365 (upval)
        local v1 = u51.getIsFocused(false)
        a1.backgroundTransparencyMotor:setGoal((Otter.instant(0)))
        a1.props.timer:stop()
        a1:stampOpenForStatusTrackingIfNeeded()

        if v1 == false and a1.props.isSpatialUIEnabled == false then
            if FFlagExpChatWindowStatusEventFixes and not a1:isChatSurfaceVisibleForStatusTracking() then
                return
            end

            ;(a1.props.timer:start()):andThen(function()
                -- Line: 372
                -- upvalues: FFlagExpChatWindowStatusEventFixes (upval), a1 (upval)
                -- upvalues: getFFlagExpChatTriggerWindowStatusEvent (upval), Otter (upval), u365 (upval)
                if not FFlagExpChatWindowStatusEventFixes then
                    if getFFlagExpChatTriggerWindowStatusEvent() then
                        a1.ChatWindowStatusStore.setBackgroundTimerStarted(os.clock())
                    end
                elseif a1:isChatSurfaceVisibleForStatusTracking() then
                    a1.ChatWindowStatusStore.setBackgroundTimerStarted(os.clock())
                end

                local v1 = u365
                a1.backgroundTransparencyMotor:setGoal((Otter.spring(1, v1)))
            end)
        end
    end

    function a1.resetTextTransparency()
        -- Line: 385
        -- upvalues: u51 (val), a1 (val), Otter (upval), FFlagExpChatWindowStatusEventFixes (upval)
        -- upvalues: getFFlagExpChatTriggerWindowStatusEvent (upval), u365 (upval)
        local v1 = u51.getIsFocused(false)
        a1.textTransparencyMotor:setGoal((Otter.instant(0)))
        a1.props.textTimer:stop()
        a1:stampBackgroundIdleForStatusTrackingIfNeeded()

        if v1 == false then
            if FFlagExpChatWindowStatusEventFixes and not a1:isChatSurfaceVisibleForStatusTracking() then
                return
            end

            ;(a1.props.textTimer:start()):andThen(function()
                -- Line: 396
                -- upvalues: FFlagExpChatWindowStatusEventFixes (upval), a1 (upval)
                -- upvalues: getFFlagExpChatTriggerWindowStatusEvent (upval), Otter (upval), u365 (upval)
                if not FFlagExpChatWindowStatusEventFixes then
                    if getFFlagExpChatTriggerWindowStatusEvent() then
                        a1.ChatWindowStatusStore.setTextTimerStarted(os.clock())
                    end
                elseif a1:isChatSurfaceVisibleForStatusTracking() then
                    a1.ChatWindowStatusStore.setTextTimerStarted(os.clock())
                end

                local v1 = u365
                a1.textTransparencyMotor:setGoal((Otter.spring(1, v1)))
            end)
        end
    end

    a1.disposeBackgroundEffect = createEffect(function(a1_2) -- Line: 408; upvalues: u51 (val), a1 (val)
        u51.getLastActivity(a1_2)
        a1.resetBackgroundTransparency()
        a1.resetTextTransparency()
    end)
    a1.disposeTextEffect = createEffect(function(a1_2) -- Line: 414; upvalues: u51 (val), a1 (val)
        u51.getLastMessageActivity(a1_2)
        a1.resetTextTransparency()
    end)
    a1.disposeChatStatusEffect = createEffect(function(a1_2)
        -- Line: 419
        -- upvalues: GetChatStatusStore (upval), a1 (val)
        a1:setState({chatStatus = GetChatStatusStore(a1_2).getChatStatus(a1_2)})
    end)

    if FFlagExpChatPresetChatEnabled then
        a1.disposePresetFlyOutAvailableEffect = createEffect(function(a1_2)
            -- Line: 429
            -- upvalues: GetPresetChatStore (upval), Constants (upval), FFlagExpChatPresetChatGamepadEnabled (upval)
            -- upvalues: UserInputService (upval), FFlagLuaSupportMicroGamepadPreferredInput (upval), a1 (val)
            -- upvalues: FFlagExpChatPresetChatSendEnabled (upval), FFlagExpChatUniverseChatPresetEnabled (upval)
            -- upvalues: FFlagExpChatPresetButtonGlobalTabFix (upval)
            local v1 = GetPresetChatStore(a1_2)
            local v2 = v1.getIsEnabled(a1_2)
            local v3 = v1.getAccessLevel(a1_2)
            local v4 = v1.getLayoutModeOverride(a1_2)
            local FlyOut = if v4 == Constants.LayoutMode.Tray then
                v4
            else
                if v4 ~= Constants.LayoutMode.FlyOut then
                    if not FFlagExpChatPresetChatGamepadEnabled then
                        if not UserInputService.TouchEnabled then
                            Constants.LayoutMode.FlyOut
                        else
                            if UserInputService.MouseEnabled then
                                Constants.LayoutMode.FlyOut
                            else
                                Constants.LayoutMode.Tray
                    else
                        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                            Constants.LayoutMode.FlyOut
                        else
                            if not FFlagLuaSupportMicroGamepadPreferredInput then
                                if not UserInputService.TouchEnabled then
                                    Constants.LayoutMode.FlyOut
                                else
                                    if UserInputService.MouseEnabled then
                                        Constants.LayoutMode.FlyOut
                                    else
                                        Constants.LayoutMode.Tray
                            else
                                if UserInputService.PreferredInput
                                    ~= Enum.PreferredInput.MicroGamepad then
                                    if not UserInputService.TouchEnabled then
                                        Constants.LayoutMode.FlyOut
                                    else
                                        if UserInputService.MouseEnabled then
                                            Constants.LayoutMode.FlyOut
                                        else
                                            Constants.LayoutMode.Tray
                                else
                                    Constants.LayoutMode.FlyOut
                else
                    v4
            local v5 = {}
            local v6 = v2

            if v6 then
                v6 = FFlagExpChatPresetChatSendEnabled

                if v6 then
                    v6 = false

                    if v3 == Constants.AccessLevel.Enabled then
                        v6 = true

                        if a1.props.targetTextChannel == nil then
                            v6 = FFlagExpChatUniverseChatPresetEnabled
                        end
                    end
                end
            end

            v5.isPresetFlyOutAvailable = v6
            v5.isPresetChatAvailable = if not FFlagExpChatPresetButtonGlobalTabFix then
                nil
            else
                v2 and FFlagExpChatPresetChatSendEnabled and v3 == Constants.AccessLevel.Enabled
            v5.presetLayoutMode = FlyOut

            a1:setState(v5)
        end)
    end

    function a1.onAbsolutePositionChanged(a1, a2) -- Line: 475
        a2.AbsolutePositionWrite = a1.AbsolutePosition
    end

    function a1.onAbsoluteSizeChanged(a1, a2) -- Line: 479
        a2.AbsoluteSizeWrite = a1.AbsoluteSize
    end

    function a1.onChatFrameLayoutChanged(a1)
        -- Line: 483
        -- upvalues: FFlagExpChatPresetChatEnabled (upval), GetPresetChatStore (upval), GetChatLayoutStore (upval)
        if FFlagExpChatPresetChatEnabled then
            local v1 = a1.AbsolutePosition.Y + a1.AbsoluteSize.Y
            GetPresetChatStore(false).setChatWindowBottomY(v1)
        end

        GetChatLayoutStore(false).setChatWindowWidth(a1.AbsoluteSize.X)
    end

    a1.focusNavigationService = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    a1.topBorderRef = Roact.createRef()

    function a1.onContainerSelectionChanged(a1_2, a2, a3, a4)
        -- Line: 494
        -- upvalues: GetFocusNavigationStore (upval), u51 (val), a1 (val), FFlagExpChatGenericChatFocus (upval)
        -- upvalues: InputType (upval), UserInputService (upval), GuiService (upval), FocusUtils (upval)
        local v1 = false

        if a4 ~= nil then
            v1 = a4:IsDescendantOf(a1_2)
        end

        if not v1 then
            GetFocusNavigationStore(false).unfocusChatInputBar()
            u51.clearWindowFocusInput()

            return
        end

        u51.setWindowFocusInput()

        if a4 == a1.topBorderRef.current then
            if FFlagExpChatGenericChatFocus
                and (InputType.getInputGroup(UserInputService:GetLastInputType()))
                    ~= InputType.InputTypeConstants.Gamepad then
                GuiService.SelectedCoreObject = if a3 == nil then
                    nil
                else
                    if not a3:IsDescendantOf(a1_2) then nil else a3
                return
            end

            FocusUtils.FocusOnChrome(
                function() -- Line: 516; upvalues: GetFocusNavigationStore (upval)
                    GetFocusNavigationStore(false).unfocusChatInputBar()
                end,
                "chat"
            )
        end
    end
end

function v2:syncChatWindowVisibilityForStatusTracking()
    -- Line: 524
    -- upvalues: FFlagExpChatWindowStatusEventFixes (val)
    if not FFlagExpChatWindowStatusEventFixes then
        return
    end

    local v1 = self:isChatSurfaceVisibleForStatusTracking()

    if self.lastTrackedChatVisible == v1 then
        return
    end

    self.lastTrackedChatVisible = v1

    if v1 then
        self.ChatWindowStatusStore.setOpenTimerStarted(os.clock())
        return
    end

    self.ChatWindowStatusStore.setClosedTimerStarted(os.clock())
    self.props.timer:stop()
    self.props.textTimer:stop()
end

function v2.didMount(a1)
    -- Line: 544
    -- upvalues: FFlagExpChatWindowStatusEventFixes (val), Otter (val), u365 (val)
    -- upvalues: getFFlagExpChatTriggerWindowStatusEvent (val), FFlagExpChatWindowLayoutRules (val), Display (val)
    -- upvalues: createEffect (val), FFlagExpChatUseChatConfigStore (val)
    if not FFlagExpChatWindowStatusEventFixes then
        (a1.props.timer:start()):andThen(function()
            -- Line: 564
            -- upvalues: getFFlagExpChatTriggerWindowStatusEvent (upval), a1 (val), Otter (upval), u365 (upval)
            if getFFlagExpChatTriggerWindowStatusEvent() then
                a1.ChatWindowStatusStore.setBackgroundTimerStarted(os.clock())
            end

            local v1 = u365
            a1.backgroundTransparencyMotor:setGoal((Otter.spring(1, v1)))
        end)

        ;(a1.props.textTimer:start()):andThen(function()
            -- Line: 571
            -- upvalues: getFFlagExpChatTriggerWindowStatusEvent (upval), a1 (val), Otter (upval), u365 (upval)
            if getFFlagExpChatTriggerWindowStatusEvent() then
                a1.ChatWindowStatusStore.setTextTimerStarted(os.clock())
            end

            local v1 = u365
            a1.textTransparencyMotor:setGoal((Otter.spring(1, v1)))
        end)
    else
        a1:syncChatWindowVisibilityForStatusTracking()

        if a1:isChatSurfaceVisibleForStatusTracking() then
            (a1.props.timer:start()):andThen(function() -- Line: 549; upvalues: a1 (val), Otter (upval), u365 (upval)
                if a1:isChatSurfaceVisibleForStatusTracking() then
                    a1.ChatWindowStatusStore.setBackgroundTimerStarted(os.clock())
                end

                local v1 = u365
                a1.backgroundTransparencyMotor:setGoal((Otter.spring(1, v1)))
            end)

            ;(a1.props.textTimer:start()):andThen(function()
                -- Line: 556
                -- upvalues: a1 (val), Otter (upval), u365 (upval)
                if a1:isChatSurfaceVisibleForStatusTracking() then
                    a1.ChatWindowStatusStore.setTextTimerStarted(os.clock())
                end

                local v1 = u365
                a1.textTransparencyMotor:setGoal((Otter.spring(1, v1)))
            end)
        end
    end

    if FFlagExpChatWindowLayoutRules then
        local u48 = Display.GetDisplayStore(false)
        a1.disposeChatWindowLayoutEffect = createEffect(function(a1_2)
            -- Line: 581
            -- upvalues: u48 (val), FFlagExpChatUseChatConfigStore (upval), a1 (val)
            u48.getViewportSize(a1_2)
            u48.getDisplaySize(a1_2)

            if FFlagExpChatUseChatConfigStore and a1.ChatConfigurationStore then
                a1.ChatConfigurationStore.getChatWindowSettings(a1_2)
            end

            a1:updateChatWindowLayout()
        end)
    end
end

function v2:getChatWindowLayoutContext()
    -- Line: 592
    -- upvalues: FFlagExpChatUseChatConfigStore (val), Display (val), UserInputService (val), isTenFootInterface (val)
    local chatWindowSettings = if not FFlagExpChatUseChatConfigStore then
        self.props.chatWindowSettings
    else
        if not self.ChatConfigurationStore then
            self.props.chatWindowSettings
        else
            self.ChatConfigurationStore.getChatWindowSettings(false)
    local v1 = Display.GetDisplayStore(false)
    local v2 = v1.getViewportSize(false)

    if not (v2.X <= 1) and not (v2.Y <= 1) then
        local success, err = pcall(UserInputService.GetPlatform, UserInputService)
        return {
            orientation = if not (v2.X < v2.Y) then "Landscape" else "Portrait",
            displaySize = v1.getDisplaySize(false),
            viewingDistance = if not isTenFootInterface() then "Near" else "Far",
            platform = if not success then nil else err,
            viewportSizeInPoints = v2,
            developer = table.freeze({
                WidthScale = chatWindowSettings.WidthScale or 1,
                HeightScale = chatWindowSettings.HeightScale or 1,
                HorizontalAlignment = self.props.chatLayoutAlignment.HorizontalAlignment,
                VerticalAlignment = self.props.chatLayoutAlignment.VerticalAlignment,
            }),
        }
    end

    return nil
end

function v2:updateChatWindowLayout()
    -- Line: 620
    -- upvalues: tutils (val), resolveChatWindowLayout (val), ChatWindowLayoutRules (val)
    -- upvalues: ChatWindowLayoutCounters (val), Roact (val)
    local v1 = self:getChatWindowLayoutContext()

    if v1 ~= nil and not tutils.deepEqual(v1, self.chatWindowLayoutContext) then
        self.chatWindowLayoutContext = v1
        local v2 = resolveChatWindowLayout(v1, ChatWindowLayoutRules, self.state.chatWindowLayoutRule)
        local v3 = (if not v2 then nil else v2.name) or "none"

        if v3 ~= self.reportedChatWindowLayout then
            self.reportedChatWindowLayout = v3
            ChatWindowLayoutCounters.reportApplied(v3)
        end

        if v2 ~= self.state.chatWindowLayoutRule then
            self:setState({chatWindowLayoutRule = if v2 ~= nil then v2 else Roact.None})
        end
    end
end

function v2.didUpdate(a1, a2, a3)
    -- Line: 641
    -- upvalues: FFlagExpChatClearStaleSelectionOnClose (val), GuiService (val), GetTransparencyStore (val)
    -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatWindowStatusEventFixes (val)
    if FFlagExpChatClearStaleSelectionOnClose then
        local SelectedCoreObject

        if not a2.isChatWindowVisible then
            if a2.renderingFriends and not a1.props.renderingFriends then
                SelectedCoreObject = GuiService.SelectedCoreObject

                if SelectedCoreObject == nil or not SelectedCoreObject:IsDescendantOf(game) then
                    if SelectedCoreObject ~= nil then
                        GuiService.SelectedCoreObject = nil
                    end

                    GetTransparencyStore(false).clearWindowFocusInput()
                end
            end
        elseif not a1.props.isChatWindowVisible
            or a2.renderingFriends and not a1.props.renderingFriends then
            SelectedCoreObject = GuiService.SelectedCoreObject

            if SelectedCoreObject == nil or not SelectedCoreObject:IsDescendantOf(game) then
                if SelectedCoreObject ~= nil then
                    GuiService.SelectedCoreObject = nil
                end

                GetTransparencyStore(false).clearWindowFocusInput()
            end
        end
    end

    if FFlagExpChatWindowLayoutRules then
        a1:updateChatWindowLayout()

        local chatWindowLayoutRule = a1.state.chatWindowLayoutRule
        local isChatWindowVisible = not a2.isChatWindowVisible and a1.props.isChatWindowVisible
        local isChatWindowVisible_2 = a1.props.isChatWindowVisible
            and chatWindowLayoutRule ~= a3.chatWindowLayoutRule

        if isChatWindowVisible then
            if chatWindowLayoutRule and chatWindowLayoutRule.logExposure then
                chatWindowLayoutRule.logExposure()
            end
        elseif isChatWindowVisible_2 and chatWindowLayoutRule and chatWindowLayoutRule.logExposure then
            chatWindowLayoutRule.logExposure()
        end
    end

    if not FFlagExpChatWindowStatusEventFixes then
        return
    end

    local isChatWindowVisible_3 = a2.isChatWindowVisible or a2.isChatInputBarVisible
    local v1 = a1:isChatSurfaceVisibleForStatusTracking()

    if isChatWindowVisible_3 == v1 then
        return
    end

    a1:syncChatWindowVisibilityForStatusTracking()

    if v1 then
        a1.resetBackgroundTransparency()
        a1.resetTextTransparency()
    end
end

function v2.render(a1)
    -- Line: 690
    -- upvalues: FocusNavigationExperiment (val), getFFlagExpChatTriggerWindowStatusEvent (val)
    -- upvalues: FFlagExpChatWindowStatusEventFixes (val), FFlagExpChatUseChatConfigStore (val)
    -- upvalues: ClientSettingsUtility (val), showChatEnabledUI (val), isInExperienceUIVREnabled (val)
    -- upvalues: getFFlagExpChatConditionallyMountAppLayout (val), u324 (val), Config (val)
    -- upvalues: FFlagDebugForceEnableChatButtonOn (val), isChatRegionLocked (val), u254 (val)
    -- upvalues: FFlagExpChatPresetChatEnabled (val), FFlagExpChatPresetButtonGlobalTabFix (val)
    -- upvalues: FFlagExpChatUniverseChatPresetEnabled (val), Roact (val), FFlagDebugFriendsChat (val)
    -- upvalues: FFlagExpChatTabShortcutNav (val), FFlagExpChatGenericChatFocus (val), u266 (val)
    -- upvalues: FFlagExpChatEnableV2ChatWindow (val), FFlagExpChatKeepV2PoolMounted (val), ChatWindow (val)
    -- upvalues: FFlagExpChatPresetChatSendEnabled (val), PresetChatGate (val), Constants (val), PresetChatTray (val)
    -- upvalues: FFlagExpChatNewInputBar (val), PresetChatInputRow (val), manuallyInvokeAmpUpsell (val), ChatInput (val)
    -- upvalues: FriendsChatDependencyBridge (val), FriendsChatMain (val), EnableChatButton (val), u272 (val)
    -- upvalues: PresetChatButton (val), FFlagExpChatCenterMobilePresetButton (val)
    -- upvalues: FFlagExpChatPresetFullWidthButtonFixes (val), PresetChatFlyOut (val), u260 (val), ChannelBar (val)
    -- upvalues: SpatialUI (val), ChatPlatformProvider (val), ReactFocusNavigation (val), SelectionCursorProvider (val)
    -- upvalues: CursorProvider (val), withSelectionCursorProvider (val), CursorKind (val)
    local u150

    if FocusNavigationExperiment.isBackupExposureLoggingEnabled
        and a1.isChatSurfaceVisibleForStatusTracking() then
        FocusNavigationExperiment.logExposure()
    end

    if getFFlagExpChatTriggerWindowStatusEvent() and not FFlagExpChatWindowStatusEventFixes then
        if a1.props.isChatWindowVisible then
            a1.ChatWindowStatusStore.setOpenTimerStarted(os.clock())
        elseif not a1.props.isChatInputBarVisible then
            a1.ChatWindowStatusStore.setClosedTimerStarted(os.clock())
        else
            a1.ChatWindowStatusStore.setOpenTimerStarted(os.clock())
        end
    end

    local chatWindowSettings = if not FFlagExpChatUseChatConfigStore then
        a1.props.chatWindowSettings
    else
        if not a1.ChatConfigurationStore then
            a1.props.chatWindowSettings
        else
            a1.ChatConfigurationStore.getChatWindowSettings(false)
    local u44 = ClientSettingsUtility.getBackgroundTransparency(chatWindowSettings, a1.props.clientSettings)
    local u50 = ClientSettingsUtility.getBackgroundColor(chatWindowSettings, a1.props.clientSettings)
    local WITH_CHANNEL_CHATINPUT_BAR = nil
    local renderingFriends = a1.props.renderingFriends
    local isExperienceChatRendered = a1.props.isExperienceChatRendered
    local isChatInputBarVisible = a1.props.isChatInputBarVisible
    local chatStatus = a1.state.chatStatus
    local u65 = isChatInputBarVisible and showChatEnabledUI(chatStatus)

    if isInExperienceUIVREnabled then
        if not a1.props.isSpatialUIEnabled then
            WITH_CHANNEL_CHATINPUT_BAR = UDim2.fromScale(Config.ChatWindowSize.X.Scale * chatWindowSettings.WidthScale, Config.ChatWindowSize.Y.Scale * chatWindowSettings.HeightScale)
        else
            local isChannelBarVisible = getFFlagExpChatConditionallyMountAppLayout()
                and a1.props.isChannelBarVisible
            WITH_CHANNEL_CHATINPUT_BAR = if not isChannelBarVisible then
                if not isChannelBarVisible then
                    if isChannelBarVisible then
                        u324.DEFAULT
                    else
                        if not u65 then u324.DEFAULT else u324.WITH_CHATINPUT_BAR
                else
                    if u65 then
                        if isChannelBarVisible then
                            u324.DEFAULT
                        else
                            if not u65 then u324.DEFAULT else u324.WITH_CHATINPUT_BAR
                    else
                        u324.WITH_CHANNEL_BAR
            else
                if not u65 then
                    if not isChannelBarVisible then
                        if isChannelBarVisible then
                            u324.DEFAULT
                        else
                            if not u65 then u324.DEFAULT else u324.WITH_CHATINPUT_BAR
                    else
                        if u65 then
                            if isChannelBarVisible then
                                u324.DEFAULT
                            else
                                if not u65 then u324.DEFAULT else u324.WITH_CHATINPUT_BAR
                        else
                            u324.WITH_CHANNEL_BAR
                else
                    u324.WITH_CHANNEL_CHATINPUT_BAR
        end
    end

    local u123 = FFlagDebugForceEnableChatButtonOn

    if not u123 then
        u123 = not isChatRegionLocked()

        if u123 then
            u123 = a1.props.canPlatformEnableChat()

            if u123 then
                u123 = chatStatus == "AgeVerificationRequired"
            end
        end
    end

    local isPresetFlyOutAvailable = u254

    if isPresetFlyOutAvailable then
        isPresetFlyOutAvailable = FFlagExpChatPresetChatEnabled

        if isPresetFlyOutAvailable then
            isPresetFlyOutAvailable = a1.state.isPresetFlyOutAvailable
        end
    end

    local isPresetFlyOutAvailable_2 = FFlagExpChatPresetChatEnabled

    if isPresetFlyOutAvailable_2 then
        isPresetFlyOutAvailable_2 = a1.state.isPresetFlyOutAvailable

        if isPresetFlyOutAvailable_2 then
            isPresetFlyOutAvailable_2 = not u123

            if isPresetFlyOutAvailable_2 then
                isPresetFlyOutAvailable_2 = not u65
            end
        end
    end

    if not FFlagExpChatPresetButtonGlobalTabFix then
        u150 = nil
    else
        u150 = false

        if a1.state.isPresetChatAvailable == true then
            u150 = true

            if a1.props.targetTextChannel == nil then
                u150 = FFlagExpChatUniverseChatPresetEnabled
            end
        end
    end

    if FFlagExpChatPresetButtonGlobalTabFix then
        isPresetFlyOutAvailable = u254
            and FFlagExpChatPresetChatEnabled and a1.state.isPresetChatAvailable == true
        isPresetFlyOutAvailable_2 = FFlagExpChatPresetChatEnabled and u150 and not u123 and not u65
    end

    local function u175(a1_2)
        -- Line: 775
        -- upvalues: Roact (upval), a1 (val), isInExperienceUIVREnabled (upval), WITH_CHANNEL_CHATINPUT_BAR (ref)
        -- upvalues: Config (upval), chatWindowSettings (val), FFlagExpChatPresetChatEnabled (upval)
        -- upvalues: FFlagDebugFriendsChat (upval), FFlagExpChatTabShortcutNav (upval)
        -- upvalues: FFlagExpChatGenericChatFocus (upval), u50 (val), u44 (val), renderingFriends (val), u266 (upval)
        -- upvalues: isExperienceChatRendered (val), getFFlagExpChatConditionallyMountAppLayout (upval)
        -- upvalues: FFlagExpChatEnableV2ChatWindow (upval), FFlagExpChatKeepV2PoolMounted (upval), ChatWindow (upval)
        -- upvalues: FFlagExpChatPresetChatSendEnabled (upval), PresetChatGate (upval), Constants (upval)
        -- upvalues: PresetChatTray (upval), FFlagExpChatNewInputBar (upval), isPresetFlyOutAvailable (ref)
        -- upvalues: PresetChatInputRow (upval), u65 (ref), u123 (val), manuallyInvokeAmpUpsell (upval)
        -- upvalues: FFlagExpChatPresetButtonGlobalTabFix (upval), u150 (val), ChatInput (upval)
        -- upvalues: FriendsChatDependencyBridge (upval), FriendsChatMain (upval), EnableChatButton (upval)
        -- upvalues: isPresetFlyOutAvailable_2 (ref), u272 (upval), PresetChatButton (upval)
        -- upvalues: FFlagExpChatCenterMobilePresetButton (upval), FFlagExpChatPresetFullWidthButtonFixes (upval)
        -- upvalues: PresetChatFlyOut (upval), u260 (upval), ChannelBar (upval), SpatialUI (upval)
        -- upvalues: ChatPlatformProvider (upval)
        local v1
        local createElement = Roact.createElement
        local v2 = {
            AnchorPoint = a1.props.chatLayoutAlignment.AnchorPoint,
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 1,
            Position = a1.props.chatLayoutAlignment.Position,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
            SelectionGroup = true,
        }
        v2.Size = if isInExperienceUIVREnabled then
            WITH_CHANNEL_CHATINPUT_BAR
        else
            if not a1.props.isSpatialUIEnabled then
                UDim2.fromScale(Config.ChatWindowSize.X.Scale * chatWindowSettings.WidthScale, Config.ChatWindowSize.Y.Scale * chatWindowSettings.HeightScale)
            else
                UDim2.fromScale(0.95, 0.68)
        v2[Roact.Change.AbsoluteSize] = a1.onChatFrameLayoutChanged
        local AbsolutePosition = Roact.Change.AbsolutePosition
        v2[AbsolutePosition] = if not FFlagExpChatPresetChatEnabled then
            nil
        else
            a1.onChatFrameLayoutChanged
        v2[Roact.Event.SelectionChanged] = a1.onContainerSelectionChanged
        local Ref = Roact.Ref
        v2[Ref] = if FFlagDebugFriendsChat then
            a1.setChatContainerRef
        else
            if FFlagExpChatTabShortcutNav then
                a1.setChatContainerRef
            else
                if not FFlagExpChatGenericChatFocus then nil else a1.setChatContainerRef
        local v3 = {}
        local createElement_2 = Roact.createElement
        local v4 = {}
        local v5 = if not a1.props.isSpatialUIEnabled then
            Vector2.new(Config.ChatWindowMaxWidth, (1 / 0))
        else
            Vector2.new((1 / 0), (1 / 0))
        v4.MaxSize = v5
        v3.uiSizeConstraint = createElement_2("UISizeConstraint", v4)
        v3.layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = a1.props.chatLayoutAlignment.UIListLayoutVerticalAlignment,
            }
        )
        local createElement_4 = Roact.createElement
        v4 = {
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/TopRoundedRect8px.png",
            ImageColor3 = u50,
        }
        v4.ImageTransparency = a1.transparencyValue:map(function(a1)
            -- Line: 822
            -- upvalues: u44 (upval)
            -- types: a1: number
            local v1 = u44
            return v1 + a1 * (1 - v1)
        end)
        v4.LayoutOrder = 1
        v4.SelectionImageObject = a1_2
        v4.Selectable = true
        v4.ScaleType = Enum.ScaleType.Slice
        v4.Size = UDim2.new(1, 0, 0, 8)
        v4.SliceCenter = Rect.new(8, 8, 24, 32)
        v4.Visible = if a1.props.isChatWindowVisible then
            not a1.props.isChannelBarVisible
        else
            a1.props.isChatInputBarVisible and not a1.props.isChannelBarVisible
        v4[Roact.Event.MouseEnter] = a1.props.onHovered
        v4[Roact.Event.MouseLeave] = a1.props.onUnhovered
        v4[Roact.Ref] = a1.topBorderRef
        v5 = {}
        local createElement_5 = Roact.createElement
        local v6 = {MaxSize = Vector2.new(Config.ChatWindowMaxWidth, (1 / 0))}
        v5.uiSizeConstraint = createElement_5("UISizeConstraint", v6)
        v3.topBorder = createElement_4("ImageLabel", v4, v5)
        local createElement_6 = Roact.createElement
        v4 = {LayoutOrder = 1}
        v5 = if not renderingFriends then UDim2.new(1, 0, 0, 8) else UDim2.fromScale(1, 0)
        v4.Size = v5
        v4.Visible = a1.props.isChannelBarVisible
        v4.BackgroundTransparency = a1.transparencyValue:map(function(a1)
            -- Line: 850
            -- upvalues: u44 (upval)
            -- types: a1: number
            local v1 = u44
            return v1 + a1 * (1 - v1)
        end)
        v4.BackgroundColor3 = if not u266 then chatWindowSettings.BackgroundColor3 else u50
        v4.BorderSizePixel = 0
        v4[Roact.Event.MouseEnter] = a1.props.onHovered
        v4[Roact.Event.MouseLeave] = a1.props.onUnhovered
        v4.ZIndex = 0
        v3.topPadding = createElement_6("Frame", v4)
        v3.chatWindow = if isExperienceChatRendered then
            (if not getFFlagExpChatConditionallyMountAppLayout() then
                true
            else
                if not FFlagExpChatEnableV2ChatWindow then
                    a1.props.isChatWindowVisible
                else
                    if FFlagExpChatKeepV2PoolMounted then true else a1.props.isChatWindowVisible)
                and Roact.createElement(
                    ChatWindow,
                    {
                        LayoutOrder = 2,
                        size = UDim2.fromScale(1, 1),
                        transparencyValue = a1.transparencyValue,
                        textTransparency = a1.textTransparencyValue,
                        onHovered = a1.props.onHovered,
                        onUnhovered = a1.props.onUnhovered,
                        mutedUserIds = a1.props.mutedUserIds,
                        activateWhisperMode = a1.props.activateWhisperMode,
                        resetTargetChannel = a1.props.resetTargetChannel,
                        visible = a1.props.isChatWindowVisible,
                        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                        chatWindowSettings = chatWindowSettings,
                        showTranslationButton = a1.props.showTranslationButton,
                        isChannelBarVisible = a1.props.isChannelBarVisible,
                        isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                    }
                )
        else
            nil
        v3.presetChatTray = if not isExperienceChatRendered or not FFlagExpChatPresetChatEnabled then
            nil
        else
            if FFlagExpChatPresetChatSendEnabled then
                Roact.createElement(
                    PresetChatGate,
                    {
                        layoutMode = Constants.LayoutMode.Tray,
                        targetTextChannel = a1.props.targetTextChannel,
                    },
                    {
                        Tray = Roact.createElement(
                            PresetChatTray,
                            {
                                textChannel = a1.props.targetTextChannel,
                                onSendChat = a1.props.onSendChat,
                                onSendGlobalChat = a1.props.onSendGlobalChat,
                            }
                        ),
                    }
                )
            else
                nil

        if not isExperienceChatRendered or FFlagExpChatNewInputBar then
            v1 = nil
        elseif not isPresetFlyOutAvailable then
            v1 = Roact.createElement(
                ChatInput,
                {
                    LayoutOrder = 3,
                    addTopPadding = a1.props.isChatWindowVisible,
                    onSendChat = a1.props.onSendChat,
                    onSendGlobalChat = a1.props.onSendGlobalChat,
                    transparencyValue = a1.transparencyValue,
                    resetTargetChannel = a1.props.resetTargetChannel,
                    visible = u65,
                    onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                    onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                    chatWindowSettings = chatWindowSettings,
                    isChannelBarVisible = a1.props.isChannelBarVisible,
                    isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                }
            )
        else
            local createElement_10 = Roact.createElement
            v4 = {
                transparencyValue = a1.transparencyValue,
                backgroundColor3 = u50,
                backgroundTransparency = u44,
                isChatWindowVisible = a1.props.isChatWindowVisible,
                isChatInputBarVisible = u65,
                targetTextChannel = a1.props.targetTextChannel,
                onSendChat = a1.props.onSendChat,
                onSendGlobalChat = a1.props.onSendGlobalChat,
                resetTargetChannel = a1.props.resetTargetChannel,
                onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                chatWindowSettings = chatWindowSettings,
                isChannelBarVisible = a1.props.isChannelBarVisible,
                isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                showEnableChatButton = u123,
                onHovered = a1.props.onHovered,
                onUnhovered = a1.props.onUnhovered,
                onEnableChatActivated = function() -- Line: 922; upvalues: manuallyInvokeAmpUpsell (upval)
                    manuallyInvokeAmpUpsell("InExperienceTextChatUpsell")
                end,
                presetLayoutMode = a1.state.presetLayoutMode,
                isPresetButtonHidden = if not FFlagExpChatPresetButtonGlobalTabFix then nil else not u150,
            }
            v1 = createElement_10(PresetChatInputRow, v4)
        end

        v3.chatInputBar = v1
        v3.friendsChat = if not renderingFriends or not a1.props.isChatWindowVisible then
            nil
        else
            Roact.createElement(
                FriendsChatDependencyBridge,
                {},
                {
                    friendsChatMain = Roact.createElement(
                        FriendsChatMain,
                        {
                            parentLayoutOrder = 2,
                            chatWindowSettings = chatWindowSettings,
                            transparencyValue = a1.transparencyValue,
                            textTransparency = a1.textTransparencyValue,
                            isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                            isChannelBarVisible = a1.props.isChannelBarVisible,
                            onHovered = a1.props.onHovered,
                            onUnhovered = a1.props.onUnhovered,
                            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                            onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                        }
                    ),
                }
            )

        if not isExperienceChatRendered or FFlagExpChatNewInputBar or isPresetFlyOutAvailable then
            v1 = nil
        elseif u123 then
            local createElement_14 = Roact.createElement
            v4 = {
                LayoutOrder = 3,
                chatWindowSettings = chatWindowSettings,
                transparencyValue = a1.transparencyValue,
                addTopPadding = a1.props.isChatWindowVisible,
                onHovered = a1.props.onHovered,
                onUnhovered = a1.props.onUnhovered,
                isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
            }
            local isChatWindowVisible_2 = a1.props.isChatWindowVisible
                or a1.props.isChatInputBarVisible
            v4.visible = isChatWindowVisible_2

            function v4.onActivated() -- Line: 984; upvalues: manuallyInvokeAmpUpsell (upval)
                manuallyInvokeAmpUpsell("InExperienceTextChatUpsell")
            end

            v1 = createElement_14(EnableChatButton, v4)
        else
            v1 = nil
        end

        v3.enableChatButton = v1

        if not isExperienceChatRendered then
            v1 = nil
        elseif FFlagExpChatNewInputBar then
            local createElement_21, createElement_22, createElement_23, isChatWindowVisible_6, v7, v8, v9, v10
            local createElement_15 = Roact.createElement
            v4 = {AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = u50}
            v4.BackgroundTransparency = a1.transparencyValue:map(function(a1)
                -- Line: 993
                -- upvalues: u44 (upval)
                -- types: a1: number
                return u44 + a1 * (1 - u44)
            end)
            v4.BorderSizePixel = 0
            v4.LayoutOrder = 3
            v4.Size = UDim2.fromScale(1, 0)
            v4.Visible = if not FFlagExpChatPresetChatEnabled then
                true
            else
                a1.props.isChatWindowVisible or a1.props.isChatInputBarVisible
            v4.ZIndex = 2
            v4[Roact.Event.MouseEnter] = a1.props.onHovered
            v4[Roact.Event.MouseLeave] = a1.props.onUnhovered
            v5 = {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }
            local createElement_17 = Roact.createElement
            v6 = {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}
            v5.UIPadding = createElement_17("UIPadding", v6)

            if not FFlagExpChatPresetChatEnabled
                or not (if not FFlagExpChatPresetButtonGlobalTabFix then
                    a1.state.isPresetFlyOutAvailable
                else
                    u150) then
                v10 = nil
            else
                local createElement_18 = Roact.createElement
                v6 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    GroupTransparency = a1.transparencyValue,
                }
                v7 = if not isPresetFlyOutAvailable_2 then
                    UDim2.fromOffset(Config.PresetChat.ButtonWidth, 0)
                else
                    UDim2.fromScale(1, 0)
                v6.Size = v7
                v6.Visible = if not u272 then
                    nil
                else
                    a1.props.isChatWindowVisible or a1.props.isChatInputBarVisible
                v7 = {}

                if a1.state.presetLayoutMode ~= Constants.LayoutMode.Tray then
                    v8 = Roact.createElement(
                        PresetChatFlyOut,
                        {
                            addTopPadding = a1.props.isChatWindowVisible,
                            fullWidthButton = isPresetFlyOutAvailable_2,
                            textChannel = a1.props.targetTextChannel,
                            onSendChat = a1.props.onSendChat,
                            onSendGlobalChat = a1.props.onSendGlobalChat,
                        }
                    )
                else
                    local createElement_19 = Roact.createElement
                    v9 = {
                        baseTransparency = 0,
                        targetTextChannel = a1.props.targetTextChannel,
                        addTopPadding = if not FFlagExpChatCenterMobilePresetButton then
                            nil
                        else
                            a1.props.isChatWindowVisible,
                        fullWidth = if not FFlagExpChatPresetFullWidthButtonFixes then nil else isPresetFlyOutAvailable_2,
                    }
                    v8 = createElement_19(PresetChatButton, v9)
                end

                v7.PresetEntry = v8
                v10 = createElement_18("CanvasGroup", v6, v7)
            end

            v5.presetFlyOutWrapper = v10

            if u260 then
                createElement_21 = Roact.createElement
                v6 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    AutomaticSize = if not u260 then
                        Enum.AutomaticSize.Y
                    else
                        if not isPresetFlyOutAvailable_2 then
                            Enum.AutomaticSize.Y
                        else
                            Enum.AutomaticSize.None,
                }
                v7 = if not u260 or not isPresetFlyOutAvailable_2 then
                    UDim2.new(1, if not (if not FFlagExpChatPresetButtonGlobalTabFix then a1.state.isPresetFlyOutAvailable else u150) then 0 else -(Config.PresetChat.ButtonWidth + 8), 0, 0)
                else
                    UDim2.new(0, 0, 0, 0)
                v6.Size = v7
                v6.Visible = if not u260 then nil else not isPresetFlyOutAvailable_2
                v7 = {}

                if not u123 then
                    v8 = nil
                else
                    createElement_22 = Roact.createElement
                    v9 = {
                        chatWindowSettings = chatWindowSettings,
                        transparencyValue = a1.transparencyValue,
                        addTopPadding = a1.props.isChatWindowVisible,
                        onHovered = a1.props.onHovered,
                        onUnhovered = a1.props.onUnhovered,
                        isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                    }
                    isChatWindowVisible_6 = a1.props.isChatWindowVisible
                        or a1.props.isChatInputBarVisible
                    v9.visible = isChatWindowVisible_6

                    function v9.onActivated() -- Line: 1088; upvalues: manuallyInvokeAmpUpsell (upval)
                        manuallyInvokeAmpUpsell("InExperienceTextChatUpsell")
                    end

                    v8 = createElement_22(EnableChatButton, v9)
                end

                v7.enableChatButton = v8

                if u260 then
                    createElement_23 = Roact.createElement
                    v9 = {
                        suppressOuterBackground = true,
                        addTopPadding = a1.props.isChatWindowVisible,
                        onSendChat = a1.props.onSendChat,
                        onSendGlobalChat = a1.props.onSendGlobalChat,
                        transparencyValue = a1.transparencyValue,
                        resetTargetChannel = a1.props.resetTargetChannel,
                        visible = if not u260 then nil else u65,
                        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                        chatWindowSettings = chatWindowSettings,
                        isChannelBarVisible = a1.props.isChannelBarVisible,
                        isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                        onHovered = a1.props.onHovered,
                        onUnhovered = a1.props.onUnhovered,
                    }
                    v8 = createElement_23(ChatInput, v9)
                elseif not u65 then
                    v8 = nil
                else
                    createElement_23 = Roact.createElement
                    v9 = {
                        suppressOuterBackground = true,
                        addTopPadding = a1.props.isChatWindowVisible,
                        onSendChat = a1.props.onSendChat,
                        onSendGlobalChat = a1.props.onSendGlobalChat,
                        transparencyValue = a1.transparencyValue,
                        resetTargetChannel = a1.props.resetTargetChannel,
                        visible = if not u260 then nil else u65,
                        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                        chatWindowSettings = chatWindowSettings,
                        isChannelBarVisible = a1.props.isChannelBarVisible,
                        isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                        onHovered = a1.props.onHovered,
                        onUnhovered = a1.props.onUnhovered,
                    }
                    v8 = createElement_23(ChatInput, v9)
                end

                v7.chatInputBar = v8
                v10 = createElement_21("Frame", v6, v7)
            elseif isPresetFlyOutAvailable_2 then
                v10 = nil
            else
                createElement_21 = Roact.createElement
                v6 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    AutomaticSize = if not u260 then
                        Enum.AutomaticSize.Y
                    else
                        if not isPresetFlyOutAvailable_2 then
                            Enum.AutomaticSize.Y
                        else
                            Enum.AutomaticSize.None,
                }
                v7 = if not u260 or not isPresetFlyOutAvailable_2 then
                    UDim2.new(1, if not (if not FFlagExpChatPresetButtonGlobalTabFix then a1.state.isPresetFlyOutAvailable else u150) then 0 else -(Config.PresetChat.ButtonWidth + 8), 0, 0)
                else
                    UDim2.new(0, 0, 0, 0)
                v6.Size = v7
                v6.Visible = if not u260 then nil else not isPresetFlyOutAvailable_2
                v7 = {}

                if not u123 then
                    v8 = nil
                else
                    createElement_22 = Roact.createElement
                    v9 = {
                        chatWindowSettings = chatWindowSettings,
                        transparencyValue = a1.transparencyValue,
                        addTopPadding = a1.props.isChatWindowVisible,
                        onHovered = a1.props.onHovered,
                        onUnhovered = a1.props.onUnhovered,
                        isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                    }
                    isChatWindowVisible_6 = a1.props.isChatWindowVisible
                        or a1.props.isChatInputBarVisible
                    v9.visible = isChatWindowVisible_6

                    function v9.onActivated() -- Line: 1088; upvalues: manuallyInvokeAmpUpsell (upval)
                        manuallyInvokeAmpUpsell("InExperienceTextChatUpsell")
                    end

                    v8 = createElement_22(EnableChatButton, v9)
                end

                v7.enableChatButton = v8

                if u260 then
                    createElement_23 = Roact.createElement
                    v9 = {
                        suppressOuterBackground = true,
                        addTopPadding = a1.props.isChatWindowVisible,
                        onSendChat = a1.props.onSendChat,
                        onSendGlobalChat = a1.props.onSendGlobalChat,
                        transparencyValue = a1.transparencyValue,
                        resetTargetChannel = a1.props.resetTargetChannel,
                        visible = if not u260 then nil else u65,
                        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                        chatWindowSettings = chatWindowSettings,
                        isChannelBarVisible = a1.props.isChannelBarVisible,
                        isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                        onHovered = a1.props.onHovered,
                        onUnhovered = a1.props.onUnhovered,
                    }
                    v8 = createElement_23(ChatInput, v9)
                elseif not u65 then
                    v8 = nil
                else
                    createElement_23 = Roact.createElement
                    v9 = {
                        suppressOuterBackground = true,
                        addTopPadding = a1.props.isChatWindowVisible,
                        onSendChat = a1.props.onSendChat,
                        onSendGlobalChat = a1.props.onSendGlobalChat,
                        transparencyValue = a1.transparencyValue,
                        resetTargetChannel = a1.props.resetTargetChannel,
                        visible = if not u260 then nil else u65,
                        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                        chatWindowSettings = chatWindowSettings,
                        isChannelBarVisible = a1.props.isChannelBarVisible,
                        isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
                        onHovered = a1.props.onHovered,
                        onUnhovered = a1.props.onUnhovered,
                    }
                    v8 = createElement_23(ChatInput, v9)
                end

                v7.chatInputBar = v8
                v10 = createElement_21("Frame", v6, v7)
            end

            v5.fillArea = v10
            v1 = createElement_15("Frame", v4, v5)
        else
            v1 = nil
        end

        v3.chatInputRow = v1
        local isChannelBarVisible = if not getFFlagExpChatConditionallyMountAppLayout() then
            true
        else
            a1.props.isChannelBarVisible

        if isChannelBarVisible then
            local createElement_24 = Roact.createElement
            v4 = {
                LayoutOrder = if not renderingFriends then 4 else 100,
                size = UDim2.fromScale(1, 1),
                transparencyValue = a1.transparencyValue,
                onHovered = a1.props.onHovered,
                onUnhovered = a1.props.onUnhovered,
                chatWindowSettings = chatWindowSettings,
                visible = a1.props.isChannelBarVisible,
                topBorderRef = a1.topBorderRef,
            }
            isChannelBarVisible = createElement_24(ChannelBar, v4)
        end

        v3.channelBar = isChannelBarVisible

        if not renderingFriends then
            local createElement_25 = Roact.createElement
            v4 = {
                Name = "bottomBorder",
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/BottomRoundedRect8px.png",
                ImageColor3 = u50,
                ImageTransparency = a1.transparencyValue:map(function(a1) -- Line: 1136; upvalues: u44 (upval); types: a1: number
                    local v1 = u44
                    return v1 + a1 * (1 - v1)
                end),
                LayoutOrder = 5,
                ScaleType = Enum.ScaleType.Slice,
                Size = UDim2.new(1, 0, 0, 8),
                SliceCenter = Rect.new(8, 0, 24, 16),
            }
            local isChatWindowVisible_7 = a1.props.isChatWindowVisible
                or a1.props.isChatInputBarVisible
            v4.Visible = isChatWindowVisible_7
            v4[Roact.Event.MouseEnter] = a1.props.onHovered
            v4[Roact.Event.MouseLeave] = a1.props.onUnhovered
            v1 = createElement_25(
                "ImageLabel",
                v4,
                {
                    uiSizeConstraint = Roact.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(Config.ChatWindowMaxWidth, (1 / 0))}
                    ),
                }
            )
        else
            v1 = nil
        end

        v3.bottomBorder = v1

        return Roact.createElement(
            SpatialUI.Provider,
            {value = {isSpatialUIEnabled = a1.props.isSpatialUIEnabled}},
            {
                appLayout = Roact.createElement(
                    ChatPlatformProvider,
                    {},
                    {appLayout = createElement("Frame", v2, v3)}
                ),
            }
        )
    end

    return (Roact.createElement(
        ReactFocusNavigation.FocusNavigationContext.Provider,
        {value = a1.focusNavigationService},
        {
            CursorProvider = Roact.createElement(
                SelectionCursorProvider,
                {},
                {
                    NewCursorProvider = Roact.createElement(
                        CursorProvider,
                        {},
                        {
                            withSelectionCursorProvider(function(a1)
                                -- Line: 1171
                                -- upvalues: u175 (val), CursorKind (upval)
                                return u175(a1(CursorKind.Invisible))
                            end),
                        }
                    ),
                }
            ),
        }
    ))
end

function v2:debugInjectFakeMessages()
    -- Line: 1186
    -- upvalues: GetFriendsChatRealtimeStore (val), FStringDebugFriendsChatConversationId (val)
    -- upvalues: GetConversationMessageStore (val), GetConversationMessageListStore (val), GetMessagesStore (val)
    if self.debugInjectionThread ~= nil then
        task.cancel(self.debugInjectionThread)

        self.debugInjectionThread = nil
    end

    local renderingFriends = self.props.renderingFriends
    local u15 = GetFriendsChatRealtimeStore(false).getActiveConversationId(false)

    if not u15 then
        u15 = FStringDebugFriendsChatConversationId
    end

    if not renderingFriends then
        self.debugInjectionThread = task.spawn(function()
            -- Line: 1199
            -- upvalues: renderingFriends (val), GetConversationMessageStore (upval)
            -- upvalues: GetConversationMessageListStore (upval), GetMessagesStore (upval), u15 (val), self (val)
            local upsertMessages, v1, v2
            local v3 = if not renderingFriends then nil else GetConversationMessageStore(false)
            local v4 = if not renderingFriends then nil else GetConversationMessageListStore(false)
            local v5 = if renderingFriends then nil else GetMessagesStore(false)

            for i = 1, 50 do
                if renderingFriends then
                    v1 = ("debug-fake-%*-%*"):format(tostring((os.clock())), i)
                    upsertMessages = v3.upsertMessages
                    v2 = {}
                    v2[v1] = {
                        type = "user",
                        id = v1,
                        content = ("Fake friends-chat debug message #%*"):format(i),
                        created_at = DateTime.now():ToIsoDate(),
                        sender_user_id = (i - 1) % 5 + 1,
                    }

                    upsertMessages(v2)

                    v4.prependMessages(
                        u15,
                        {v1}
                    )
                elseif v5 ~= nil then
                    v5.addSystemMessage(("Fake exp-chat debug message #%*"):format(i), "RBXGeneral", nil, nil, false)
                end

                if i < 50 then
                    task.wait(0.1)
                end
            end

            self.debugInjectionThread = nil
        end)
        return
    end

    if u15 ~= nil and u15 ~= "" then
        self.debugInjectionThread = task.spawn(function()
            -- Line: 1199
            -- upvalues: renderingFriends (val), GetConversationMessageStore (upval)
            -- upvalues: GetConversationMessageListStore (upval), GetMessagesStore (upval), u15 (val), self (val)
            local upsertMessages, v1, v2
            local v3 = if not renderingFriends then nil else GetConversationMessageStore(false)
            local v4 = if not renderingFriends then nil else GetConversationMessageListStore(false)
            local v5 = if renderingFriends then nil else GetMessagesStore(false)

            for i = 1, 50 do
                if renderingFriends then
                    v1 = ("debug-fake-%*-%*"):format(tostring((os.clock())), i)
                    upsertMessages = v3.upsertMessages
                    v2 = {}
                    v2[v1] = {
                        type = "user",
                        id = v1,
                        content = ("Fake friends-chat debug message #%*"):format(i),
                        created_at = DateTime.now():ToIsoDate(),
                        sender_user_id = (i - 1) % 5 + 1,
                    }

                    upsertMessages(v2)

                    v4.prependMessages(
                        u15,
                        {v1}
                    )
                elseif v5 ~= nil then
                    v5.addSystemMessage(("Fake exp-chat debug message #%*"):format(i), "RBXGeneral", nil, nil, false)
                end

                if i < 50 then
                    task.wait(0.1)
                end
            end

            self.debugInjectionThread = nil
        end)
    end
end

local function isVisibleWithin(a1, a2) -- Line: 1234; types: a1: userdata, a2: userdata
    local Parent = a1

    while Parent ~= nil do
        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if Parent == v1 then
            break
        end

        Parent = Parent.Parent
    end

    return true
end

function v2:debugSeedFocusNavigation() -- Line: 1253; upvalues: isVisibleWithin (val), GuiService (val)
    local current

    if (if not self.debugContainerRef then nil else self.debugContainerRef.current) == nil then
        return
    end

    local current_2 = if not self.topBorderRef then nil else self.topBorderRef.current

    for i, j in current:GetDescendants() do
        if j:IsA("GuiObject")
            and j.Selectable
            and j ~= current_2
            and isVisibleWithin(j, current) then
            GuiService.SelectedCoreObject = j
            return
        end
    end
end

function v2.willUnmount(a1)
    -- Line: 1272
    -- upvalues: FFlagExpChatWindowStatusEventFixes (val), getFFlagExpChatTriggerWindowStatusEvent (val)
    -- upvalues: FFlagExpChatUseChatConfigStore (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: FFlagExpChatWindowLayoutRules (val)
    if FFlagExpChatWindowStatusEventFixes then
        a1.props.timer:stop()
        a1.props.textTimer:stop()

        if a1.ChatWindowStatusStore.getCurrentChatWindowState(false) ~= "closed" then
            a1.ChatWindowStatusStore.setClosedTimerStarted(os.clock())
        end
    end

    if a1.debugKeybindConnection then
        a1.debugKeybindConnection:Disconnect()

        a1.debugKeybindConnection = nil
    end

    if a1.debugInjectionThread ~= nil then
        task.cancel(a1.debugInjectionThread)

        a1.debugInjectionThread = nil
    end

    a1.disposeBackgroundEffect()
    a1.disposeTextEffect()
    a1.textTransparencyMotor:destroy()
    a1.backgroundTransparencyMotor:destroy()

    if getFFlagExpChatTriggerWindowStatusEvent() and a1.localPlayerLeavingConnection then
        a1.localPlayerLeavingConnection:Disconnect()
    end

    if FFlagExpChatUseChatConfigStore and a1.disposeChatWindowSettingsEffect then
        a1.disposeChatWindowSettingsEffect()
    end

    if FFlagExpChatUseChatConfigStore and a1.disposeChatInputBarSettingsEffect then
        a1.disposeChatInputBarSettingsEffect()
    end

    if a1.disposeChatStatusEffect then
        a1.disposeChatStatusEffect()
    end

    if FFlagExpChatPresetChatEnabled and a1.disposePresetFlyOutAvailableEffect then
        a1.disposePresetFlyOutAvailableEffect()
    end

    if FFlagExpChatWindowLayoutRules and a1.disposeChatWindowLayoutEffect then
        a1.disposeChatWindowLayoutEffect()
    end
end

return v2