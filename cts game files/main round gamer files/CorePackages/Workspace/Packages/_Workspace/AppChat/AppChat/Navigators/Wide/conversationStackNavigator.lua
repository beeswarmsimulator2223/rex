-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.Wide.conversationStackNavigator
-- Decompile time: 4.33 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local Cryo = require(Parent.Cryo)
local autoFocusNavigation = require(script.Parent.Parent.autoFocusNavigation)
local EnumScreens = require(AppChat.EnumScreens)
local ChatConversationScreen = require(AppChat.Components.ChatConversation.ChatConversationScreen)
local ChatDetailsScreen = require(AppChat.Components.ChatDetails.ChatDetailsScreen)
local SquadInviteFriendsScreen = require(AppChat.Components.Squads.SquadInviteFriendsScreen)
local SquadLobbyScreen = require(AppChat.Components.Squads.SquadLobbyScreen)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagAppChatDisableAbsorbInputSelectable = require(AppChat.Flags.FFlagAppChatDisableAbsorbInputSelectable)

local function instantTransitionConfig() -- Line: 19
    return {transitionSpec = {frequency = 1000000, dampingRatio = 1}}
end

return function(a1, a2)
    -- Line: 28
    -- upvalues: EnumScreens (val), ChatConversationScreen (val), Cryo (val), autoFocusNavigation (val)
    -- upvalues: ChatDetailsScreen (val), GetFFlagIsSquadEnabled (val), SquadLobbyScreen (val)
    -- upvalues: SquadInviteFriendsScreen (val), FFlagAppChatDisableAbsorbInputSelectable (val), RoactNavigation (val)
    -- upvalues: instantTransitionConfig (val)
    -- types: a2: boolean?
    local v1 = {}
    local v2 = {}
    local ChatConversation = EnumScreens.ChatConversation
    local v3 = {
        screen = ChatConversationScreen,
        navigationOptions = Cryo.Dictionary.join(
            {backButtonEnabled = false, isRoot = true, lockIconEnabled = true, tabBarVisible = true},
            a1 or {}
        ),
    }
    v2[ChatConversation] = v3
    local v4 = {}
    local ChatDetails = EnumScreens.ChatDetails
    v4[ChatDetails] = {screen = autoFocusNavigation(ChatDetailsScreen), navigationOptions = a1 or {}}
    v1[1] = v2
    v1[2] = v4

    if GetFFlagIsSquadEnabled() then
        v3 = {}
        local SquadLobby = EnumScreens.SquadLobby
        v3[SquadLobby] = {
            screen = autoFocusNavigation(SquadLobbyScreen.WideSquadLobbyScreen),
            navigationOptions = a1 or {},
        }

        table.insert(v1, v3)

        v3 = {}
        local SquadInviteFriends = EnumScreens.SquadInviteFriends
        v3[SquadInviteFriends] = {screen = autoFocusNavigation(SquadInviteFriendsScreen), navigationOptions = a1 or {}}

        table.insert(v1, v3)
    end

    v2 = {tabBarVisible = true}

    if FFlagAppChatDisableAbsorbInputSelectable then
        v2.absorbInputSelectable = false
    end

    return RoactNavigation.createRobloxStackNavigator(
        v1,
        {
            defaultNavigationOptions = v2,
            transitionConfig = if not a2 then nil else instantTransitionConfig,
        }
    )
end