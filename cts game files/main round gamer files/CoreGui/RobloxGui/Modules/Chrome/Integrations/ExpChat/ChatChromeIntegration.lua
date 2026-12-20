-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.ExpChat.ChatChromeIntegration
-- Decompile time: 41.27 ms

local ChatVisible
local Chrome = script:FindFirstAncestor("Chrome")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local TextChatService = game:GetService("TextChatService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local ChromeIntegrationUtils = require(Chrome.Integrations.ChromeIntegrationUtils)
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local FocusSelectExpChat = require(Chrome.ChromeShared.Utility.FocusSelectExpChat)
local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local MappedSignal = ChromeUtils.MappedSignal
local GameSettings = UserSettings().GameSettings
local GuiService = game:GetService("GuiService")
local GamepadUtils = require(CorePackages.Workspace.Packages.InputUi).Gamepad.GamepadUtils
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local default = require(script.Parent.ChatIconVisibleSignals).default
local SignalsUtils = require(CorePackages.Workspace.Packages.SignalsUtils)
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local UnibarStyle = Chrome_2.UnibarStyle
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement

if require(RobloxGui.Modules.Flags.FFlagDebugDisableExperienceChatMain) then
    return nil
end

local ExpChat = require(CorePackages.Workspace.Packages.ExpChat)
local u143 = ExpChat.Stores.GetFocusNavigationStore(false)
local GetMessagesStore = ExpChat.Stores.GetMessagesStore
local shouldSkipHistoricalMessage = ExpChat.shouldSkipHistoricalMessage
local isHistoricalMessage = ExpChat.isHistoricalMessage
local shouldSuppressUnreadForTabMetadata = ExpChat.shouldSuppressUnreadForTabMetadata
local GetFriendsChatIconUnreadStore = require(CorePackages.Workspace.Packages.FriendsChat.GetFriendsChatIconUnreadStore)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagExpChatWindowSyncUnibar = SharedFlags.FFlagExpChatWindowSyncUnibar
local FFlagExpChatInitializeWindowFromGameSettings = SharedFlags.FFlagExpChatInitializeWindowFromGameSettings
local FFlagRemoveFriendsChatUnibarEntrypoints = SharedFlags.FFlagRemoveFriendsChatUnibarEntrypoints
local FFlagExpChatCanShowFriendsTab = SharedFlags.FFlagExpChatCanShowFriendsTab
local FFlagSideSheetHeaderChatIcon = SharedFlags.FFlagSideSheetHeaderChatIcon
local FFlagExpChatHistoricalMessagesUnibarUnread = SharedFlags.FFlagExpChatHistoricalMessagesUnibarUnread
local FFlagExpChatHistoricalUnreadExcludeLocalUser = SharedFlags.FFlagExpChatHistoricalUnreadExcludeLocalUser
local FFlagExpChatContinuousListeningChatIconDot = SharedFlags.FFlagExpChatContinuousListeningChatIconDot
local RedDot = if not FFlagExpChatContinuousListeningChatIconDot then
    nil
else
    require(Chrome.Integrations.RedDot)
local GetDictationStateStore = if not FFlagExpChatContinuousListeningChatIconDot then
    nil
else
    ExpChat.Stores.GetDictationStateStore
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local getExperienceChatVisualConfig = require(CorePackages.Workspace.Packages.ExpChat).getExperienceChatVisualConfig
local ExpChatShared = require(CorePackages.Workspace.Packages.ExpChatShared)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local shouldRenderTextChannelInDefaultWindow = ExpChatShared.shouldRenderTextChannelInDefaultWindow
local getTextChannelDisplayMode = ExpChatShared.getTextChannelDisplayMode
local u213 = game:DefineFastFlag("ExpChatSuppressWelcomeMessageUnibarUnread", false)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local ExpChatPerfTracker = ExpChat.ExpChatPerfTracker
local ExpChatJoinIntent = require(CorePackages.Workspace.Packages.ExpChatJoinIntent)
local FStringOpenChatOnJoinNotificationTypes = ExpChatJoinIntent.FStringOpenChatOnJoinNotificationTypes
local u234 = 0

if not FFlagExpChatInitializeWindowFromGameSettings then
    ChatVisible = ChatSelector:GetVisibility()
else
    ChatVisible = GameSettings.ChatVisible
    ChatSelector:SetVisible(ChatVisible)
end

local u249 = nil
local VisibilityStateChanged = ChatSelector.VisibilityStateChanged
local u252 = 0
local u253 = false

local function readHistoricalWindowMessageCount(a1)
    -- Line: 109
    -- upvalues: GetMessagesStore (val), FFlagExpChatHistoricalUnreadExcludeLocalUser (val)
    local v1 = GetMessagesStore(a1)
    local getHistoricalWindowUnreadCount = if not FFlagExpChatHistoricalUnreadExcludeLocalUser then
        v1.getHistoricalWindowMessageCount
    else
        v1.getHistoricalWindowUnreadCount

    if getHistoricalWindowUnreadCount then
        return (getHistoricalWindowUnreadCount(a1))
    end

    return 0
end

local function getHistoricalUnreadCount()
    -- Line: 117
    -- upvalues: GetMessagesStore (val), FFlagExpChatHistoricalUnreadExcludeLocalUser (val), u252 (ref)
    local v1
    local v2 = GetMessagesStore(false)
    local getHistoricalWindowUnreadCount = if not FFlagExpChatHistoricalUnreadExcludeLocalUser then
        v2.getHistoricalWindowMessageCount
    else
        v2.getHistoricalWindowUnreadCount
    u252 = math.min(u252, if not getHistoricalWindowUnreadCount then 0 else getHistoricalWindowUnreadCount(false))

    return v1 - u252
end

local function acknowledgeHistoricalMessages()
    -- Line: 123
    -- upvalues: u252 (ref), GetMessagesStore (val), FFlagExpChatHistoricalUnreadExcludeLocalUser (val)
    local v1 = GetMessagesStore(false)
    local getHistoricalWindowUnreadCount = if not FFlagExpChatHistoricalUnreadExcludeLocalUser then
        v1.getHistoricalWindowMessageCount
    else
        v1.getHistoricalWindowUnreadCount
    u252 = if not getHistoricalWindowUnreadCount then 0 else getHistoricalWindowUnreadCount(false)
end

local function updateUnreadNotification()
    -- Line: 127
    -- upvalues: u249 (ref), FFlagExpChatHistoricalMessagesUnibarUnread (val), GetMessagesStore (val)
    -- upvalues: FFlagExpChatHistoricalUnreadExcludeLocalUser (val), u252 (ref), GetFriendsChatIconUnreadStore (val)
    -- upvalues: u234 (ref), ChatVisible (ref)
    local v1, v2, v3

    if not u249.notification then
        return
    end

    if not FFlagExpChatHistoricalMessagesUnibarUnread then
        v1 = 0
    else
        v3 = GetMessagesStore(false)
        local getHistoricalWindowUnreadCount = if not FFlagExpChatHistoricalUnreadExcludeLocalUser then
            v3.getHistoricalWindowMessageCount
        else
            v3.getHistoricalWindowUnreadCount
        u252 = math.min(u252, if not getHistoricalWindowUnreadCount then 0 else getHistoricalWindowUnreadCount(false))
        v1 = v2 - u252
    end

    v2 = (GetFriendsChatIconUnreadStore(false)).getUnreadCountToDisplay(false)
    v3 = u234 + v2 + v1

    if not ChatVisible and v3 ~= 0 then
        u249.notification:fireCount(v3)
        return
    end

    u249.notification:clear()
end

local function localUserCanChat() -- Line: 145; upvalues: RunService (val), Chat (val), Players (val)
    if RunService:IsStudio() then
        return true
    end

    local success, err = pcall(function() -- Line: 147; upvalues: Chat (upval), Players (upval)
        return Chat:CanUserChatAsync(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
    end)

    return success and err
end

if not FFlagExpChatWindowSyncUnibar then
    VisibilityStateChanged:connect(function(a1) -- Line: 158; upvalues: default (val)
        default.setVisibleViaChatSelector(a1)
    end)

    ChatSelector.ChatWindowToggled:connect(function(a1) -- Line: 163; upvalues: default (val)
        default.setVisibleViaChatSelector(a1)
    end)
end

if FFlagExpChatWindowSyncUnibar then
    (GameSettings:GetPropertyChangedSignal("ChatVisible")):Connect(function()
        -- Line: 171
        -- upvalues: default (val), GameSettings (val)
        default.setGameSettingsChatVisible(GameSettings.ChatVisible)
    end)

    default.setGameSettingsChatVisible(GameSettings.ChatVisible)
end

local u349 = MappedSignal.new(
    VisibilityStateChanged,
    function() -- Line: 177; upvalues: ChatVisible (ref)
        return ChatVisible
    end,
    function()
        -- Line: 179
        -- upvalues: ChatSelector (val), GuiService (val), GameSettings (val), ChatVisible (ref), u253 (ref), u234 (ref)
        -- upvalues: FFlagExpChatHistoricalMessagesUnibarUnread (val), u252 (ref), GetMessagesStore (val)
        -- upvalues: FFlagExpChatHistoricalUnreadExcludeLocalUser (val), GetFriendsChatIconUnreadStore (val)
        -- upvalues: updateUnreadNotification (val)
        local v1 = ChatSelector.GetVisibility()

        if not GuiService.MenuIsOpen then
            GameSettings.ChatVisible = v1
        end

        ChatVisible = v1
        u253 = true

        if v1 then
            u234 = 0

            if FFlagExpChatHistoricalMessagesUnibarUnread then
                local v2 = GetMessagesStore(false)
                local getHistoricalWindowUnreadCount = if not FFlagExpChatHistoricalUnreadExcludeLocalUser then
                    v2.getHistoricalWindowMessageCount
                else
                    v2.getHistoricalWindowUnreadCount
                u252 = if not getHistoricalWindowUnreadCount then 0 else getHistoricalWindowUnreadCount(false)
            end

            GetFriendsChatIconUnreadStore(false).clearDisplayCount()
        end

        updateUnreadNotification()
    end
)

local function hideAppChat() -- Line: 201; upvalues: InExperienceAppChatModal (val)
    if not InExperienceAppChatModal:getVisible() then
        return
    end

    InExperienceAppChatModal.default:setVisible(false)
end

local function revealChat()
    -- Line: 209
    -- upvalues: InExperienceAppChatModal (val), ChatSelector (val), FFlagEnableConsoleExpControls (val)
    -- upvalues: FocusSelectExpChat (val), u249 (ref)
    if InExperienceAppChatModal:getVisible() then
        InExperienceAppChatModal.default:setVisible(false)
    end

    ChatSelector:SetVisible(true)

    if FFlagEnableConsoleExpControls then
        FocusSelectExpChat(u249.id)
    end
end

local function isChatOpenAvailable() -- Line: 219; upvalues: u249 (ref), Service (val)
    return (u249.availability:get()) ~= Service.AvailabilitySignal.Unavailable
end

local function isSpatialDirectOpen()
    -- Line: 223
    -- upvalues: isInExperienceUIVREnabled (val), isSpatial (val), InExperienceUIVRIXP (val)
    return isInExperienceUIVREnabled and isSpatial() and not InExperienceUIVRIXP:isMovePanelToCenter()
end

local function ensureOpenChat(a1)
    -- Line: 229
    -- upvalues: ChatVisible (ref), InExperienceAppChatModal (val), isInExperienceUIVREnabled (val), isSpatial (val)
    -- upvalues: InExperienceUIVRIXP (val), ChatSelector (val), FFlagEnableConsoleExpControls (val)
    -- upvalues: FocusSelectExpChat (val), u249 (ref), ChromeIntegrationUtils (val), Service (val)
    -- types: a1: function
    if ChatVisible then
        if not InExperienceAppChatModal:getVisible() then
            return
        end

        InExperienceAppChatModal.default:setVisible(false)

        return
    end

    if not isInExperienceUIVREnabled or not isSpatial() or InExperienceUIVRIXP:isMovePanelToCenter() then
        ChromeIntegrationUtils.dismissRobloxMenuAndRun(function()
            -- Line: 235
            -- upvalues: a1 (val), u249 (upval), Service (upval), InExperienceAppChatModal (upval), ChatSelector (upval)
            -- upvalues: FFlagEnableConsoleExpControls (upval), FocusSelectExpChat (upval)
            if a1() and (u249.availability:get()) ~= Service.AvailabilitySignal.Unavailable then
                if InExperienceAppChatModal:getVisible() then
                    InExperienceAppChatModal.default:setVisible(false)
                end

                ChatSelector:SetVisible(true)

                if FFlagEnableConsoleExpControls then
                    FocusSelectExpChat(u249.id)
                end
            end
        end)
        return
    end

    if InExperienceAppChatModal:getVisible() then
        InExperienceAppChatModal.default:setVisible(false)
    end

    ChatSelector:SetVisible(true)

    if not FFlagEnableConsoleExpControls then
        return
    end

    FocusSelectExpChat(u249.id)
end

local v1 = {id = "chat", label = "CoreScripts.TopBar.Chat"}
local None = if FFlagSideSheetHeaderChatIcon then
    SideSheetPlacement.Unibar
else
    if not FFlagRemoveFriendsChatUnibarEntrypoints then
        SideSheetPlacement.None
    else
        if not FFlagExpChatCanShowFriendsTab then
            SideSheetPlacement.None
        else
            SideSheetPlacement.Unibar
v1.sideSheetPlacement = None

function v1.activated(a1)
    -- Line: 257
    -- upvalues: ChatVisible (ref), ChatSelector (val), ExpChatPerfTracker (val), isInExperienceUIVREnabled (val)
    -- upvalues: isSpatial (val), InExperienceUIVRIXP (val), ChromeIntegrationUtils (val)
    -- upvalues: InExperienceAppChatModal (val), FFlagEnableConsoleExpControls (val), FocusSelectExpChat (val)
    -- upvalues: u249 (ref)
    if ChatVisible then
        ChatSelector:SetVisible(false)
        return
    end

    ExpChatPerfTracker.start(
        ExpChatPerfTracker.Events.ChatWindowMountTTI,
        {}
    )

    if isInExperienceUIVREnabled and isSpatial() and not InExperienceUIVRIXP:isMovePanelToCenter() then
        ChatSelector:SetVisible(true)
        return
    end

    ChromeIntegrationUtils.dismissRobloxMenuAndRun(function()
        -- Line: 265
        -- upvalues: InExperienceAppChatModal (upval), ChatSelector (upval), FFlagEnableConsoleExpControls (upval)
        -- upvalues: FocusSelectExpChat (upval), u249 (upval)
        if InExperienceAppChatModal:getVisible() then
            InExperienceAppChatModal.default:setVisible(false)
        end

        ChatSelector:SetVisible(true)

        if FFlagEnableConsoleExpControls then
            FocusSelectExpChat(u249.id)
        end
    end)
end

v1.isActivated = u349
v1.selected = if not FFlagEnableConsoleExpControls then
    nil
else
    function(a1)
        -- Line: 273
        -- upvalues: Service (val), UserInputService (val), GamepadUtils (val), FocusSelectExpChat (val), u249 (ref)
        local u1 = nil
        local u2 = nil
        local u3 = nil
        u1 = ((Service:selectedItem()):connect(function(a1_2)
            -- Line: 278
            -- upvalues: a1 (val), u1 (ref), u2 (ref), u3 (ref)
            assert(a1_2 ~= a1.id, "Expected selectedId to not be self.id on selection")
            u1:disconnect()
            u2:Disconnect()
            u3:Disconnect()
        end))
        u2 = (UserInputService.InputChanged:Connect(function(a1)
            -- Line: 288
            -- upvalues: GamepadUtils (upval), FocusSelectExpChat (upval), u249 (upval)
            if a1.KeyCode == Enum.KeyCode.Thumbstick1
                and (GamepadUtils.mapPositionToDirection(Vector2.new(a1.Position.X, a1.Position.Y)))
                    == Enum.KeyCode.Down then
                FocusSelectExpChat(u249.id)
            end
        end))
        u3 = (UserInputService.InputBegan:Connect(function(a1)
            -- Line: 297
            -- upvalues: FocusSelectExpChat (upval), u249 (upval)
            local KeyCode = a1.KeyCode

            if KeyCode == Enum.KeyCode.DPadDown or KeyCode == Enum.KeyCode.Down then
                FocusSelectExpChat(u249.id)
            end
        end))
    end
v1.components = {
    Icon = function(a1)
        -- Line: 306
        -- upvalues: getExperienceChatVisualConfig (val), CommonIcon (val), u349 (val)
        -- upvalues: FFlagExpChatContinuousListeningChatIconDot (val)
        -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
        -- upvalues: SignalsReact (val), GetDictationStateStore (val), React (val), RedDot (val)
        local v1 = getExperienceChatVisualConfig()
        local v2 = CommonIcon(v1.icon.off, v1.icon.on, u349)

        if not FFlagExpChatContinuousListeningChatIconDot then
            return v2
        end

        local ICON_SIZE = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
            Constants.ICON_SIZE
        else
            UnibarStyle.use().ICON_SIZE

        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.fromOffset(ICON_SIZE, ICON_SIZE)},
            {
                Icon = v2,
                ListeningDot = React.createElement(
                    RedDot,
                    {
                        position = UDim2.new(1, -7, 1, -7),
                        visible = SignalsReact.useSignalState(GetDictationStateStore(false).getIsListening),
                    }
                ),
            }
        )
    end,
}
u249 = Service:register(v1)
u249.chatOpenCapability = {isAvailable = isChatOpenAvailable, ensureOpenChat = ensureOpenChat}

SignalsUtils.createDetachedEffect(function(a1)
    -- Line: 340
    -- upvalues: default (val), u249 (ref), FFlagExpChatWindowSyncUnibar (val), ExpChat (val)
    if not default.getIsChatIconVisible(a1) then
        u249.availability:unavailable()
    else
        u249.availability:available()
    end

    if FFlagExpChatWindowSyncUnibar then
        ExpChat.Events.ChatTopBarButtonActivated((default.getIsChatWindowVisible(a1)))
    end
end)

local setCoreGuiAvailability = ChromeUtils.setCoreGuiAvailability
local Chat_2 = Enum.CoreGuiType.Chat

setCoreGuiAvailability(
    u249,
    Chat_2,
    function(a1) -- Line: 357; upvalues: default (val)
        default.setCoreGuiEnabled(a1)
    end
)

if FFlagEnableConsoleExpControls then
    SignalsUtils.createDetachedEffect(function(a1) -- Line: 362; upvalues: u143 (val), Service (val), Constants (val)
        if u143.getChatInputBarFocused(a1) then
            Service:setShortcutBar(Constants.UNIBAR_SHORTCUTBAR_ID)
            return
        end

        Service:setShortcutBar(nil)
    end)
end

SignalsUtils.createDetachedEffect(function(a1)
    -- Line: 372
    -- upvalues: GetFriendsChatIconUnreadStore (val), updateUnreadNotification (val)
    GetFriendsChatIconUnreadStore(a1).getUnreadCountToDisplay(a1)
    updateUnreadNotification()
end)

if FFlagExpChatHistoricalMessagesUnibarUnread then
    SignalsUtils.createDetachedEffect(function(a1)
        -- Line: 378
        -- upvalues: GetMessagesStore (val), FFlagExpChatHistoricalUnreadExcludeLocalUser (val), u253 (ref)
        -- upvalues: ChatVisible (ref), u252 (ref), updateUnreadNotification (val)
        local v1 = GetMessagesStore(a1)
        local getHistoricalWindowUnreadCount = if not FFlagExpChatHistoricalUnreadExcludeLocalUser then
            v1.getHistoricalWindowMessageCount
        else
            v1.getHistoricalWindowUnreadCount

        if getHistoricalWindowUnreadCount then
            getHistoricalWindowUnreadCount(a1)
        end

        if u253 and ChatVisible then
            local v2 = GetMessagesStore(false)
            local getHistoricalWindowUnreadCount_2 = if not FFlagExpChatHistoricalUnreadExcludeLocalUser then
                v2.getHistoricalWindowMessageCount
            else
                v2.getHistoricalWindowUnreadCount
            u252 = if not getHistoricalWindowUnreadCount_2 then 0 else getHistoricalWindowUnreadCount_2(false)
        end

        updateUnreadNotification()
    end)
end

local function shouldIgnoreUnreadForMessage(a1)
    -- Line: 389
    -- upvalues: FFlagExpChatHistoricalMessagesUnibarUnread (val), isHistoricalMessage (val)
    -- upvalues: shouldSkipHistoricalMessage (val), u213 (val), shouldSuppressUnreadForTabMetadata (val)
    -- types: a1: userdata?
    if FFlagExpChatHistoricalMessagesUnibarUnread and isHistoricalMessage(a1) then
        return true
    end

    return not (a1 == nil) and shouldSkipHistoricalMessage(a1)
        or u213 and shouldSuppressUnreadForTabMetadata(a1 and a1.Metadata)
end

TextChatService.MessageReceived:Connect(function(a1)
    -- Line: 400
    -- upvalues: getTextChannelDisplayMode (val), shouldRenderTextChannelInDefaultWindow (val)
    -- upvalues: FFlagExpChatHistoricalMessagesUnibarUnread (val), isHistoricalMessage (val)
    -- upvalues: shouldSkipHistoricalMessage (val), u213 (val), shouldSuppressUnreadForTabMetadata (val)
    -- upvalues: ChatVisible (ref), u234 (ref), updateUnreadNotification (val)
    -- types: a1: userdata
    if not shouldRenderTextChannelInDefaultWindow(a1.TextChannel, (getTextChannelDisplayMode())) then
        return
    end

    if if not FFlagExpChatHistoricalMessagesUnibarUnread then
        not (a1 == nil) and shouldSkipHistoricalMessage(a1)
            or u213 and shouldSuppressUnreadForTabMetadata(a1 and a1.Metadata)
    else
        if isHistoricalMessage(a1) then
            true
        else
            not (a1 == nil) and shouldSkipHistoricalMessage(a1)
                or u213 and shouldSuppressUnreadForTabMetadata(a1 and a1.Metadata) then
        return
    end

    if not ChatVisible then
        u234 = u234 + 1
        updateUnreadNotification()
    end
end)

if GetFFlagTextChatEnableUniverseChatTabs() then
    TextChatService.UniverseChatMessageReceived:Connect(function(a1)
        -- Line: 416
        -- upvalues: FFlagExpChatHistoricalMessagesUnibarUnread (val), isHistoricalMessage (val)
        -- upvalues: shouldSkipHistoricalMessage (val), u213 (val), shouldSuppressUnreadForTabMetadata (val)
        -- upvalues: ChatVisible (ref), u234 (ref), updateUnreadNotification (val)
        -- types: a1: userdata
        if if not FFlagExpChatHistoricalMessagesUnibarUnread then
            not (a1 == nil) and shouldSkipHistoricalMessage(a1)
                or u213 and shouldSuppressUnreadForTabMetadata(a1 and a1.Metadata)
        else
            if isHistoricalMessage(a1) then
                true
            else
                not (a1 == nil) and shouldSkipHistoricalMessage(a1)
                    or u213 and shouldSuppressUnreadForTabMetadata(a1 and a1.Metadata) then
            return
        end

        if not ChatVisible then
            u234 = u234 + 1
            updateUnreadNotification()
        end
    end)
end

local u788 = 0
ChatSelector.MessagesChanged:connect(function(a1)
    -- Line: 428
    -- upvalues: ChatVisible (ref), u234 (ref), u788 (ref), updateUnreadNotification (val)
    -- types: a1: number
    if not ChatVisible then
        u234 = u234 + (a1 - u788)
        updateUnreadNotification()
    end

    u788 = a1
end)

if not FFlagExpChatWindowSyncUnibar then
    ChatSelector.ChatActiveChanged:connect(function(a1) -- Line: 437; upvalues: default (val); types: a1: boolean
        default.setChatActiveCalledByDeveloper(a1)
    end)
end

local function setChatVisibilityOnLoad()
    -- Line: 442
    -- upvalues: GameSettings (val), ViewportUtil (val), ChatVisible (ref), ChatSelector (val)
    local ChatVisible_2 = GameSettings.ChatVisible

    if ViewportUtil.isSmallTouchScreen() then
        ChatVisible_2 = false
    end

    ChatVisible = ChatVisible_2
    ChatSelector:SetVisible(ChatVisible_2)
end

if FStringOpenChatOnJoinNotificationTypes ~= "" then
    require(CorePackages.Workspace.Packages.NotificationsCommon).DeeplinkTapListeners.connect(ExpChatJoinIntent.handleDeeplinkTap)
end

local function openChatForJoinIntent(a1)
    -- Line: 465
    -- upvalues: ExpChatJoinIntent (val), TextChatService (val), ChatVisible (ref), u249 (ref), Service (val)
    -- upvalues: GameSettings (val), ChatSelector (val), ExpChatShared (val)
    -- types: a1: boolean
    local v1 = ExpChatJoinIntent.read(game.PlaceId)

    if v1.result == "none" then
        return
    end

    local result = v1.result

    if v1.result == "accepted" then
        if not game:IsLoaded() then
            game.Loaded:Wait()
        end

        local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
        result = if not a1 then
            "cannotChat"
        else
            if not ChatVisible then
                if (u249.availability:get()) ~= Service.AvailabilitySignal.Unavailable then
                    if not ChatWindowConfiguration then
                        "opened"
                    else
                        if ChatWindowConfiguration.Enabled then "opened" else "chatWindowDisabled"
                else
                    "chatUnavailable"
            else
                "alreadyOpen"
    end

    if result == "opened" then
        GameSettings.ChatVisible = true
        ChatVisible = true

        ChatSelector:SetVisible(true)
    end

    local intent = v1.intent
    ExpChatShared.Analytics.FireClientAnalyticsWithEventName(
        "joinIntentChatOpen",
        {
            result = result,
            notificationType = if not intent then "" else intent.notificationType,
            notificationId = intent and intent.notificationId or "",
            chatTarget = intent and intent.chatTarget or "",
            source = if not intent then "" else intent.source,
        }
    )
end

coroutine.wrap(function()
    -- Line: 500
    -- upvalues: Players (val), RunService (val), Chat (val), default (val), GameSettings (val), ViewportUtil (val)
    -- upvalues: ChatVisible (ref), ChatSelector (val), FStringOpenChatOnJoinNotificationTypes (val)
    -- upvalues: openChatForJoinIntent (val)
    local v1
    local LocalPlayer = Players.LocalPlayer

    while not LocalPlayer do
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

        LocalPlayer = Players.LocalPlayer
    end

    if RunService:IsStudio() then
        v1 = true
    else
        local success, err = pcall(function() -- Line: 147; upvalues: Chat (upval), Players (upval)
            return Chat:CanUserChatAsync(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
        end)
        v1 = success and err
    end

    default.setLocalUserChat(v1)

    if v1 then
        local ChatVisible_2 = GameSettings.ChatVisible

        if ViewportUtil.isSmallTouchScreen() then
            ChatVisible_2 = false
        end

        ChatVisible = ChatVisible_2
        ChatSelector:SetVisible(ChatVisible_2)
    end

    if FStringOpenChatOnJoinNotificationTypes ~= "" then
        openChatForJoinIntent(v1)
    end
end)()

function _simulateChat() -- Line: 519; upvalues: ChatVisible (ref), u234 (ref), updateUnreadNotification (val)
    while true do
        task.wait(math.random(1, 15))

        if not ChatVisible then
            u234 = u234 + 1
            updateUnreadNotification()
        end
    end
end

return u249