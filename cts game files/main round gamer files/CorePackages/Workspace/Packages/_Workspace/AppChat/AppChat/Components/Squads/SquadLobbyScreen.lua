-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Squads.SquadLobbyScreen
-- Decompile time: 13.06 ms

local AppChat = script:FindFirstAncestor("AppChat")
local EnumScreens = require(AppChat.EnumScreens)
local Parent = AppChat.Parent
local SharedFlags = require(Parent.SharedFlags)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

require(Parent.Squads.ModelTypes)

local SquadLobby = require(Parent.Squads.SquadLobby)
local SquadAddFriendsIconButton = require(script.Parent.SquadAddFriendsIconButton)
local RoactNavigation = require(Parent.RoactNavigation)
local u38 = React.PureComponent:extend("SquadLobbyScreen")
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local withChatPlacementContext = ChatPlacementContext.withChatPlacementContext
local ParentContainerContext = require(AppChat.Contexts.ParentContainer.ParentContainerContext)
local FFlagEnablePartyVoiceChangersInLua = SharedFlags.FFlagEnablePartyVoiceChangersInLua
local FFlagAppChatIxpScreenExposure = require(AppChat.Flags.FFlagAppChatIxpScreenExposure)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local u62 = {
    EnumScreens.SquadLobby,
    EnumScreens.SquadInviteFriends,
    EnumScreens.SquadVoiceReportAbuse,
}

if FFlagEnablePartyVoiceChangersInLua then
    table.insert(u62, EnumScreens.SquadVoiceChangers)
end

local function v1(a1) -- Line: 36; upvalues: React (val), SquadAddFriendsIconButton (val)
    local navigation = a1.navigation
    return {
        renderRight = function() -- Line: 40; upvalues: React (upval), SquadAddFriendsIconButton (upval), navigation (val)
            return React.createElement(
                SquadAddFriendsIconButton,
                {navigation = navigation}
            )
        end,
    }
end

function u38.init(a1)
    -- Line: 48
    -- upvalues: FFlagAppChatIxpScreenExposure (val), IXPNavigationUtils (val), GetTopBarStore (val), EnumScreens (val)
    -- upvalues: RoactNavigation (val), FFlagEnablePartyVoiceChangersInLua (val), u62 (val)
    a1.ixpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, "Party.PartyLobbyPage")
    local navigation = a1.props.navigation

    GetTopBarStore(false).setScreenTopBar(
        EnumScreens.SquadLobby,
        {backButtonEnabled = true}
    )

    a1.state = {isFocused = navigation.isFocused()}
    a1.willFocusSubscription = navigation.addListener(
        RoactNavigation.Events.WillFocus,
        function() -- Line: 59; upvalues: a1 (val)
            a1:setState({isFocused = true})
        end
    )
    a1.didBlurSubscription = navigation.addListener(
        RoactNavigation.Events.DidBlur,
        function() -- Line: 62; upvalues: a1 (val)
            a1:setState({isFocused = false})
        end
    )
    a1.hasNavigatedAwayFromSquad = false

    function a1.navigateToHomePage(a1_2) -- Line: 68; upvalues: a1 (val), EnumScreens (upval)
        local v1 = (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.Home]

        if v1 then
            v1()
        end
    end

    function a1.openViewProfile(a1_2) -- Line: 78; upvalues: a1 (val), EnumScreens (upval); types: a1_2: string
        local v1 = (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.ViewUserProfile]

        if v1 then
            v1(
                a1_2,
                {}
            )
        end
    end

    function a1.openSquadVoiceAbuseReport(a1_2) -- Line: 86; upvalues: a1 (val), EnumScreens (upval)
        a1.props.navigation.navigate(
            EnumScreens.SquadVoiceReportAbuse,
            {reportData = a1_2}
        )
    end

    if FFlagEnablePartyVoiceChangersInLua then
        function a1.openSquadVoiceChangers() -- Line: 91; upvalues: a1 (val), EnumScreens (upval)
            a1.props.navigation.navigate(EnumScreens.SquadVoiceChangers)
        end
    end

    function a1.navigateToSquadInviteFriends(a1_2) -- Line: 96; upvalues: a1 (val), EnumScreens (upval)
        a1.props.navigation.navigate(
            EnumScreens.SquadInviteFriends,
            {conversationId = a1_2}
        )
    end

    function a1.navigateAwayFromSquad() -- Line: 100; upvalues: a1 (val), u62 (upval)
        if a1.hasNavigatedAwayFromSquad then
            return
        end

        local v1 = a1.props.navigation._dangerouslyGetParent()

        if v1 then
            local state = v1.state

            if state then
                local v2
                local key = nil

                for i = state.index, 1, -1 do
                    v2 = state.routes[i]

                    if not table.find(u62, v2.routeName) then
                        if key then
                            a1.hasNavigatedAwayFromSquad = true
                            a1.props.navigation.goBack(key)
                        end

                        return
                    end

                    key = v2.key
                end
            end
        end
    end
end

function u38.willUnmount(a1) -- Line: 128
    if a1.ixpSubscription then
        a1.ixpSubscription.remove()
    end

    if a1.willFocusSubscription then
        a1.willFocusSubscription:remove()
    end

    if a1.didBlurSubscription then
        a1.didBlurSubscription:remove()
    end
end

function u38.render(a1)
    -- Line: 140
    -- upvalues: withChatPlacementContext (val), ChatPlacementContext (val), React (val), SquadLobby (val)
    -- upvalues: FFlagEnablePartyVoiceChangersInLua (val), ParentContainerContext (val)
    return withChatPlacementContext(function(a1_2)
        -- Line: 141
        -- upvalues: a1 (val), ChatPlacementContext (upval), React (upval), SquadLobby (upval)
        -- upvalues: FFlagEnablePartyVoiceChangersInLua (upval), ParentContainerContext (upval)
        local isFocused = a1.state.isFocused
        local u7 = ChatPlacementContext.isPlacementInExperience(a1_2.chatPlacement)

        if not isFocused then
            return nil
        end

        local function u9(a1_2)
            -- Line: 149
            -- upvalues: React (upval), SquadLobby (upval), a1 (upval), FFlagEnablePartyVoiceChangersInLua (upval)
            -- upvalues: u7 (val)
            return React.createElement(
                SquadLobby,
                {
                    navigateToHomePage = a1.navigateToHomePage,
                    openViewProfile = a1.openViewProfile,
                    openSquadVoiceAbuseReport = a1.openSquadVoiceAbuseReport,
                    navigateAwayFromSquad = a1.navigateAwayFromSquad,
                    navigateToChat = a1_2,
                    navigateToSquadInviteFriends = a1.navigateToSquadInviteFriends,
                    openSquadVoiceChangers = if not FFlagEnablePartyVoiceChangersInLua then nil else a1.openSquadVoiceChangers,
                    isInExperience = u7,
                    isWideMode = a1.props.isWideMode,
                }
            )
        end

        if u7 then
            return React.createElement(
                ParentContainerContext.Consumer,
                {
                    render = function(a1_2) -- Line: 167; upvalues: u9 (val), a1 (upval)
                        return u9(function(a1_3) -- Line: 168; upvalues: a1_2 (val), a1 (upval)
                            return (a1_2.openFriendsChatConversation(a1_3)):andThen(function(a1_2)
                                -- Line: 171
                                -- upvalues: a1 (upval)
                                a1.navigateAwayFromSquad()
                                return a1_2
                            end)
                        end)
                    end,
                }
            )
        end

        return u9(nil)
    end)
end

local v2 = React.PureComponent:extend("WideSquadLobbyScreen")
v2.navigationOptions = v1

function v2.init(a1) -- Line: 186
end

function v2.render(a1) -- Line: 188; upvalues: React (val), u38 (val), Cryo (val)
    return React.createElement(
        u38,
        Cryo.Dictionary.union(
            a1.props,
            {isWideMode = true}
        )
    )
end

local v3 = React.PureComponent:extend("CompactSquadLobbyScreen")
v3.navigationOptions = v1

function v3.init(a1) -- Line: 194
end

function v3.render(a1) -- Line: 195; upvalues: React (val), u38 (val), Cryo (val)
    return React.createElement(
        u38,
        Cryo.Dictionary.union(
            a1.props,
            {isWideMode = false}
        )
    )
end

return {WideSquadLobbyScreen = v2, CompactSquadLobbyScreen = v3}