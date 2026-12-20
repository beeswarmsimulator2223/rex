-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChannelBar.ChannelBarApp
-- Decompile time: 11.23 ms

local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local Analytics = require(Parent.ExpChatShared).Analytics
local Config = require(ExpChat.Config)
local SharedFlags = require(Parent.SharedFlags)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatUseChatConfigStore = SharedFlags.FFlagExpChatUseChatConfigStore
local FFlagExpChatLogGlobalChatTabClicked = require(ExpChat.Flags.FFlagExpChatLogGlobalChatTabClicked)
local FFlagGlobalTextChatAddPlaySessionField = require(ExpChat.Flags.FFlagGlobalTextChatAddPlaySessionField)
local GetChatConfigurationStore = require(ExpChat.Stores.GetChatConfigurationStore)
local FFlagExpChatMemoizeChannelBar = require(ExpChat.Flags.FFlagExpChatMemoizeChannelBar)
local selectTabByType = require(ExpChat.TabNavigation.selectTabByType)
local FFlagDebugFriendsChat = require(Parent.FriendsChat.FFlagDebugFriendsChat)
local LocalTextChannelParticipantAdded = require(ExpChat.Actions.LocalTextChannelParticipantAdded)
local ChannelTabsConfigurationEnabled = require(ExpChat.Actions.ChannelTabsConfigurationEnabled)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local Signals = require(Parent.Signals)
local createEffect = Signals.createEffect
local ChannelBar = require(script.Parent.UI.ChannelBar)
local v1 = Roact.Component:extend("ChannelBarApp")

if FFlagExpChatUseChatConfigStore or FFlagExpChatMemoizeChannelBar then
    function v1.init(a1)
        -- Line: 39
        -- upvalues: FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val)
        -- upvalues: FFlagExpChatMemoizeChannelBar (val)
        if FFlagExpChatUseChatConfigStore then
            a1.chatConfigStore = GetChatConfigurationStore(false)
            a1.state = {channelTabsSettings = a1.chatConfigStore.getChannelTabsSettings(false)}
        end

        if FFlagExpChatMemoizeChannelBar then
            function a1.onTabSelected(a1_2, a2, a3, a4) -- Line: 47; upvalues: a1 (val)
                a1:handleTabSelected(a1_2, a2, a3, a4)
            end
        end
    end
end

function v1:handleTabSelected(a2, a3, a4, a5)
    -- Line: 54
    -- upvalues: FFlagExpChatLogGlobalChatTabClicked (val), Analytics (val)
    -- upvalues: FFlagGlobalTextChatAddPlaySessionField (val)
    if a5 == "UniverseChat"
        and FFlagExpChatLogGlobalChatTabClicked
        and a4 ~= self.props.selectedTabName then
        local v1 = table.clone(Analytics.DefaultStandardizedFields)
        table.insert(v1, Enum.TelemetryStandardizedField.AddPlaceInstanceId)

        if FFlagGlobalTextChatAddPlaySessionField then
            table.insert(v1, Enum.TelemetryStandardizedField.AddPlaySessionId)
        end

        Analytics:TelemetryLogEvent(
            Analytics.ExpChatGlobalChatTabClickedConfig,
            {channelName = a4},
            v1
        )
    end

    self.props.onTabSelected(a2, a3, a4, a5)
end

function v1.didMount(a1)
    -- Line: 71
    -- upvalues: FFlagExpChatUseChatConfigStore (val), createEffect (val), FFlagDebugFriendsChat (val)
    -- upvalues: UserInputService (val)
    if FFlagExpChatUseChatConfigStore then
        a1.updateChannelTabsSettingsEffect = createEffect(function(a1_2) -- Line: 74; upvalues: a1 (val)
            a1:setState({channelTabsSettings = a1.chatConfigStore.getChannelTabsSettings(a1_2)})
        end)
    end

    if FFlagDebugFriendsChat then
        a1.debugAddTabsConnection = UserInputService.InputBegan:Connect(function(a1_2, a2)
            -- Line: 83
            -- upvalues: a1 (val)
            if a2 then
                return
            end

            if a1_2.KeyCode == Enum.KeyCode.J
                and a1_2:IsModifierKeyDown(Enum.ModifierKey.Ctrl)
                and a1.props.debugAddFakeTabs then
                a1.props.debugAddFakeTabs(3)
            end
        end)
    end
end

function v1.willUnmount(a1) -- Line: 98
    if a1.updateChannelTabsSettingsEffect then
        a1.updateChannelTabsSettingsEffect()

        a1.updateChannelTabsSettingsEffect = nil
    end

    if a1.debugAddTabsConnection then
        a1.debugAddTabsConnection:Disconnect()

        a1.debugAddTabsConnection = nil
    end
end

function v1.render(a1)
    -- Line: 109
    -- upvalues: FFlagExpChatUseChatConfigStore (val), React (val), ChannelBar (val)
    -- upvalues: FFlagExpChatMemoizeChannelBar (val)
    return React.createElement(
        ChannelBar,
        {
            channelTabsSettings = if not FFlagExpChatUseChatConfigStore then
                a1.props.channelTabsSettings
            else
                a1.state.channelTabsSettings,
            chatWindowSettings = a1.props.chatWindowSettings,
            allChannelTabs = a1.props.allChannelTabs,
            allTextChannels = a1.props.allTextChannels,
            selectedTabName = a1.props.selectedTabName,
            onTabSelected = if not FFlagExpChatMemoizeChannelBar then
                function(a1_2, a2, a3, a4) -- Line: 126; upvalues: a1 (val)
                    a1:handleTabSelected(a1_2, a2, a3, a4)
                end
            else
                a1.onTabSelected,
            onHovered = a1.props.onHovered,
            onUnhovered = a1.props.onUnhovered,
            visible = a1.props.visible,
            transparencyValue = a1.props.transparencyValue,
            topBorderRef = a1.props.topBorderRef,
        }
    )
end

local u144 = RoactRodux.connect(
    function(a1)
        -- Line: 137
        -- upvalues: FFlagExpChatUseChatConfigStore (val), Config (val), FFlagExpChatUseChannelTabsStore (val)
        return {
            channelTabsSettings = if not FFlagExpChatUseChatConfigStore then
                a1.ChatLayout.ChannelTabsSettings
                    or {
                        BackgroundTransparency = Config.ChannelTabsSettings.BackgroundTransparency,
                        BackgroundColor3 = Config.ChannelTabsSettings.BackgroundColor3,
                        HoverBackgroundColor3 = Config.ChannelTabsSettings.HoverBackgroundColor3,
                        FontFace = Config.ChannelTabsSettings.FontFace,
                        TextSize = Config.ChannelTabsSettings.TextSize,
                        TextColor3 = Config.ChannelTabsSettings.TextColor3,
                        SelectedTabTextColor3 = Config.ChannelTabsSettings.SelectedTabTextColor3,
                        TextStrokeColor3 = Config.ChannelTabsSettings.TextStrokeColor3,
                        TextStrokeTransparency = Config.ChannelTabsSettings.TextStrokeTransparency,
                    }
            else
                nil,
            allChannelTabs = if not FFlagExpChatUseChannelTabsStore then a1.ChannelTabs.allChannelTabs or {} else nil,
            selectedTabName = if not FFlagExpChatUseChannelTabsStore then a1.ChannelTabs.selectedTabName or "" else nil,
            allTextChannels = a1.TextChannels.allTextChannels,
        }
    end,
    function(a1)
        -- Line: 156
        -- upvalues: selectTabByType (val), FFlagDebugFriendsChat (val), ChannelTabsConfigurationEnabled (val)
        -- upvalues: GetChannelTabsStore (val), TextChatService (val), LocalTextChannelParticipantAdded (val)
        return {
            onTabSelected = function(a1_2, a2, a3, a4) -- Line: 158; upvalues: selectTabByType (upval), a1 (val)
                selectTabByType(
                    a1,
                    {channelName = a3, tabType = a4, shouldReorderTabs = a2, textChannel = a1_2}
                )
            end,
            debugAddFakeTabs = if not FFlagDebugFriendsChat then
                nil
            else
                function(a1_2)
                    -- Line: 170
                    -- upvalues: a1 (val), ChannelTabsConfigurationEnabled (upval), GetChannelTabsStore (upval)
                    -- upvalues: TextChatService (upval), LocalTextChannelParticipantAdded (upval)
                    -- types: a1_2: number
                    local TextChannel, TextChannels, v1
                    a1(ChannelTabsConfigurationEnabled(true))

                    local v2 = GetChannelTabsStore(false)
                    v2.setChannelTabsConfigurationEnabled(true)

                    for i = 1, a1_2 do
                        v1 = "D" .. tostring(i)
                        TextChannel = Instance.new("TextChannel")
                        TextChannel.Name = v1
                        TextChannels = TextChatService:FindFirstChild("TextChannels") or TextChatService
                        TextChannel.Parent = TextChannels

                        a1(LocalTextChannelParticipantAdded(TextChannel))

                        v2.addChannelTab(
                            {type = "TextChat", name = v1},
                            nil
                        )
                    end
                end,
        }
    end
)(v1)

local function areChannelTabsEqual(a1, a2) -- Line: 195
    local v1

    if a1 == a2 then
        return true
    end

    for i, j in a1 do
        v1 = a2[i]

        if v1 ~= nil
            and v1.tabIndex == j.tabIndex
            and v1.type == j.type
            and v1.HasUnreadMessages == j.HasUnreadMessages then
            continue
        end

        return false
    end

    for k in a2 do
        if a1[k] == nil then
            return false
        end
    end

    return true
end

if FFlagExpChatUseChannelTabsStore then
    return (React.memo(function(a1)
        -- Line: 218
        -- upvalues: React (val), Signals (val), GetChannelTabsStore (val), areChannelTabsEqual (val)
        -- upvalues: SignalsReact (val), u144 (ref), Cryo (val)
        return React.createElement(
            u144,
            Cryo.Dictionary.union(
                a1,
                (SignalsReact.useSignalState(
                    (React.useMemo(
                        function()
                            -- Line: 219
                            -- upvalues: Signals (upval), GetChannelTabsStore (upval), areChannelTabsEqual (upval)
                            return Signals.createComputed(
                                function(a1) -- Line: 220; upvalues: GetChannelTabsStore (upval)
                                    local v1 = GetChannelTabsStore(false).getChannelTabsState(a1)
                                    return {
                                        allChannelTabs = v1.allChannelTabs,
                                        selectedTabName = v1.selectedTabName or "",
                                    }
                                end,
                                function(a1, a2) -- Line: 227; upvalues: areChannelTabsEqual (upval)
                                    local v1 = false

                                    if a1.selectedTabName == a2.selectedTabName then
                                        v1 = areChannelTabsEqual(a1.allChannelTabs, a2.allChannelTabs)
                                    end

                                    return v1
                                end
                            )
                        end,
                        {}
                    ))
                ))
            )
        )
    end))
end

return u144