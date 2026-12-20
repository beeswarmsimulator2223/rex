-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Resources.Constants
-- Decompile time: 2.52 ms

local CorePackages = game:GetService("CorePackages")
local t = require(CorePackages.Packages.t)
local MessageBus = require(CorePackages.Workspace.Packages.MessageBus).MessageBus
local FFlagEnableGameLeftMessage = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableGameLeftMessage
local v1 = {MouseAndKeyboard = "MouseAndKeyboard", Touch = "Touch", Gamepad = "Gamepad"}
local v2 = {
    InviteStatus = {Success = "Success", Moderated = "Moderated", Failed = "Failed", Pending = "Pending"},
    InputType = v1,
    FallbackLocaleId = "UNKNOWN_FALLBACK",
    defaultPageKey = "InitalPage",
    advancedSettingsPageKey = "AdvancedGameSettings",
    vrComfortSettingsPageKey = "VRGameSettings",
    LeaveToAppPromptPageKey = "LeaveToAppPrompt",
    LeaveGamePromptPageKey = "LeaveGamePrompt",
    MainPagePageKey = "MainPage",
    InitalPageKey = "InitalPage",
    ReportDialogKey = "ReportDialog",
    PeoplePageKey = "peoplepage",
    PeoplePageScrollBuffer = 5,
    AnalyticsTargetName = "client",
    AnalyticsInGameMenuName = "ingame_menu",
    AnalyticsRespawnCharacterName = "respawn_character",
    AnalyticsSettingsChangeName = "change_ingame_settings",
    AnalyticsExplicitSettingsChangeName = "change_explicit_ingame_settings",
    AnalyticsSettingsSafetyBubbleModeChangeName = "change_ingame_settings_safety_bubble_mode",
    AnalyticsSettingsVRComfortSettingChangeName = "change_ingame_settings_vr_comfort_setting",
    AnalyticsFullscreenModeName = "FullscreenMode",
    AnalyticsMenuActionName = "ingame_menu_action",
    AnalyticsMenuOpenName = "menu_open",
    AnalyticsMenuOpenTypes = {
        Keyboard = "KeyboardShortcut",
        TopbarButton = "TopbarButton",
        ReportAbuseTriggered = "ReportAbuse",
        PlayersTriggered = "Players",
        SettingsTriggered = "Settings",
        EducationalMenuTriggered = "EducationalMenu",
        GamepadLeaveGame = "GamepadLeaveGame",
        GamepadResetCharacter = "GamepadResetCharacter",
        ScreenshotUnhide = "ScreenshotUnhide",
    },
    AnalyticsMenuCloseName = "menu_close",
    AnalyticsMenuLeaveName = "menu_leave",
    AnalyticsLeaveGameName = "leave_game",
    AnalyticsLeaveToHomeName = "leave_to_home",
    AnalyticsLeaveToHomeSource = "home",
    AnalyticsLeaveGameSource = "leave",
    AnalyticsMenuButtonSource = "menu_button",
    AnalyticsMenuHotkeySource = "gamepad_or_hotkey",
    AnalyticsMenuResetCharacterName = "menu_reset_character",
    AnalyticsResumeGameName = "resume",
    AnalyticsResumeShieldSource = "shield",
    AnalyticsResumeButtonSource = "button",
    AnalyticsResumeGamepadSource = "gamepad",
    AnalyticsResumeXButtonSource = "x_button",
    AnalyticsConfirmedName = "confirmed",
    AnalyticsCancelledName = "cancelled",
    AnalyticsReportLeft = "ingame_menu_report_left",
    AnalyticsReportSubmittedName = "ingame_menu_report_submitted",
    AnalyticsRequestFriendName = "RequestFriendship",
    AnalyticsRequestFriendContext = "PlayersMenu",
    AnalyticsExamineAvatarName = "examine_avatar",
    PlayerScriptStatusStrings = {
        Default = "PlayerScript Status: Default",
        Custom = "PlayerScript Status: Custom",
        PossiblyCustom = "PlayerScript Status: Possibly Custom",
        CustomOld = "PlayerScript Status: Custom Old",
    },
    ControllerBarHeight = 72,
    DisplayOrder = {
        RootMenu = 1,
        BlurredModalPortal = 2,
        FullscreenTitleBar = 7,
        ConfirmationDialog = 8,
        EducationalPopup = 9,
        HeadsetDisconnectedDialog = 100,
        ControllerBar = 9,
    },
    ShieldOpenAnimationTweenTime = 0.5,
    ShieldCloseAnimationTweenTime = 0.4,
    ShieldOpenFadeTime2 = 0.25,
    ShieldCloseFadeTime2 = 0.15,
    ShieldExtraFadeTime = 0.05,
    Zone = {PortalSize = 1, ContentOffset = 2},
}
local v3 = {}
v3[Enum.UserInputType.MouseButton1] = v1.MouseAndKeyboard
v3[Enum.UserInputType.MouseButton2] = v1.MouseAndKeyboard
v3[Enum.UserInputType.MouseButton3] = v1.MouseAndKeyboard
v3[Enum.UserInputType.MouseWheel] = v1.MouseAndKeyboard
v3[Enum.UserInputType.MouseMovement] = v1.MouseAndKeyboard
v3[Enum.UserInputType.Keyboard] = v1.MouseAndKeyboard
v3[Enum.UserInputType.Gamepad1] = v1.Gamepad
v3[Enum.UserInputType.Gamepad2] = v1.Gamepad
v3[Enum.UserInputType.Gamepad3] = v1.Gamepad
v3[Enum.UserInputType.Gamepad4] = v1.Gamepad
v3[Enum.UserInputType.Gamepad5] = v1.Gamepad
v3[Enum.UserInputType.Gamepad6] = v1.Gamepad
v3[Enum.UserInputType.Gamepad7] = v1.Gamepad
v3[Enum.UserInputType.Gamepad8] = v1.Gamepad
v3[Enum.UserInputType.Touch] = v1.Touch
v2.InputTypeMap = v3
v2.FramerateCaps = {60, 120, 144, 160, 165, 180, 200, 240}
v3 = {60, 120}
v2.FramerateCapsIOS = v3

if not FFlagEnableGameLeftMessage then
    v3 = nil
else
    v3 = {mid = MessageBus.getMessageId("AppRatingPrompt", "leftGame")}
    v3.validateParams = t.strictInterface({gameTime = t.number})
end

v2.OnAppRatingPromptEventDescriptor = v3
v2.OnSurveyEventDescriptor = {
    mid = MessageBus.getMessageId("Game", "openSurvey"),
    validateParams = t.strictInterface({
        eventType = t.string,
        userId = t.optional(t.string),
        customProps = t.optional(t.table),
    }),
}
v2.SurveyEventType = "leaveButtonClick"
v2.ChromeSeenCountKey = "ChromeSeenCount"
v2.RespawnLocalizedKey = "CoreScripts.InGameMenu.QuickActions.Respawn"
v2.LeaveGameLocalizedKey = "CoreScripts.InGameMenu.LeaveGame"
v2.ResumeLocalizedKey = "CoreScripts.InGameMenu.Prompt.ResumeGame"
v2.ConfirmLeaveGameLocalizedKey = "CoreScripts.InGameMenu.Prompt.ConfirmLeaveGame"
v2.ConfirmResetCharacterLocalizedKey = "CoreScripts.InGameMenu.Prompt.ConfirmRespawnCharacter"
v2.DontLeaveGameLocalizedKey = "CoreScripts.InGameMenu.Action.DontLeaveGame"
v2.DontResetCharacterLocalizedKey = "CoreScripts.InGameMenu.Action.DontRespawnCharacter"
v2.ConnectionLocalizedKey = "CommonUI.Features.Label.Connection"
v2.FriendLocalizedKey = "Feature.Friends.Label.Friend"
v2.AddConnectionLocalizedKey = "CommonUI.Features.Label.AddConnection"
v2.AddFriendLocalizedKey = "Feature.Profile.Label.AddFriend"
v2.InviteConnectionsLocalizedKey = "CommonUI.Features.Label.InviteConnections"
v2.InviteFriendsLocalizedKey = "Feature.SettingsHub.Heading.InviteFriends"
v2.MovementModeDynamicThumbstickKey = "Feature.SettingsHub.Default.DynamicThumbstick"

return v2