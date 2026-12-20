-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppContainer.AppContainer
-- Decompile time: 22.36 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local tutils = require(Parent.tutils)
local SharedFlags = require(Parent.SharedFlags)
local ExpChatShared = require(Parent.ExpChatShared)
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local ClientSettings = require(ExpChat.ClientSettings)
local mapStateToProps = require(script.Parent.mapStateToProps)
local mapDispatchToProps = require(script.Parent.mapDispatchToProps)
local BubbleChat = require(script.Parent.Parent.BubbleChat)
local AppLayout = require(script.Parent.Parent.AppLayout)
local isChatRegionLocked = require(ExpChat.isChatRegionLocked)
local TextChatService = game:GetService("TextChatService")
local getFFlagChatTranslationShowFTUX = require(ExpChat.Flags.getFFlagChatTranslationShowFTUX)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatNewInputBar = require(ExpChat.Flags.FFlagExpChatNewInputBar)
local getFFlagExpChatAlwaysRunTCS = SharedFlags.getFFlagExpChatAlwaysRunTCS
local FFlagChatTranslationReadsUserGameSettings = SharedFlags.FFlagChatTranslationReadsUserGameSettings
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local GameSettings = if not FFlagChatTranslationReadsUserGameSettings then
    TextChatService
else
    UserSettings().GameSettings
local GetChannelTabsStore = if not FFlagExpChatUseChannelTabsStore then
    nil
else
    require(ExpChat.Stores.GetChannelTabsStore)

function getChatWindowEnabled() -- Line: 38; upvalues: TextChatService (val)
    local success, err = pcall(function() -- Line: 39; upvalues: TextChatService (upval)
        local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

        if ChatWindowConfiguration ~= nil then
            return ChatWindowConfiguration.Enabled
        end

        return false
    end)
    return success and err
end

function getChatTranslationEnabled() -- Line: 51; upvalues: GameSettings (val)
    local success, err = pcall(function() -- Line: 52; upvalues: GameSettings (upval)
        return GameSettings.ChatTranslationEnabled
    end)
    return success and err
end

function getChatTranslationToggleEnabled() -- Line: 59; upvalues: GameSettings (val)
    local success, err = pcall(function() -- Line: 60; upvalues: GameSettings (upval)
        return GameSettings.ChatTranslationToggleEnabled
    end)
    return success and err
end

function shouldShowChatTranslationFTUX() -- Line: 67; upvalues: GameSettings (val)
    if not game:GetEngineFeature("TextChatServiceSettingsSaved") then
        return true
    end

    local success, err = pcall(function() -- Line: 69; upvalues: GameSettings (upval)
        return GameSettings.ChatTranslationFTUXShown
    end)

    return not (success and err)
end

local u103 = shouldShowChatTranslationFTUX()
local ChatTranslationFTUX = require(script.Parent.Parent.ChatTranslationFTUX)
local v1 = Roact.PureComponent:extend("AppContainer")
v1.defaultProps = {
    isChatInputBarVisible = true,
    isChatWindowVisible = true,
    isChannelBarVisible = false,
    textChatService = TextChatService,
    chat = game:GetService("Chat"),
}
local u123 = nil

function v1.init(a1) -- Line: 99
    a1:setState({showTranslationButton = false, isTextChatServiceEnabled = false})
end

function v1.willUnmount(a1) -- Line: 106; upvalues: u123 (ref)
    u123:Disconnect()
end

function v1.didMount(a1) -- Line: 110; upvalues: GameSettings (val), u123 (ref), getFFlagExpChatAlwaysRunTCS (val)
    a1.migrationConnection = (a1.props.chat:GetPropertyChangedSignal("IsAutoMigrated")):Connect(function()
        -- Line: 111
        -- upvalues: a1 (val)
        if a1.props.chat.IsAutoMigrated then
            a1:setState({isTextChatServiceEnabled = true})
        end
    end)

    if not u123 then
        u123 = GameSettings.Changed:Connect(function(a1_2) -- Line: 119; upvalues: GameSettings (upval), a1 (val)
            if a1_2 == "ChatTranslationEnabled" then
                local success, err = pcall(function() -- Line: 121; upvalues: GameSettings (upval)
                    return GameSettings.ChatTranslationEnabled
                end)

                if not success then
                    return
                end

                a1.props.onToggleTranslation(err)

                local v1 = {}
                local v2 = getChatTranslationEnabled() and getChatTranslationToggleEnabled()
                v1.showTranslationButton = v2

                a1:setState(v1)

                return
            end

            if a1_2 == "ChatTranslationToggleEnabled" then
                local success_2 = pcall(function() -- Line: 133; upvalues: GameSettings (upval)
                    return GameSettings.ChatTranslationToggleEnabled
                end)
                local success_3, err_3 = pcall(function() -- Line: 137; upvalues: GameSettings (upval)
                    return GameSettings.ChatTranslationEnabled
                end)

                if success_2 then
                    if success_3 then
                        a1.props.onToggleTranslation(err_3)
                    end

                    local v3 = {}
                    local v4 = getChatTranslationEnabled() and getChatTranslationToggleEnabled()
                    v3.showTranslationButton = v4

                    a1:setState(v3)
                end
            end
        end)
    end

    local v1 = {}
    local v2 = getChatTranslationEnabled() and getChatTranslationToggleEnabled()
    v1.showTranslationButton = v2
    v2 = true

    if a1.props.textChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
        v2 = getFFlagExpChatAlwaysRunTCS()
    end

    v1.isTextChatServiceEnabled = v2
    a1:setState(v1)
end

function v1.render(a1)
    -- Line: 165
    -- upvalues: Roact (val), BubbleChat (val), ClientSettings (val), AppLayout (val), isChatRegionLocked (val)
    -- upvalues: FFlagExpChatPresetChatEnabled (val), FFlagExpChatNewInputBar (val)
    -- upvalues: getFFlagChatTranslationShowFTUX (val), u103 (val), ChatTranslationFTUX (val)
    local isTextChatServiceEnabled = a1.state.isTextChatServiceEnabled
    local v1 = Roact.createElement(
        BubbleChat,
        {
            getIconVoiceIndicator = a1.props.getIconVoiceIndicator,
            onClickedVoiceIndicator = a1.props.onClickedVoiceIndicator,
            onClickedCameraIndicator = a1.props.onClickedCameraIndicator,
            selfViewListenerChanged = a1.props.selfViewListenerChanged,
            getPermissions = a1.props.getPermissions,
            displayCameraDeniedToast = a1.props.displayCameraDeniedToast,
            isCamEnabledForUserAndPlace = a1.props.isCamEnabledForUserAndPlace,
            isCameraOnlyUser = a1.props.isCameraOnlyUser,
            isTextChatServiceOn = isTextChatServiceEnabled,
            isVoiceServiceInitialized = a1.props.isVoiceServiceInitialized,
        }
    )

    if not isTextChatServiceEnabled then
        return Roact.createElement(
            ClientSettings.Provider,
            {value = a1.props.clientSettings},
            {bubbleChat = v1}
        )
    end

    local createElement_2 = Roact.createElement
    local Provider = ClientSettings.Provider
    local v2 = {value = a1.props.clientSettings}
    local v3 = {}
    local createFragment = Roact.createFragment
    local v4 = {}
    local createElement_3 = Roact.createElement
    local v5 = {
        isChatInputBarVisible = not isChatRegionLocked() and a1.props.isChatInputBarVisible,
        isChatWindowVisible = a1.props.isChatWindowVisible,
        isChannelBarVisible = a1.props.isChannelBarVisible,
        chatTopBarVisibility = a1.props.chatTopBarVisibility,
        mutedUserIds = a1.props.mutedUserIds,
        onSendChat = a1.props.onSendChat,
        onSendGlobalChat = a1.props.onSendGlobalChat,
        timer = a1.props.timer,
        textTimer = a1.props.textTimer,
        activateWhisperMode = a1.props.activateWhisperMode,
        resetTargetChannel = a1.props.resetTargetChannel,
        isTextBoxFocused = a1.props.isTextBoxFocused,
        onHovered = a1.props.onHovered,
        onUnhovered = a1.props.onUnhovered,
        chatLayoutAlignment = a1.props.chatLayoutAlignment,
        chatWindowSettings = a1.props.chatWindowSettings,
        clientSettings = a1.props.clientSettings,
        selectedTabType = a1.props.selectedTabType,
        renderingFriends = a1.props.renderingFriends,
        isExperienceChatRendered = a1.props.isExperienceChatRendered,
        showTranslationButton = a1.state.showTranslationButton,
        isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
    }
    v5.targetTextChannel = if FFlagExpChatPresetChatEnabled then
        a1.props.targetTextChannel
    else
        if not FFlagExpChatNewInputBar then nil else a1.props.targetTextChannel
    v4.appLayout = createElement_3(AppLayout, v5)
    v4.bubbleChat = v1
    v4.ChatTranslationFTUX = if not getFFlagChatTranslationShowFTUX()
        or not u103 or not getChatTranslationEnabled() or not getChatWindowEnabled() then
        nil
    else
        Roact.createElement(
            ChatTranslationFTUX,
            {}
        )
    v3.app = createFragment(v4)

    return createElement_2(Provider, v2, v3)
end

local u156 = RoactRodux.connect(mapStateToProps, mapDispatchToProps)(v1)

if FFlagExpChatUseChannelTabsStore then
    return function(a1)
        -- Line: 236
        -- upvalues: React (val), Signals (val), GetChannelTabsStore (val), FriendsChatTabName (val), tutils (val)
        -- upvalues: SignalsReact (val), u156 (ref), Cryo (val)
        return React.createElement(
            u156,
            Cryo.Dictionary.union(
                a1,
                (SignalsReact.useSignalState(
                    (React.useMemo(
                        function()
                            -- Line: 237
                            -- upvalues: Signals (upval), GetChannelTabsStore (upval), FriendsChatTabName (upval)
                            -- upvalues: tutils (upval)
                            return Signals.createComputed(
                                function(a1)
                                    -- Line: 238
                                    -- upvalues: GetChannelTabsStore (upval), FriendsChatTabName (upval)
                                    local v1 = GetChannelTabsStore(false).getChannelTabsState(a1)
                                    local v2 = if not v1.selectedTabName then
                                        nil
                                    else
                                        v1.allChannelTabs[v1.selectedTabName]
                                    local v3 = {isGlobalTabSelected = v1.selectedTabName == "RBXGlobal"}
                                    v3.selectedTabType = v2 and v2.type or nil
                                    v3.hasGlobalChannelTab = v1.allChannelTabs.RBXGlobal ~= nil
                                    v3.hasFriendsChannelTab = v1.allChannelTabs[FriendsChatTabName] ~= nil

                                    return v3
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
end

return u156