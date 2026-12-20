-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.Wide.chatLandingWithDialogsNavigator
-- Decompile time: 13.39 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Roact = require(Parent.Roact)
local RoactNavigation = require(Parent.RoactNavigation)
local EnumScreens = require(AppChat.EnumScreens)
local SharedFlags = require(Parent.SharedFlags)
local ChatDetails = AppChat.Components.ChatDetails
local GenericDialogType = require(ChatDetails.Dialogs.GenericDialogType)
local EditChatGroupNameDialogScreen = require(ChatDetails.EditChatGroupNameDialog.EditChatGroupNameDialogScreen)
local LeaveGroupDialogScreen = require(ChatDetails.LeaveGroupDialog.LeaveGroupDialogScreen)
local ParticipantDialogScreenDeprecated = require(ChatDetails.ParticipantDialog.ParticipantDialogScreenDeprecated)
local RemoveUserDialogScreen = require(ChatDetails.RemoveUserDialog.RemoveUserDialogScreen)
local AbuseReportScreen = require(AppChat.Components.ChatAbuseReport.AbuseReportScreen)
local FFlagAppChatDisableAbsorbInputSelectable = require(AppChat.Flags.FFlagAppChatDisableAbsorbInputSelectable)
local MessageContextMenuScreen = require(AppChat.Components.ChatConversation.MessageInteraction.MessageContextMenuScreen)
local SquadVoiceChangerOverlay = require(Parent.Squads.SquadVoiceChangerOverlay)
local FocusNavigableSurfaceIdentifierEnum = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceIdentifierEnum
local ChatConversation = AppChat.Components.ChatConversation
local CreateUnfilteredChatPartialModalScreen = require(ChatConversation.PartialModal.CreateUnfilteredChatPartialModalScreen)
local LearnMorePartialModalScreen = require(ChatConversation.PartialModal.LearnMorePartialModalScreen)
local SquadVoiceAbuseReportScreen = require(Parent.Squads.SquadVoiceAbuseReportScreen)
local ConversationOverlayScreen = require(ChatConversation.PartialModal.ConversationOverlayScreen)
local TrustedFriendsUpsellScreen = require(AppChat.Components.TrustedFriendsUpsell.TrustedFriendsUpsellScreen)
local GroupOSADialogScreen = require(AppChat.Components.OSA.GroupOSADialogScreen)
local makeDialogScreenTelemetryWrapper = require(AppChat.Navigators.makeDialogScreenTelemetryWrapper)
local isolatedAutoFocusNavigation = require(AppChat.Navigators.isolatedAutoFocusNavigation)
local BlockingModal = (require(Parent.SocialBlockingModal)).BlockingModal
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local FFlagEnablePartyVoiceChangersInLua = SharedFlags.FFlagEnablePartyVoiceChangersInLua
local chatLandingStackNavigator = require(script.Parent.chatLandingStackNavigator)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local v1 = Roact.Component:extend("ChatLandingStackNavigatorConnector")
v1.router = chatLandingStackNavigator.router

function v1.render(a1)
    -- Line: 45
    -- upvalues: Roact (val), FFlagAppChatConsoleFocusFixes (val), chatLandingStackNavigator (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            ClipsDescendants = if not FFlagAppChatConsoleFocusFixes then true else nil,
        },
        {
            ChatLandingStackNavigator = Roact.createElement(chatLandingStackNavigator, a1.props),
        }
    )
end

local v2 = {}
local v3 = {[EnumScreens.ChatLandingStack] = v1}
local v4 = {}
v4[GenericDialogType.EditChatGroupNameDialog] = {
    screen = isolatedAutoFocusNavigation(EditChatGroupNameDialogScreen, FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}
local v5 = {}
v5[GenericDialogType.LeaveGroupDialog] = {
    screen = isolatedAutoFocusNavigation(makeDialogScreenTelemetryWrapper(LeaveGroupDialogScreen), FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}
local v6 = {}
v6[GenericDialogType.ParticipantDialog] = {
    screen = isolatedAutoFocusNavigation(makeDialogScreenTelemetryWrapper(ParticipantDialogScreenDeprecated), FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}
local v7 = {}
v7[GenericDialogType.RemoveUserDialog] = {
    screen = isolatedAutoFocusNavigation(RemoveUserDialogScreen, FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}
local v8 = {}
v8[EnumScreens.CreateUnfilteredChatPartialModal] = {
    screen = isolatedAutoFocusNavigation(CreateUnfilteredChatPartialModalScreen, FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}
local v9 = {}
v9[EnumScreens.LearnMorePartialModal] = {
    screen = isolatedAutoFocusNavigation(LearnMorePartialModalScreen, FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}
v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = v8
v2[7] = v9
v5 = {}
v5[EnumScreens.AppChatReportAbuse] = {
    screen = isolatedAutoFocusNavigation(AbuseReportScreen, FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}

table.insert(v2, v5)

v5 = {}
v5[EnumScreens.BlockingModal] = {
    screen = isolatedAutoFocusNavigation(BlockingModal, FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}

table.insert(v2, v5)

v5 = {}
v5[EnumScreens.MessageContextMenu] = {
    screen = isolatedAutoFocusNavigation(MessageContextMenuScreen, FocusNavigableSurfaceIdentifierEnum.ContextualMenu),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}

table.insert(v2, v5)

if GetFFlagIsSquadEnabled() and GetFFlagEnableCrossExpVoice() then
    v5 = {}
    v5[EnumScreens.SquadVoiceReportAbuse] = {
        screen = isolatedAutoFocusNavigation(SquadVoiceAbuseReportScreen, FocusNavigableSurfaceIdentifierEnum.PopUp),
        navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
    }

    table.insert(v2, v5)
end

v5 = {}
v5[EnumScreens.ConversationOverlay] = {
    screen = isolatedAutoFocusNavigation(ConversationOverlayScreen, FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {overlayEnabled = true, transparent = true, overlayTransparency = 0.5},
}

table.insert(v2, v5)

v5 = {}
v5[EnumScreens.TrustedConnectionsUpsell] = {
    screen = isolatedAutoFocusNavigation(TrustedFriendsUpsellScreen, FocusNavigableSurfaceIdentifierEnum.PopUp),
    navigationOptions = {transparent = true, overlayTransparency = 0.5, overlayEnabled = true},
}

table.insert(v2, v5)

v5 = {
    [EnumScreens.GroupOSADialog] = {
        screen = GroupOSADialogScreen,
        navigationOptions = {transparent = true, overlayTransparency = 0.5, overlayEnabled = true},
    },
}
table.insert(v2, v5)

if FFlagEnablePartyVoiceChangersInLua then
    v5 = {}
    v5[EnumScreens.SquadVoiceChangers] = {
        screen = isolatedAutoFocusNavigation(SquadVoiceChangerOverlay, FocusNavigableSurfaceIdentifierEnum.PopUp),
        navigationOptions = {overlayEnabled = true, overlayTransparency = 0.5},
    }

    table.insert(v2, v5)
end

return RoactNavigation.createRobloxStackNavigator(
    v2,
    {
        defaultNavigationOptions = if not FFlagAppChatDisableAbsorbInputSelectable then nil else {absorbInputSelectable = false},
        mode = RoactNavigation.StackPresentationStyle.Overlay,
    }
)