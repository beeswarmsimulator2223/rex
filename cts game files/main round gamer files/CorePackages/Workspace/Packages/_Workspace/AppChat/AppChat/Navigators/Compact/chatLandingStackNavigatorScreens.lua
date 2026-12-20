-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.Compact.chatLandingStackNavigatorScreens
-- Decompile time: 8.97 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SquadQuickStartExperimentation = require(Parent.SocialExperiments).SquadQuickStartExperimentation
local EnumScreens = require(AppChat.EnumScreens)
local ChatLandingScreen = require(AppChat.Components.ChatLanding.ChatLandingScreen)
local ChatConversationScreen = require(AppChat.Components.ChatConversation.ChatConversationScreen)
local ChatDetailsScreen = require(AppChat.Components.ChatDetails.ChatDetailsScreen)
local ChatDetailsNavigationOptions = require(AppChat.Components.ChatDetails.ChatDetailsNavigationOptions)
local CreateNewChatScreen = require(AppChat.Components.CreateNewChat.CreateNewChatScreen)
local EditChatMembersScreen = require(AppChat.Components.EditChatMembers.EditChatMembersScreen)
local SquadInviteFriendsScreen = require(AppChat.Components.Squads.SquadInviteFriendsScreen)
local SquadLobbyScreen = require(AppChat.Components.Squads.SquadLobbyScreen)
local QuickStartSquadInviteFriendsScreen = require(AppChat.Components.Squads.QuickStartSquadInviteFriendsScreen)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local getFFlagAppChatRemoveDynamicRequires = require(AppChat.Flags.getFFlagAppChatRemoveDynamicRequires)
local FFlagEnablePartyQuickStartButton = require(Parent.SharedFlags).FFlagEnablePartyQuickStartButton
local v1 = {}
local v2 = {}
local ChatLanding = EnumScreens.ChatLanding
v2[ChatLanding] = {
    screen = ChatLandingScreen,
    navigationOptions = if not getFFlagAppChatRemoveDynamicRequires() then
        {isRoot = true, backButtonEnabled = false, tabBarVisible = true}
    else
        function() -- Line: 33
            return {isRoot = true, backButtonEnabled = false, tabBarVisible = true}
        end,
}
local v3 = {
    [EnumScreens.ChatConversation] = {
        screen = ChatConversationScreen,
        navigationOptions = {backButtonEnabled = true, tabBarVisible = false, lockIconEnabled = true, absorbInput = false},
    },
}
local v4 = {}
v4[EnumScreens.ChatDetails] = {
    screen = ChatDetailsScreen,
    navigationOptions = function(a1) -- Line: 22; upvalues: ChatDetailsNavigationOptions (val)
        return ChatDetailsNavigationOptions.getNavigationOptions(
            a1,
            {tabBarVisible = false}
        )
    end,
}
local v5 = {
    [EnumScreens.CreateNewChat] = {
        screen = CreateNewChatScreen,
        navigationOptions = {backButtonEnabled = true, tabBarVisible = false},
    },
}
local v6 = {
    [EnumScreens.EditChatMembers] = {
        screen = EditChatMembersScreen,
        navigationOptions = {backButtonEnabled = true, tabBarVisible = false},
    },
}
v1[1] = v2
v1[2] = v3
v1[3] = v4
v1[4] = v5
v1[5] = v6

if GetFFlagIsSquadEnabled() then
    v4 = {}
    v4[EnumScreens.SquadLobby] = {
        screen = SquadLobbyScreen.CompactSquadLobbyScreen,
        navigationOptions = {backButtonEnabled = true, tabBarVisible = false},
    }

    table.insert(v1, v4)

    if SquadQuickStartExperimentation.getPartyQuickStartChangesEnabled() and FFlagEnablePartyQuickStartButton then
        table.insert(
            v1,
            {
                [EnumScreens.QuickStartSquadInviteFriends] = {
                    screen = QuickStartSquadInviteFriendsScreen,
                    navigationOptions = {backButtonEnabled = true, tabBarVisible = false},
                },
            }
        )
    end

    v4 = {}
    local SquadInviteFriends = EnumScreens.SquadInviteFriends
    v4[SquadInviteFriends] = {
        screen = SquadInviteFriendsScreen,
        navigationOptions = {
            backButtonEnabled = true,
            tabBarVisible = false,
            headerText = if not FFlagEnablePartyQuickStartButton then
                nil
            else
                {raw = "Feature.Squads.Action.Add", shouldLocalize = true},
        },
    }

    table.insert(v1, v4)
end

return v1