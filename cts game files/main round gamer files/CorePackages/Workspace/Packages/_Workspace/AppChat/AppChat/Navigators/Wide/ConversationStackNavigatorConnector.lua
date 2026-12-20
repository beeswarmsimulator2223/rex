-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.Wide.ConversationStackNavigatorConnector
-- Decompile time: 10.58 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local EnumScreens = require(AppChat.EnumScreens)
local configureTopBarWithNavigationOptions = require(AppChat.configureTopBarWithNavigationOptions)
local conversationStackNavigator = require(script.Parent.conversationStackNavigator)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local ChatConversationTopBar = require(AppChat.Components.TopBar.ChatConversationTopBar)
local ChatTopBarBase = require(AppChat.Components.TopBar.ChatTopBarBase)
local SystemMenuTopBar = require(AppChat.Components.TopBar.SystemMenuTopBar)
local SquadAddFriendsIconButton = require(AppChat.Components.Squads.SquadAddFriendsIconButton)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local useChatWideModeFocus = require(AppChat.Contexts.ChatWideModeFocus.useChatWideModeFocus)
local u75 = {
    configureTopBar = configureTopBarWithNavigationOptions,
    createNewNavigator = conversationStackNavigator,
}

function ConversationStackNavigatorConnector(a1)
    -- Line: 41
    -- upvalues: Cryo (val), u75 (val), useStyle (val), useChatWideModeFocus (val), React (val), UserGameSettings (val)
    -- upvalues: FFlagAppChatPerfTracking (val), AppChatPerfTracker (val), EnumScreens (val)
    -- upvalues: ChatConversationTopBar (val), ChatTopBarBase (val), SquadAddFriendsIconButton (val)
    -- upvalues: SystemMenuTopBar (val), FFlagAppChatConsoleFocusFixes (val)
    local u6 = Cryo.Dictionary.union(u75, a1)
    local u8 = useStyle()
    local v1 = useChatWideModeFocus()
    local u16, u17 = React.useState(UserGameSettings.ReducedMotion)

    React.useEffect(
        function() -- Line: 49; upvalues: UserGameSettings (upval), u17 (val)
            local u8 = (UserGameSettings:GetPropertyChangedSignal("ReducedMotion")):Connect(function()
                -- Line: 50
                -- upvalues: u17 (upval), UserGameSettings (upval)
                u17(UserGameSettings.ReducedMotion)
            end)
            return function() -- Line: 53; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local useMemo = React.useMemo
    local v2 = {
        u8.Theme.BackgroundDefault.Color,
        u16,
        u6.createNewNavigator,
        u6.setRouter,
    }
    local v3 = useMemo(
        function() -- Line: 58; upvalues: u6 (val), u8 (val), u16 (val)
            local v1 = u6.createNewNavigator(
                {transparent = true, cardColor3 = u8.Theme.BackgroundDefault.Color},
                u16
            )
            u6.setRouter(v1.router)

            return v1
        end,
        v2
    )
    local v4 = nil

    if FFlagAppChatPerfTracking then
        AppChatPerfTracker.start(AppChatPerfTracker.Events.TopBarRenderInterval)
    end

    local navigation = u6.navigation and u6.navigation.state
    local routeName = navigation
        and navigation.routes
            and navigation.index
                and navigation.routes[navigation.index]
                    and navigation.routes[navigation.index].routeName
        or nil

    if routeName == EnumScreens.ChatConversation then
        v4 = React.createElement(
            ChatConversationTopBar,
            {screenName = EnumScreens.ChatConversation, navigation = u6.navigation}
        )
    elseif routeName == EnumScreens.ChatDetails then
        v4 = React.createElement(
            ChatTopBarBase,
            {screenName = EnumScreens.ChatDetails, navigation = u6.navigation}
        )
    elseif routeName == EnumScreens.SquadLobby then
        v4 = React.createElement(
            ChatTopBarBase,
            {
                screenName = EnumScreens.SquadLobby,
                navigation = u6.navigation,
                renderRight = function() -- Line: 93; upvalues: React (upval), SquadAddFriendsIconButton (upval), u6 (val)
                    return React.createElement(
                        SquadAddFriendsIconButton,
                        {navigation = u6.navigation}
                    )
                end,
            }
        )
    elseif routeName == EnumScreens.SquadInviteFriends then
        v4 = React.createElement(
            SystemMenuTopBar,
            {screenName = EnumScreens.SquadInviteFriends, navigation = u6.navigation}
        )
    end

    if not v4 then
        v4 = u6.configureTopBar(u6.navigation)
    end

    local v5 = u6.navigation.getScreenProps("topBarHeight", 0)
    local createElement_5 = React.createElement
    local Fragment = React.Fragment
    local v6 = {
        layout = React.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        ),
    }
    v6.topBar = if not FFlagAppChatConsoleFocusFixes then
        v4
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = -1,
                Size = UDim2.new(1, 0, 0, v5),
                ref = v1 and v1.conversationTopBarRef,
            },
            {Content = v4}
        )
    local createElement_8 = React.createElement
    local v7 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, -v5)}
    v7.ref = if not FFlagAppChatConsoleFocusFixes then
        nil
    else
        if not v1 then nil else v1.conversationPanelRef
    v6.navigatorFrame = createElement_8(
        "Frame",
        v7,
        {navigator = React.createElement(v3, u6)}
    )

    return createElement_5(Fragment, nil, v6)
end

local u81 = React.PureComponent:extend("ConversationStackNavigatorConnectorWrapper")
u81.router = conversationStackNavigator().router

function u81.init(a1) -- Line: 142; upvalues: u81 (val)
    function a1.setRouter(a1) -- Line: 143; upvalues: u81 (upval)
        u81.router = a1
    end
end

function u81.render(a1) -- Line: 148; upvalues: React (val), Cryo (val)
    return React.createElement(
        ConversationStackNavigatorConnector,
        Cryo.Dictionary.join(
            a1.props,
            {setRouter = a1.setRouter}
        )
    )
end

return u81