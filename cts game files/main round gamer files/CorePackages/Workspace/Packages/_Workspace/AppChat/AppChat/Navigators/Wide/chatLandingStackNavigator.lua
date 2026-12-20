-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.Wide.chatLandingStackNavigator
-- Decompile time: 3.00 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local SquadQuickStartExperimentation = require(Parent.SocialExperiments).SquadQuickStartExperimentation
local EnumScreens = require(AppChat.EnumScreens)
local ChatLandingScreenWithSwitchNavigator = require(AppChat.Components.ChatLanding.ChatLandingScreenWithSwitchNavigator)
local CreateNewChatScreen = require(AppChat.Components.CreateNewChat.CreateNewChatScreen)
local EditChatMembersScreen = require(AppChat.Components.EditChatMembers.EditChatMembersScreen)
local QuickStartSquadInviteFriendsScreen = require(AppChat.Components.Squads.QuickStartSquadInviteFriendsScreen)
local createOverlayTopBarStackNavigatorWithFocus = require(AppChat.Navigators.createOverlayTopBarStackNavigatorWithFocus)
local getFFlagAppChatRemoveDynamicRequires = require(AppChat.Flags.getFFlagAppChatRemoveDynamicRequires)
local FFlagEnablePartyQuickStartButton = require(Parent.SharedFlags).FFlagEnablePartyQuickStartButton
local FFlagAppChatDisableAbsorbInputSelectable = require(AppChat.Flags.FFlagAppChatDisableAbsorbInputSelectable)

local function wrapScreenInOverlayNavigator(a1, a2)
    -- Line: 23
    -- upvalues: createOverlayTopBarStackNavigatorWithFocus (val)
    return createOverlayTopBarStackNavigatorWithFocus({{[a1] = a2}})
end

local v1 = {
    backButtonEnabled = true,
    tabBarVisible = true,
    overlayEnabled = true,
    overlayTransparency = 0.5,
    absorbInput = true,
}
local v2 = {}
local v3 = {}
local ChatLanding = EnumScreens.ChatLanding
v3[ChatLanding] = {
    screen = ChatLandingScreenWithSwitchNavigator,
    navigationOptions = if not getFFlagAppChatRemoveDynamicRequires() then
        {backButtonEnabled = false, tabBarVisible = true}
    else
        function() -- Line: 45
            return {backButtonEnabled = false, tabBarVisible = true}
        end,
}
local v4 = {
    CreateNewChatScreenWrapper = {
        screen = createOverlayTopBarStackNavigatorWithFocus({{[EnumScreens.CreateNewChat] = CreateNewChatScreen}}),
        navigationOptions = v1,
    },
}
local v5 = {
    EditChatMembersScreenWrapper = {
        screen = createOverlayTopBarStackNavigatorWithFocus({{[EnumScreens.EditChatMembers] = EditChatMembersScreen}}),
        navigationOptions = v1,
    },
}
v2[1] = v3
v2[2] = v4
v2[3] = v5

if SquadQuickStartExperimentation.getPartyQuickStartChangesEnabled() and FFlagEnablePartyQuickStartButton then
    table.insert(
        v2,
        {
            CreatePartyQuickStartWrapper = {
                screen = createOverlayTopBarStackNavigatorWithFocus({
                    {
                        [EnumScreens.QuickStartSquadInviteFriends] = QuickStartSquadInviteFriendsScreen,
                    },
                }),
                navigationOptions = v1,
            },
        }
    )
end

return RoactNavigation.createRobloxStackNavigator(
    v2,
    {
        defaultNavigationOptions = if not FFlagAppChatDisableAbsorbInputSelectable then nil else {absorbInputSelectable = false},
        mode = RoactNavigation.StackPresentationStyle.Overlay,
    }
)