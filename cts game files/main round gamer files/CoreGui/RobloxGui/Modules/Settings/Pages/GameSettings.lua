-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.GameSettings
-- Decompile time: 345.13 ms

local u841
local v1 = game:GetService("CoreGui")
local RobloxGui = v1:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local SoundService = game:GetService("SoundService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local v2 = UserSettings()
local GameSettings = v2.GameSettings
local VideoCaptureService = game:GetService("VideoCaptureService")
local UserGameSettings = v2:GetService("UserGameSettings")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local TextChatService = game:GetService("TextChatService")
local SafetyService = game:GetService("SafetyService")
local u98 = nil

if game:GetEngineFeature("CaptureModeEnabled") then
    u98 = game:GetService("ExperienceStateCaptureService")
end

local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local v3 = game:GetService("LocalizationService")
local u121 = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(v3.RobloxLocaleId)
local getCamMicPermissions = require(RobloxGui.Modules.Settings.getCamMicPermissions)
local isCamEnabledForUserAndPlace = require(RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace)
local renderSettingsHeader = require(RobloxGui.Modules.Settings.Components.renderSettingsHeader)
local renderSettingsDivider = require(RobloxGui.Modules.Settings.Components.renderSettingsDivider)
local v4 = require(RobloxGui.Modules.Settings.Flags.FFlagEnablePioneerIGMSettingsBanner)
local u166 = nil

if v4 and require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch() then
    u166 = require(RobloxGui.Modules.Settings.Components.renderMoreSettingsBanner)
end

local v5 = require(RobloxGui.Modules.Settings.Flags.isPioneerIGMAccountSectionEnabled)
local u184 = nil

if v5() then
    u184 = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.AccountSectionInitializer)
end

local default = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol.default
local isVoiceFocused = require(CorePackages.Workspace.Packages.CrossExperience).Utils.isVoiceFocused
local observeIsVoiceFocused = require(CorePackages.Workspace.Packages.CrossExperience).Utils.observeIsVoiceFocused
local cameraDevicePermissionGrantedSignal = require(v1.RobloxGui.Modules.Settings.cameraDevicePermissionGrantedSignal)
local v6 = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty = v6.GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty
local GetFFlagEnableCrossExpVoice = v6.GetFFlagEnableCrossExpVoice
local GetFFlagSelfViewCameraSettings = v6.GetFFlagSelfViewCameraSettings
local GetFFlagAlwaysShowVRToggle = require(RobloxGui.Modules.Flags.GetFFlagAlwaysShowVRToggle)
local GetFIntDebounceDisconnectButtonDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceDisconnectButtonDelay)
local GetFIntDebounceAIRephraseSettingDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceAIRephraseSettingDelay)
local GetFIntDebounceChatSummariesSettingDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceChatSummariesSettingDelay)
local TouchEnabled = UserInputService.TouchEnabled
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice = v6.GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local FFlagIEMTabFocusNav = v6.FFlagIEMTabFocusNav
local u257 = game:DefineFastFlag("ShowAntiHarassmentSettings", false)
local GetFFlagEnablePlayerNamesEnabledSetting = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnablePlayerNamesEnabledSetting)
local FFlagUpdatePeopleNamesSettingCopy = require(RobloxGui.Modules.Settings.Flags.FFlagUpdatePeopleNamesSettingCopy)
local FFlagBadgeVisibilitySettingEnabled = v6.FFlagBadgeVisibilitySettingEnabled
local u276 = game:DefineFastFlag("HideVoiceChatSelectorForFae_AEGIS2", false)
local u282 = game:DefineFastFlag("CenterShiftLockOverride", true)
local u288 = game:DefineFastFlag("VoiceChatSelectorReconnectFocus2_AEGIS2", false)
local u294 = game:DefineFastFlag("MicroProfilerReadOnlyInformationLabel", false)
local FFlagEnableModerateChatRemoteEvent = v6.FFlagEnableModerateChatRemoteEvent
local u301 = game:DefineFastFlag("VoiceSelectorAvailableAfterFae", false)
local u307 = game:DefineFastFlag("InGameGraphicsFollowsSavedQuality", false)
local u313 = game:DefineFastFlag("DifferentiateVoiceSelectorSystemAndUser", false)
local u319 = game:DefineFastFlag("DeferProgrammaticChange", false)
local FFlagRenameVolumeToMainVolume = require(RobloxGui.Modules.Flags.FFlagRenameVolumeToMainVolume)
local FFlagAIRephraseSettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAIRephraseSettingEnabled
local FFlagChatSummariesSettingEnabled = v6.FFlagChatSummariesSettingEnabled
local FFlagExpChatDictationVoiceTypingModeSetting = v6.FFlagExpChatDictationVoiceTypingModeSetting

if FFlagExpChatDictationVoiceTypingModeSetting then
    FFlagExpChatDictationVoiceTypingModeSetting = v6.FFlagExpChatDictation

    if not FFlagExpChatDictationVoiceTypingModeSetting then
        FFlagExpChatDictationVoiceTypingModeSetting = v6.FFlagExpChatContinuousDictation
    end
end

local FFlagVoiceRewarmTelemetry = v6.FFlagVoiceRewarmTelemetry
local u342 = game:DefineFastFlag("DebounceVoiceSelectorIndexChange", false)
local u348 = game:DefineFastFlag("VoiceSelectorIgnoreFailedStateDisconnect", false)
local v7 = require(RobloxGui.Modules.Settings.Flags.FFlagAddFromUserToIndexChanged)
local u362 = game:DefineFastFlag("VoiceConnectSelectorUserIntent", false) and v7
local u368 = game:DefineFastFlag("VoiceConnectSelectorDebounce", false)
local FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider = require(RobloxGui.Modules.Settings.Flags.FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider)
local FFlagFriendsCallingCallVolumeSlider = require(RobloxGui.Modules.Settings.Flags.FFlagFriendsCallingCallVolumeSlider)
local u393 = nil
local u401 = nil
local u408 = false
local u415 = nil
local u422 = nil
local u429 = nil
local u436 = nil

if FFlagFriendsCallingCallVolumeSlider then
    u393 = game:GetService("FriendsCallingService")
    u401 = require(CorePackages.Workspace.Packages.FriendsCalling.GetFriendsCallingStore)
    u408 = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
    u415 = require(CorePackages.Workspace.Packages.FriendsCalling.logFriendsCallingTelemetry)
    u422 = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetryEvent)
    u429 = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetryEventType)
    u436 = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetrySurface)
end

local u442 = game:DefineFastFlag("VoiceVolumeControlsFixSliderVisibilityOnEligibleGames", false)
local u448 = game:DefineFastFlag("VoiceVolumeControlsDisableInteractionWhenNoMasterVolume", false)
local u457 = require(CorePackages.Workspace.Packages.VoiceChatCore).Flags.GetFFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry()
local FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast = require(RobloxGui.Modules.VoiceChat.Flags.FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast)
local u470 = game:DefineFastFlag("VoiceVolumeControlsSuppressInExperienceUiForPartyVoice", false)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local v8 = require(CorePackages.Workspace.Packages.CrossExperienceVoice).IXPManager.default
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local v9 = require(RobloxGui.Modules.Settings.Resources.GameSettingsConstants)
local u497 = v8

if u497 then
    u497 = v8.getHasPartyVoiceVolume()
end

local Constants = require((((RobloxGui:WaitForChild("Modules")):WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local u517 = {
    ["Enum.SavedQualitySetting.Automatic"] = 0,
    ["Enum.SavedQualitySetting.QualityLevel1"] = 1,
    ["Enum.SavedQualitySetting.QualityLevel2"] = 2,
    ["Enum.SavedQualitySetting.QualityLevel3"] = 3,
    ["Enum.SavedQualitySetting.QualityLevel4"] = 4,
    ["Enum.SavedQualitySetting.QualityLevel5"] = 5,
    ["Enum.SavedQualitySetting.QualityLevel6"] = 6,
    ["Enum.SavedQualitySetting.QualityLevel7"] = 7,
    ["Enum.SavedQualitySetting.QualityLevel8"] = 8,
    ["Enum.SavedQualitySetting.QualityLevel9"] = 9,
    ["Enum.SavedQualitySetting.QualityLevel10"] = 10,
}

local function v10(a1) -- Line: 170; types: a1: number
    return (math.floor(a1 * 5 + 0.5))
end

local function v11(a1) -- Line: 174; types: a1: number
    return a1 / 5
end

local u531 = {DevComputerMovementMode = true, DevComputerCameraMode = true, DevEnableMouseLock = true}
local u532 = {DevTouchMovementMode = true, DevTouchCameraMode = true}
local u533 = {DEFAULT_FOLLOW = "Default (Follow)", DEFAULT_CLASSIC = "Default (Classic)"}
local u534 = {Input = "Input", Output = "Output"}
local u535 = {
    DEFAULT_THUMBSTICK = "Default (Dynamic Thumbstick)",
    DEFAULT_KEYBOARD = "Default (Keyboard)",
    TAP_TO_MOVE = "Tap to Move",
    CLICK_TO_MOVE = "Click to Move",
}
local u540 = RobloxTranslator:FormatByKey("Feature.SettingsHub.TouchMovementMode.ClassicThumbstick")
local u544 = RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.Unavailable")
local u548 = RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.ButtonText")
local u549 = {On = 1, Off = 2}

local function v12() -- Line: 217; upvalues: UserInputService (val)
    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        return "Default (Follow)"
    end

    return "Default (Classic)"
end

local function getDefaultMovementMode()
    -- Line: 226
    -- upvalues: UserInputService (val), RobloxTranslator (val), Constants (val)
    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        return RobloxTranslator:FormatByKey(Constants.MovementModeDynamicThumbstickKey)
    end

    return "Default (Keyboard)"
end

local function getDefaultSelectToMove() -- Line: 235; upvalues: UserInputService (val)
    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        return "Tap to Move"
    end

    return "Click to Move"
end

local u556 = {Disconnected = 1, Connected = 2}
local SETTINGS_MENU_LAYOUT_ORDER = v9.SETTINGS_MENU_LAYOUT_ORDER
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local GetFFlagChatTranslationSettingEnabled = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationSettingEnabled)
local GetFStringChatTranslationLayerName = require(RobloxGui.Modules.Flags.GetFStringChatTranslationLayerName)
local GetFFlagChatTranslationHoldoutEnabled = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationHoldoutEnabled)
local GetFFlagChatTranslationWaitForIXP = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationWaitForIXP)
local GetFFlagChatTranslationForceSetting = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationForceSetting)
local GetFFlagChatTranslationNewDefaults = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationNewDefaults)
local EngineFeature = game:GetEngineFeature("TextChatServiceSettingsSaved")
local ChatTranslationOptionsWithChatLanguageSwitcherInitializer = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ChatTranslationOptionsWithChatLanguageSwitcherInitializer)
local EngineFeature_2 = game:GetEngineFeature("GameBasicSettingsFramerateCap")
local EngineFeature_3 = game:GetEngineFeature("RUUserScalePreferenceAPI")
local FFlagUIScaleEngineOptions = v6.FFlagUIScaleEngineOptions
local UIScaleOptions = require(CorePackages.Workspace.Packages.Responsive).UIScaleOptions
local u632 = game:DefineFastFlag("FramerateCapIOSOptions", false)
local Utility = require(RobloxGui.Modules.Settings.Utility)
local CoreUtility = require(RobloxGui.Modules.CoreUtility)
local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
local GetHasGuiHidingPermission = require(RobloxGui.Modules.Common.GetHasGuiHidingPermission)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local Cryo = require(CorePackages.Packages.Cryo)
local GfxReset = require(script.Parent.Parent.GfxReset)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local ThrottleFunctionCall = require(v1.RobloxGui.Modules.Settings.Pages.ShareGame.ThrottleFunctionCall)
local debounce = require(RobloxGui.Modules.Chrome.ChromeShared.Utility.debounce)
local SavedQualityFollower = require(RobloxGui.Modules.Settings.Pages.SavedQualityFollower)
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local Signals = require(CorePackages.Packages.Signals)
local Migration = BuilderIcons.Migration

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")
;((RobloxGui:WaitForChild("Modules")):WaitForChild("Settings")):WaitForChild("SettingsHub")

local u731 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()
local LocalPlayer = Players.LocalPlayer
local Platform = UserInputService:GetPlatform()
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local default_2 = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceVolumeControlsEligibility = require(CorePackages.Workspace.Packages.VoiceChatCore).VoiceVolumeControlsEligibility
local default_3 = require(CorePackages.Workspace.Packages.CrossExperienceVoice).CrossExperienceVoiceManager.default
local getAppFeaturePolicies = require(CorePackages.Workspace.Packages.UniversalAppPolicy).getAppFeaturePolicies
local u776 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Video.SystemDefault")
local u780 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Video.VideoCamera")
local u791 = (require(CorePackages.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)

game:DefineFastInt("RomarkStartWithGraphicQualityLevel", -1)

local FastInt = game:GetFastInt("RomarkStartWithGraphicQualityLevel")
local v13 = not CachedPolicyService:IsSubjectToChinaPolicies()
local u813 = true

if Platform ~= Enum.Platform.Windows then
    u813 = true

    if Platform ~= Enum.Platform.OSX then
        u813 = Platform == Enum.Platform.UWP
    end
end

local u819 = true

if Platform ~= Enum.Platform.IOS then
    u819 = Platform == Enum.Platform.Android
end

if not isInExperienceUIVREnabled then
    if u819 then
        u841 = v13
    else
        u841 = u813

        if u841 then
            u841 = v13
        end
    end
elseif u819 or u813 then
    u841 = v13
else
    u841 = isSpatial()

    if u841 then
        u841 = v13
    end
end

local GetFIntVoiceChatDeviceChangeDebounceDelay = require(RobloxGui.Modules.Flags.GetFIntVoiceChatDeviceChangeDebounceDelay)
local GetFFlagVoiceChatUILogging = require(RobloxGui.Modules.Flags.GetFFlagVoiceChatUILogging)
local Constants_2 = require(RobloxGui.Modules.VoiceChat.Constants)
local GetFFlagEnableUniveralVoiceToasts = require(RobloxGui.Modules.Flags.GetFFlagEnableUniveralVoiceToasts)
local GetFFlagEnableExplicitSettingsChangeAnalytics = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableExplicitSettingsChangeAnalytics)
local GetFFlagFixCyclicFullscreenIndexEvent = require(RobloxGui.Modules.Settings.Flags.GetFFlagFixCyclicFullscreenIndexEvent)
local u884 = game:DefineFastFlag("DisableFeedbackSoothsayerCheck", false)
local u890 = game:DefineFastFlag("UserShowGuiHideToggles", false)
local u896 = game:DefineFastFlag("UserFreecamGuiDestabilization", false)
local u902 = game:DefineFastFlag("FixDeveloperConsoleButtonSizeAndPositioning", false)
local u908 = game:DefineFastFlag("EnableTFFeedbackModeEntryCheck", false)
local u914 = game:DefineFastFlag("FeedbackEntryPointButtonSizeAdjustment2", false)
local u920 = game:DefineFastFlag("FeedbackEntryPointImprovedStrictnessCheck", false)
local GetFFlagEnableLocalesForExperienceLanguageSwitcher = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableLocalesForExperienceLanguageSwitcher)
local GetFFlagLazyInitiateExperienceLanguageSwitcher = require(RobloxGui.Modules.Settings.Flags.GetFFlagLazyInitiateExperienceLanguageSwitcher)
local ExperienceLanguageSwitcherInitializer = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ExperienceLanguageSwitcherInitializer)
local PlayerChoiceTranslationSettingInitializer = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.PlayerChoiceTranslationSettingInitializer)
local u952 = game:DefineFastFlag("UpdateVisibilitySettingsCopy", false)
local u958 = game:DefineFastFlag("ExpChatDebounceRephraseIndexSelection", false)
local u964 = game:DefineFastFlag("EraseFPSFromDefaultSetting", false)

local function reportSettingsChangeForAnalytics(a1, a2, a3, a4)
    -- Line: 372
    -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (val), UserInputService (val), Cryo (val)
    -- upvalues: RbxAnalyticsService (val), Constants (val)
    if GetFFlagEnableExplicitSettingsChangeAnalytics() and a2 ~= a3 and a2 ~= nil and a3 ~= nil then
        local v1 = {
            universe_id = tostring(game.GameId),
            name = a1,
            old_value = tostring(a2),
            new_value = tostring(a3),
            has_touch = UserInputService.TouchEnabled,
            has_mouse = UserInputService.MouseEnabled,
            has_gamepad = UserInputService.GamepadEnabled,
        }

        if a4 then
            v1 = Cryo.Dictionary.join(v1, a4)
        end

        RbxAnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, Constants.AnalyticsInGameMenuName, Constants.AnalyticsExplicitSettingsChangeName, v1)
    end
end

local function reportSettingsForAnalytics()
    -- Line: 403
    -- upvalues: UserInputService (val), GameSettings (val), FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (val)
    -- upvalues: EngineFeature_2 (val), GetFFlagEnablePlayerNamesEnabledSetting (val), RbxAnalyticsService (val)
    -- upvalues: Constants (val)
    local v1
    local v2 = {}

    if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
        v2.camera_mode_desktop = tostring(GameSettings.ComputerCameraMovementMode)
    else
        v2.camera_mode_touch = tostring(GameSettings.TouchCameraMovementMode)
    end

    if not v1 then
        v2.movement_mode_desktop = tostring(GameSettings.ComputerMovementMode)
    else
        v2.movement_mode_touch = tostring(GameSettings.TouchMovementMode)
    end

    if UserInputService.MouseEnabled then
        v2.shift_lock_enabled = tostring(GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch)
    end

    if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
        v2.camera_sensitivity_gamepad = tostring((tonumber((string.format("%.2f", GameSettings.GamepadCameraSensitivity)))))
    end

    if UserInputService.MouseEnabled then
        v2.camera_sensitivity_mouse = tostring((tonumber((string.format("%.2f", GameSettings.MouseSensitivityFirstPerson.X)))))
    end

    v2.camera_y_inverted = tostring(GameSettings.CameraYInverted)
    v2.show_performance_stats = tostring(GameSettings.PerformanceStatsVisible)
    v2.volume = tostring((math.floor(GameSettings.MasterVolume * 10 + 0.5)))

    if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
        v2.voice_chat_volume = tostring((math.floor(GameSettings.VoiceChatVolume * 5 + 0.5)))
    end

    v2.gfx_quality_level = tostring((settings()).Rendering.QualityLevel)

    if EngineFeature_2 then
        v2.framerate_cap = tostring(GameSettings.FramerateCap)
    end

    v2.fullscreen_enabled = tostring((GameSettings:InFullScreen()))
    v2.microprofiler_enabled = tostring(GameSettings.OnScreenProfilerEnabled)
    v2.microprofiler_webserver_enabled = tostring(GameSettings.MicroProfilerWebServerEnabled)
    v2.reduced_motion = tostring(GameSettings.ReducedMotion)
    v2.preferred_transparency = tostring(GameSettings.PreferredTransparency)
    v2.preferred_text_size = tostring(GameSettings.PreferredTextSize)
    v2.ui_navigation_key_bind_enabled = tostring(GameSettings.UiNavigationKeyBindEnabled)
    v2.universeid = tostring(game.GameId)

    if GetFFlagEnablePlayerNamesEnabledSetting() then
        v2.player_names_enabled = tostring(GameSettings.PlayerNamesEnabled)
    end

    RbxAnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, Constants.AnalyticsInGameMenuName, Constants.AnalyticsSettingsChangeName, v2)
end

game:DefineFastInt("V1MenuLanguageSelectionFeaturePerMillageRollout", 0)
game:DefineFastString("V1MenuLanguageSelectionFeatureForcedUserIds", "")

local u1041 = game:DefineFastFlag("IGMEnableGFXReset", false)

local function getLastValueChangerFrame(a1) -- Line: 472
    local SelectionFrame
    local LayoutOrder = nil
    local v1 = nil

    for k, v in pairs(a1:GetRows()) do
        SelectionFrame = v.SelectionFrame

        if not LayoutOrder or LayoutOrder <= SelectionFrame.LayoutOrder then
            LayoutOrder = SelectionFrame.LayoutOrder
            v1 = a1:getValueChangerFrame(v.ValueChanger)
        end
    end

    return v1
end

local function getFirstValueChangerFrame(a1) -- Line: 488; upvalues: FFlagIEMTabFocusNav (val)
    local SelectionFrame

    if not FFlagIEMTabFocusNav then
        return
    end

    local LayoutOrder = nil
    local v1 = nil

    for k, v in pairs(a1:GetRows()) do
        SelectionFrame = v.SelectionFrame

        if not LayoutOrder or SelectionFrame.LayoutOrder < LayoutOrder then
            LayoutOrder = SelectionFrame.LayoutOrder
            v1 = a1:getValueChangerFrame(v.ValueChanger)
        end
    end

    return v1
end

return ((function()
    -- Line: 507
    -- upvalues: u1041 (val), GfxReset (val), RobloxGui (val), GetFFlagLazyInitiateExperienceLanguageSwitcher (val)
    -- upvalues: VRService (val), GameSettings (val), Utility (val), SETTINGS_MENU_LAYOUT_ORDER (val), GuiService (val)
    -- upvalues: GetFFlagFixCyclicFullscreenIndexEvent (val), GetFFlagEnableExplicitSettingsChangeAnalytics (val)
    -- upvalues: reportSettingsChangeForAnalytics (val), reportSettingsForAnalytics (val), RbxAnalyticsService (val)
    -- upvalues: Constants (val), EngineFeature_2 (val), u632 (val), Platform (val), u964 (val), RobloxTranslator (val)
    -- upvalues: u307 (val), SavedQualityFollower (val), FastInt (val), u517 (val), u952 (val)
    -- upvalues: FFlagUpdatePeopleNamesSettingCopy (val), u549 (val), UserGameSettings (val), u121 (ref)
    -- upvalues: UIScaleOptions (val), UserInputService (val), Create (val), Theme (val), u282 (val), u294 (val)
    -- upvalues: TouchEnabled (val), u819 (val), u813 (val), isInExperienceUIVREnabled (val), isSpatial (val)
    -- upvalues: LocalPlayer (val), CoreUtility (val), u533 (val), GetFFlagAlwaysShowVRToggle (val)
    -- upvalues: getAppFeaturePolicies (val), u535 (val), u540 (val), u532 (val), u531 (val), Url (val)
    -- upvalues: HttpService (val), u920 (val), SafetyService (val), u98 (ref), u914 (val), u548 (val), u884 (val)
    -- upvalues: u791 (val), Players (val), u544 (val), RunService (val), GetFFlagChatTranslationWaitForIXP (val)
    -- upvalues: IXPServiceWrapper (val), GetFFlagChatTranslationNewDefaults (val), FFlagRenameVolumeToMainVolume (val)
    -- upvalues: GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty (val), default_3 (val), u393 (ref), u401 (ref)
    -- upvalues: Signals (val), u408 (ref), u415 (ref), u436 (ref), u422 (ref), u429 (ref), u448 (val)
    -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (val), CorePackages (val)
    -- upvalues: ContextActionService (val), u902 (val), PlayerPermissionsModule (val), u896 (val), u890 (val)
    -- upvalues: SoundService (val), GetFIntVoiceChatDeviceChangeDebounceDelay (val), default_2 (val)
    -- upvalues: GetFFlagEnableCrossExpVoice (val), GetFIntDebounceAIRephraseSettingDelay (val), TextChatService (val)
    -- upvalues: u958 (val), ThrottleFunctionCall (val), GetFIntDebounceChatSummariesSettingDelay (val), u780 (val)
    -- upvalues: GetFFlagVoiceChatUILogging (val), VideoCaptureService (val), u776 (val), EngineFeature_3 (val)
    -- upvalues: FFlagUIScaleEngineOptions (val), u313 (val), u556 (val), u301 (val), u362 (val)
    -- upvalues: GetFIntDebounceDisconnectButtonDelay (val), FFlagVoiceRewarmTelemetry (val), Constants_2 (val)
    -- upvalues: u348 (val), u368 (val), debounce (val), u288 (val), u342 (val), u319 (val), u276 (val)
    -- upvalues: isVoiceFocused (val), observeIsVoiceFocused (val)
    -- upvalues: FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (val), u442 (val), u470 (val)
    -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (val), VoiceVolumeControlsEligibility (val)
    -- upvalues: GetFFlagEnableUniveralVoiceToasts (val), u534 (val), GetFFlagSelfViewCameraSettings (val)
    -- upvalues: isCamEnabledForUserAndPlace (val), getCamMicPermissions (val), default (val)
    -- upvalues: cameraDevicePermissionGrantedSignal (val), u731 (val), u457 (val), u497 (val)
    -- upvalues: FFlagFriendsCallingCallVolumeSlider (val), u257 (val), GetFFlagEnablePlayerNamesEnabledSetting (val)
    -- upvalues: PlayerChoiceTranslationSettingInitializer (val), CachedPolicyService (val), u841 (val)
    -- upvalues: FFlagBadgeVisibilitySettingEnabled (val), FFlagEnableModerateChatRemoteEvent (val)
    -- upvalues: FFlagAIRephraseSettingEnabled (val), FFlagChatSummariesSettingEnabled (val)
    -- upvalues: FFlagExpChatDictationVoiceTypingModeSetting (val), u184 (ref), renderSettingsDivider (val)
    -- upvalues: renderSettingsHeader (val), GetHasGuiHidingPermission (val), u166 (ref), Migration (val)
    -- upvalues: BuilderIcons (val), u908 (val), GetFFlagEnableLocalesForExperienceLanguageSwitcher (val)
    -- upvalues: ExperienceLanguageSwitcherInitializer (val), getLastValueChangerFrame (val), FFlagIEMTabFocusNav (val)
    -- upvalues: getFirstValueChangerFrame (val), GetFFlagChatTranslationSettingEnabled (val)
    -- upvalues: GetFFlagChatTranslationHoldoutEnabled (val), GetFStringChatTranslationLayerName (val)
    -- upvalues: EngineFeature (val), GetFFlagChatTranslationForceSetting (val)
    -- upvalues: ChatTranslationOptionsWithChatLanguageSwitcherInitializer (val)
    if u1041 then
        GfxReset.RunGfxReset()
    end

    local u12 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()

    if GetFFlagLazyInitiateExperienceLanguageSwitcher() then
        u12.LanguageSwitcherInitialized = false
    end

    local u16 = false
    local u17 = {}

    local function onVRSettingsReady() -- Line: 520; upvalues: VRService (upval), u17 (val)
        local VREnabled = VRService.VREnabled

        for k, v in pairs(u17) do
            k.Visible = not VREnabled
        end
    end

    ;(VRService:GetPropertyChangedSignal("VREnabled")):connect(function()
        -- Line: 527
        -- upvalues: VRService (upval), u16 (ref), u17 (val)
        if VRService.VREnabled and u16 then
            local VREnabled = VRService.VREnabled

            for k, v in pairs(u17) do
                k.Visible = not VREnabled
            end
        end
    end)

    if VRService.VREnabled and u16 then
        local VREnabled = VRService.VREnabled

        for k, v in pairs(u17) do
            k.Visible = not VREnabled
        end
    end

    local function createGraphicsOptions()
        -- Line: 539
        -- upvalues: GameSettings (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), u17 (val)
        -- upvalues: GuiService (upval), GetFFlagFixCyclicFullscreenIndexEvent (upval)
        -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), reportSettingsChangeForAnalytics (upval)
        -- upvalues: reportSettingsForAnalytics (upval), RbxAnalyticsService (upval), Constants (upval)
        -- upvalues: EngineFeature_2 (upval), VRService (upval), u632 (upval), Platform (upval), u964 (upval)
        -- upvalues: RobloxTranslator (upval), u307 (upval), SavedQualityFollower (upval), u1041 (upval)
        -- upvalues: GfxReset (upval), FastInt (upval), u517 (upval)
        local v1
        local v2 = 1

        if not GameSettings:InFullScreen() then
            v2 = 2
        end

        local v3 = u12
        local v4 = u12
        local v5 = u12
        local v6, v7, v8 = Utility:AddNewRow(
            u12,
            "Fullscreen",
            "Selector",
            {"On", "Off"},
            v2
        )
        v3.FullscreenFrame = v6
        v4.FullscreenLabel = v7
        v5.FullscreenEnabler = v8
        u12.FullscreenFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FullScreenFrame
        u17[u12.FullscreenFrame] = true

        u12.FullscreenEnabler.IndexChanged:connect(function(a1)
            -- Line: 552
            -- upvalues: GameSettings (upval), GuiService (upval), GetFFlagFixCyclicFullscreenIndexEvent (upval)
            -- upvalues: u12 (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local u4 = GameSettings:InFullScreen()

            if a1 ~= 1 then
                if a1 == 2 and GameSettings:InFullScreen() then
                    GuiService:ToggleFullscreen()

                    if not GetFFlagFixCyclicFullscreenIndexEvent()
                        or u12.FullscreenEnabler.GetSelectedIndex() ~= 2 then
                        u12.FullscreenEnabler:SetSelectionIndex(2)
                    end
                end
            elseif not GameSettings:InFullScreen() then
                GuiService:ToggleFullscreen()

                if not GetFFlagFixCyclicFullscreenIndexEvent()
                    or u12.FullscreenEnabler.GetSelectedIndex() ~= 1 then
                    u12.FullscreenEnabler:SetSelectionIndex(1)
                end
            end

            spawn(function()
                -- Line: 577
                -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
                -- upvalues: reportSettingsChangeForAnalytics (upval), u4 (val), GameSettings (upval)
                -- upvalues: reportSettingsForAnalytics (upval)
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    reportSettingsChangeForAnalytics("fullscreen_enabled", u4, GameSettings:InFullScreen())
                end

                reportSettingsForAnalytics()
            end)
        end)

        GameSettings.FullscreenChanged:connect(function(a1)
            -- Line: 585
            -- upvalues: u12 (upval), RbxAnalyticsService (upval), Constants (upval)
            if not a1 then
                if u12.FullscreenEnabler:GetSelectedIndex() ~= 2 then
                    u12.FullscreenEnabler:SetSelectionIndex(2)
                end
            elseif u12.FullscreenEnabler:GetSelectedIndex() ~= 1 then
                u12.FullscreenEnabler:SetSelectionIndex(1)
            end

            RbxAnalyticsService:SetRBXEventStream(
                Constants.AnalyticsTargetName,
                Constants.AnalyticsInGameMenuName,
                Constants.AnalyticsFullscreenModeName,
                {enabled = a1}
            )
        end)

        v3 = 1

        if GameSettings.SavedQualityLevel ~= Enum.SavedQualitySetting.Automatic then
            v3 = 2
        end

        v4 = u12
        v5 = u12
        v6 = u12
        v7, v8, v1 = Utility:AddNewRow(
            u12,
            "Graphics Mode",
            "Selector",
            {"Automatic", "Manual"},
            v3
        )
        v4.GraphicsEnablerFrame = v7
        v5.GraphicsEnablerLabel = v8
        v6.GraphicsQualityEnabler = v1
        u12.GraphicsEnablerFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.GraphicsEnablerFrame
        v4 = u12
        v5 = u12
        v6 = u12
        v7, v8, v1 = Utility:AddNewRow(u12, "Graphics Quality", "Slider", 10, 1)
        v4.GraphicsQualityFrame = v7
        v5.GraphicsQualityLabel = v8
        v6.GraphicsQualitySlider = v1
        u12.GraphicsQualityFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.GraphicsQualityFrame

        u12.GraphicsQualitySlider:SetMinStep(1)

        if EngineFeature_2 and not VRService.VREnabled then
            local FramerateCaps = Constants.FramerateCaps

            if u632 and Platform == Enum.Platform.IOS then
                FramerateCaps = Constants.FramerateCapsIOS
            end

            local u107 = table.clone(FramerateCaps)
            local u108 = {}
            v7 = if not u964 then
                RobloxTranslator:FormatByKey(
                    "Feature.SettingsHub.GameSettings.FramerateCapDefaultEntry",
                    {Frames = GameSettings:GetDefaultFramerateCap()}
                )
            else
                RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.Default")
            u108[1] = v7

            for i, j in u107 do
                table.insert(
                    u108,
                    (RobloxTranslator:FormatByKey(
                        "Feature.SettingsHub.GameSettings.FramerateEntry",
                        {Frames = j}
                    ))
                )
            end

            table.insert(u107, 1, -1)

            task.defer(function()
                -- Line: 656
                -- upvalues: u12 (upval), Utility (upval), RobloxTranslator (upval), u108 (val), u632 (upval)
                -- upvalues: u107 (val), GameSettings (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
                -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
                -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
                local v1, v2
                local v3 = u12
                local v4 = u12
                local v5 = u12
                local v6 = Utility
                local v7 = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MaximumFramerate")
                local v8 = if not u632 then
                    table.find(u107, GameSettings.FramerateCap)
                else
                    table.find(u107, GameSettings.FramerateCap) or 1
                local v9 = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MaximumFramerate.Description")
                v6, v1, v2 = v6:AddNewRow(u12, v7, "DropDown", u108, v8, nil, v9)
                v3.FramerateCapFrame = v6
                v4.FramerateCapLabel = v1
                v5.FramerateCapMode = v2
                u12.FramerateCapFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FramerateCap

                u12.FramerateCapMode.IndexChanged:Connect(function(a1)
                    -- Line: 672
                    -- upvalues: GameSettings (upval), u107 (upval)
                    -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
                    -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
                    local FramerateCap = GameSettings.FramerateCap
                    GameSettings.FramerateCap = u107[a1]

                    if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                        reportSettingsChangeForAnalytics("framerate_cap", FramerateCap, GameSettings.FramerateCap)
                    end

                    reportSettingsForAnalytics()
                end)
            end)
        end

        settings().Rendering.EnableFRM = true
        local u169 = if not u307 then
            nil
        else
            SavedQualityFollower.new(u12.GraphicsQualityEnabler, u12.GraphicsQualitySlider)

        function SetGraphicsQuality(a1, a2)
            -- Line: 694
            -- upvalues: u307 (upval), u169 (val), u1041 (upval), GfxReset (upval), GameSettings (upval)
            local v1, v2, v3

            if u307 and u169:isShowing() then
                return
            end

            if u1041 then
                v2, v3 = GfxReset.TemporaryOverride(a1)

                if v2 then
                    settings().Rendering.QualityLevel = v3
                    return
                end
            end

            v2 = a1 / 10
            v3 = math.floor(((settings().Rendering:GetMaxQualityLevel()) - 1) * v2)

            if v3 == 20 then
                v3 = 21
                v1 = a1
            elseif a1 == 1 then
                v3 = 1
                v1 = a1
            elseif not (a1 < 1) then
                if settings().Rendering:GetMaxQualityLevel() < v3 then
                    v3 = settings().Rendering:GetMaxQualityLevel() - 1
                end

                v1 = a1
            elseif not a2 then
                v1 = 1
                v3 = 1
            else
                if settings().Rendering:GetMaxQualityLevel() < v3 then
                    v3 = settings().Rendering:GetMaxQualityLevel() - 1
                end

                v1 = a1
            end

            GameSettings.SavedQualityLevel = v1
            settings().Rendering.QualityLevel = v3
        end

        local function setGraphicsToAuto() -- Line: 723; upvalues: u12 (upval)
            u12.GraphicsQualitySlider:SetZIndex(1)

            u12.GraphicsQualityLabel.ZIndex = 1
            u12.GraphicsQualitySlider:SetInteractable(false)
            SetGraphicsQuality(Enum.QualityLevel.Automatic.Value, true)
        end

        local function setGraphicsToManual(a1) -- Line: 731; upvalues: u12 (upval)
            u12.GraphicsQualitySlider:SetZIndex(2)

            u12.GraphicsQualityLabel.ZIndex = 2
            u12.GraphicsQualitySlider:SetInteractable(true)

            if u12.GraphicsQualitySlider:GetValue() == a1 then
                SetGraphicsQuality(a1)
                return
            end

            u12.GraphicsQualitySlider:SetValue(a1)
        end

        local u174 = false

        u12.GraphicsQualitySlider.ValueChanged:connect(function(a1)
            -- Line: 745
            -- upvalues: u174 (ref), u307 (upval), u169 (val), reportSettingsForAnalytics (upval)
            SetGraphicsQuality(a1)

            if u174 == true then
                if not u307 or not u169:isShowing() then
                    reportSettingsForAnalytics()
                end
            end

            u174 = true
        end)

        u12.GraphicsQualityEnabler.IndexChanged:connect(function(a1)
            -- Line: 753
            -- upvalues: u12 (upval), setGraphicsToManual (val), u307 (upval), u169 (val)
            -- upvalues: reportSettingsForAnalytics (upval), reportSettingsChangeForAnalytics (upval)
            local v1 = {Automatic = {Name = "Automatic", Value = 1}, Manual = {Name = "Manual", Value = 2}}
            local Name = v1.Automatic.Name
            local Name_2 = v1.Manual.Name

            if a1 == v1.Automatic.Value then
                Name = v1.Manual.Name
                Name_2 = v1.Automatic.Name

                u12.GraphicsQualitySlider:SetZIndex(1)

                u12.GraphicsQualityLabel.ZIndex = 1
                u12.GraphicsQualitySlider:SetInteractable(false)
                SetGraphicsQuality(Enum.QualityLevel.Automatic.Value, true)
            elseif a1 == v1.Manual.Value then
                setGraphicsToManual(u12.GraphicsQualitySlider:GetValue())
            end

            if not u307 or not u169:isShowing() then
                reportSettingsForAnalytics()
                reportSettingsChangeForAnalytics("gfx_mode", Name, Name_2)
            end
        end)

        game.GraphicsQualityChangeRequest:Connect(function(a1)
            -- Line: 773
            -- upvalues: GameSettings (upval), u12 (upval)
            if GameSettings.SavedQualityLevel ~= Enum.SavedQualitySetting.Automatic then
                local Value = u12.GraphicsQualitySlider:GetValue()
                local v1 = if not a1 then Value - 1 else Value + 1

                u12.GraphicsQualitySlider:SetValue(v1)
            end
        end)

        if not (FastInt >= 0) then
            if GameSettings.SavedQualityLevel ~= Enum.SavedQualitySetting.Automatic then
                v8 = tostring(GameSettings.SavedQualityLevel)
                local u270 = if not u517[v8] then 10 else u517[v8]

                SetGraphicsQuality(u270)

                spawn(function() -- Line: 806; upvalues: u12 (upval), u270 (ref)
                    local v1 = u270
                    u12.GraphicsQualitySlider:SetValue(v1)
                end)
            else
                u12.GraphicsQualitySlider:SetValue(5)
                u12.GraphicsQualitySlider:SetZIndex(1)

                u12.GraphicsQualityLabel.ZIndex = 1
                u12.GraphicsQualitySlider:SetInteractable(false)
                SetGraphicsQuality(Enum.QualityLevel.Automatic.Value, true)
            end
        elseif FastInt ~= 0 then
            u12.GraphicsQualityEnabler:SetSelectionIndex(2)
            setGraphicsToManual(FastInt)
        else
            u12.GraphicsQualityEnabler:SetSelectionIndex(1)
            u12.GraphicsQualitySlider:SetZIndex(1)

            u12.GraphicsQualityLabel.ZIndex = 1
            u12.GraphicsQualitySlider:SetInteractable(false)
            SetGraphicsQuality(Enum.QualityLevel.Automatic.Value, true)
        end

        if u307 then
            (GameSettings:GetPropertyChangedSignal("SavedQualityLevel")):Connect(function()
                -- Line: 815
                -- upvalues: u169 (val), GameSettings (upval)
                u169:show(GameSettings.SavedQualityLevel)
            end)
        end
    end

    local function createReducedMotionOptions()
        -- Line: 821
        -- upvalues: GameSettings (upval), RobloxTranslator (upval), u12 (val), Utility (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        local v1 = 2

        if GameSettings.ReducedMotion then
            v1 = 1
        end

        local v2 = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.ReducedMotion")
        local v3 = RobloxTranslator:FormatByKey("Feature.Accessibility.Description.ReducedMotion")
        local v4 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local v5 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")
        local v6, v7, v8 = Utility:AddNewRow(
            u12,
            v2,
            "Selector",
            {v4, v5},
            v1,
            nil,
            v3
        )
        u12.ReducedMotionFrame = v6
        u12.ReducedMotionLabel = v7
        u12.ReducedMotionMode = v8
        u12.ReducedMotionFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ReducedMotionFrame

        u12.ReducedMotionMode.IndexChanged:connect(function(a1)
            -- Line: 843
            -- upvalues: GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local ReducedMotion = GameSettings.ReducedMotion
            GameSettings.ReducedMotion = a1 == 1

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("reduced_motion", ReducedMotion, GameSettings.ReducedMotion)
            end

            reportSettingsForAnalytics()
        end)
    end

    local function createPlayerNamesEnabledOptions()
        -- Line: 854
        -- upvalues: u952 (upval), RobloxTranslator (upval), FFlagUpdatePeopleNamesSettingCopy (upval)
        -- upvalues: GameSettings (upval), u549 (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        local v1 = if not FFlagUpdatePeopleNamesSettingCopy then
            nil
        else
            RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeopleNames.Description")

        local function GetPlayerNamesEnabledStartIndex() -- Line: 862; upvalues: GameSettings (upval)
            if GameSettings.PlayerNamesEnabled then
                return 1
            end

            return 2
        end

        local On = if not GameSettings.PlayerNamesEnabled then u549.Off else u549.On
        local v2 = if not u952 then
            RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        else
            RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Show")
        local v3 = if not u952 then
            RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")
        else
            RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Hide")
        local v4 = {v2, v3}
        local v5, v6, v7 = Utility:AddNewRow(u12, if not u952 then if not FFlagUpdatePeopleNamesSettingCopy then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PlayerNames") else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeopleNames") else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeoplesNames"), "Selector", v4, On, nil, v1)
        u12.PlayerNamesEnabledFrame = v5
        u12.playerNamesEnabledLabel = v6
        u12.playerNamesEnabledMode = v7
        u12.PlayerNamesEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PlayerNamesEnabledFrame

        u12.playerNamesEnabledMode.IndexChanged:connect(function(a1)
            -- Line: 881
            -- upvalues: GameSettings (upval), reportSettingsChangeForAnalytics (upval)
            -- upvalues: reportSettingsForAnalytics (upval)
            local PlayerNamesEnabled = GameSettings.PlayerNamesEnabled
            GameSettings.PlayerNamesEnabled = a1 == 1

            reportSettingsChangeForAnalytics("player_names_enabled", PlayerNamesEnabled, GameSettings.PlayerNamesEnabled)
            reportSettingsForAnalytics()
        end)
    end

    local function createPreferredTransparencyOptions()
        -- Line: 890
        -- upvalues: GameSettings (upval), RobloxTranslator (upval), u12 (val), Utility (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        local v1 = 10
            - math.clamp(math.floor(GameSettings.PreferredTransparency * 10 + 0.5), 0, 10)
        local v2 = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.PreferredTransparency")
        local v3 = RobloxTranslator:FormatByKey("Feature.Accessibility.Description.PreferredTransparency")
        local v4 = RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTransparency.Transparent")
        local v5 = RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTransparency.Opaque")
        local v6, v7, v8 = Utility:AddNewRow(u12, v2, "Slider", 10, v1, nil, v3, v4, v5)
        u12.PreferredTransparencyFrame = v6
        u12.PreferredTransparencyLabel = v7
        u12.PreferredTransparencySlider = v8
        u12.PreferredTransparencyFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PreferredTransparencyFrame

        u12.PreferredTransparencySlider.ValueChanged:connect(function(a1)
            -- Line: 916
            -- upvalues: GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local v1 = (10 - math.clamp(math.floor(a1), 0, 10)) / 10
            local PreferredTransparency = GameSettings.PreferredTransparency
            GameSettings.PreferredTransparency = v1

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("preferred_transparency", PreferredTransparency, GameSettings.PreferredTransparency)
            end

            reportSettingsForAnalytics()
        end)
    end

    local function createPreferredTextSizeOptions()
        -- Line: 928
        -- upvalues: GameSettings (upval), RobloxTranslator (upval), u12 (val), Utility (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        local EnumItems = Enum.PreferredTextSize:GetEnumItems()
        local v1 = GameSettings.PreferredTextSize.Value - 1
        local v2 = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.PreferredTextSize")
        local v3 = RobloxTranslator:FormatByKey("Feature.Accessibility.Description.PreferredTextSize")
        local v4 = RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTextSize.Default")
        local v5 = RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTextSize.Largest")
        local v6, v7, v8 = Utility:AddNewRow(u12, v2, "Slider", 3, v1, nil, v3, v4, v5)
        u12.PreferredTextSizeFrame = v6
        u12.PreferredTextSizeLabel = v7
        u12.PreferredTextSizeSlider = v8
        u12.PreferredTextSizeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PreferredTextSizeFrame

        u12.PreferredTextSizeSlider.ValueChanged:connect(function(a1)
            -- Line: 953
            -- upvalues: GameSettings (upval), EnumItems (val), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local PreferredTextSize = GameSettings.PreferredTextSize
            GameSettings.PreferredTextSize = EnumItems[a1 + 1]

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("preferred_text_size", PreferredTextSize, GameSettings.PreferredTextSize)
            end

            reportSettingsForAnalytics()
        end)
    end

    local u57 = nil
    local u58 = nil

    local function createUIScaleOptionsImpl()
        -- Line: 966
        -- upvalues: GuiService (upval), u57 (ref), u58 (ref), u12 (val), UserGameSettings (upval), Utility (upval)
        -- upvalues: u121 (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), reportSettingsChangeForAnalytics (upval)
        -- upvalues: reportSettingsForAnalytics (upval)
        local v1
        local AutoUIScaleHundredths = GuiService:GetAutoUIScaleHundredths()
        local RawScreenScale = GuiService:GetRawScreenScale()
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        local v2 = CurrentCamera.ViewportSize.Y * RawScreenScale
            * GuiService:GetEffectiveUIScaleHundredths()
            / 100
        local u23 = math.ceil(100 / RawScreenScale / 25) * 25
        local v3 = math.floor(v2 / (540 * RawScreenScale) * 4) / 4 * 100
        local u35 = math.round((v3 - u23) / 25)

        if u35 <= 0 then
            u57 = nil
            u58 = nil

            if u12.UIScaleModeFrame then
                u12.UIScaleModeFrame:Destroy()

                u12.UIScaleModeFrame = nil
            end

            if u12.UIScaleFrame then
                u12.UIScaleFrame:Destroy()

                u12.UIScaleFrame = nil
            end

            return
        end

        if u12.UIScaleModeFrame and u23 == u57 and v3 == u58 then
            return
        end

        u57 = u23
        u58 = v3

        if u12.UIScaleModeFrame then
            u12.UIScaleModeFrame:Destroy()

            u12.UIScaleModeFrame = nil
        end

        if u12.UIScaleFrame then
            u12.UIScaleFrame:Destroy()

            u12.UIScaleFrame = nil
        end

        local function indexToHundredths(a1) -- Line: 1025; upvalues: u23 (val)
            return u23 + a1 * 25
        end

        local function hundredthsToIndex(a1) -- Line: 1026; upvalues: u23 (val), u35 (val)
            return (math.clamp(math.round((a1 - u23) / 25), 0, u35))
        end

        local UIScaleMultiplierHundredths = UserGameSettings.UIScaleMultiplierHundredths
        local v4 = if not v1 then
            0
        else
            math.clamp(math.round((UIScaleMultiplierHundredths - u23) / 25), 0, u35)
        local v5 = u12
        local v6 = u12
        local v7 = u12
        local v8, v9, v10 = Utility:AddNewRow(
            u12,
            u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleMode"),
            "Selector",
            {
                u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto"),
                (u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeManual")),
            },
            if not (UIScaleMultiplierHundredths ~= 0) then 1 else 2
        )
        v5.UIScaleModeFrame = v8
        v6.UIScaleModeLabel = v9
        v7.UIScaleModeSelector = v10
        u12.UIScaleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleModeFrame
        v5 = u12
        v6 = u12
        v7 = u12
        v8, v9, v10 = Utility:AddNewRow(u12, u121:Format("CoreScripts.InGameMenu.GameSettings.UIScale"), "Slider", u35, v4, nil, nil, u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleSmallest"), (u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleLargest")))
        v5.UIScaleFrame = v8
        v6.UIScaleLabel = v9
        v7.UIScaleSlider = v10
        u12.UIScaleFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleFrame
        u12.UIScaleFrame.Visible = v1

        u12.UIScaleModeSelector.IndexChanged:connect(function(a1)
            -- Line: 1072
            -- upvalues: u12 (upval), AutoUIScaleHundredths (val), u23 (val), u35 (val), GuiService (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local v1 = a1 == 2
            u12.UIScaleFrame.Visible = v1

            if not v1 then
                GuiService:SetUIScaleMultiplier(0)
                reportSettingsChangeForAnalytics("ui_scale_mode", "manual", "auto")
            else
                local v2 = math.clamp(math.round(AutoUIScaleHundredths / 25) * 25, u23, u23 + u35 * 25)
                u12.UIScaleSlider:SetValue((math.clamp(math.round((v2 - u23) / 25), 0, u35)))
                GuiService:SetUIScaleMultiplier(v2)
                reportSettingsChangeForAnalytics("ui_scale_mode", "auto", "manual")
            end

            reportSettingsForAnalytics()
        end)

        u12.UIScaleSlider.ValueChanged:connect(function(a1)
            -- Line: 1090
            -- upvalues: UserGameSettings (upval), u23 (val), GuiService (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local UIScaleMultiplierHundredths = UserGameSettings.UIScaleMultiplierHundredths
            local v1 = u23 + a1 * 25

            GuiService:SetUIScaleMultiplier(v1)
            reportSettingsChangeForAnalytics("ui_scale_value", UIScaleMultiplierHundredths, v1)
            reportSettingsForAnalytics()
        end)
    end

    local function createUIScaleOptions() -- Line: 1104; upvalues: createUIScaleOptionsImpl (val)
        local success, err = pcall(createUIScaleOptionsImpl)

        if not success then
            warn("createUIScaleOptions failed: " .. tostring(err))
        end
    end

    local u61 = nil
    local u62 = false

    local function getUIScaleModeIndex(a1) -- Line: 1114
        if a1.savedHundredths ~= 0 then
            return 2
        end

        return 1
    end

    local function refreshUIScaleRows()
        -- Line: 1118
        -- upvalues: UIScaleOptions (upval), GuiService (upval), u12 (val), u61 (ref), u62 (ref)
        local v1 = UIScaleOptions.get(GuiService)

        if u12.UIScaleModeFrame and v1 then
            local v2

            if u61 and UIScaleOptions.equal(v1, u61) then
                return
            end

            u61 = v1
            local v3 = (if v1.savedHundredths == 0 then 1 else 2) == 2
            local selectedIndex = v1.selectedIndex
            u62 = true
            u12.UIScaleFrame.Visible = v3

            if u12.UIScaleModeSelector:GetSelectedIndex() ~= v2 then
                u12.UIScaleModeSelector:SetSelectionIndex(v2)
            end

            u12.UIScaleSlider:SetEnabledSteps(v1.enabled)
            u12.UIScaleSlider:SetValue(selectedIndex)

            u62 = false
        end
    end

    local function onUIScaleModeChanged(a1)
        -- Line: 1141
        -- upvalues: u62 (ref), u12 (val), UIScaleOptions (upval), GuiService (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), refreshUIScaleRows (val)
        if not u62 and a1 == u12.UIScaleModeSelector:GetSelectedIndex() then
            local v1
            local v2 = a1 == 2
            local v3 = UIScaleOptions.get(GuiService)

            if (if not v3 then nil else UIScaleOptions.valueForMode(v3, v2)) == nil then
                return
            end

            GuiService:SetUIScaleMultiplier(v1)
            reportSettingsChangeForAnalytics("ui_scale_mode", if not v2 then "manual" else "auto", if not v2 then "auto" else "manual")
            refreshUIScaleRows()
        end
    end

    local function onUIScaleSliderChanged(a1)
        -- Line: 1161
        -- upvalues: u62 (ref), UIScaleOptions (upval), GuiService (upval), u12 (val), u61 (ref)
        -- upvalues: reportSettingsChangeForAnalytics (upval), refreshUIScaleRows (val)
        if u62 then
            return
        end

        local v1 = UIScaleOptions.get(GuiService)

        if not v1 then
            return
        end

        local v2 = UIScaleOptions.valueFromSlider(a1, u12.UIScaleSlider:GetValue(), u61, v1)

        if v2 then
            GuiService:SetUIScaleMultiplier(v2)
            reportSettingsChangeForAnalytics("ui_scale_value", v1.savedHundredths, v2)
        end

        refreshUIScaleRows()
    end

    local function createUIScaleRows()
        -- Line: 1183
        -- upvalues: UIScaleOptions (upval), GuiService (upval), u12 (val), Utility (upval), u121 (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), onUIScaleModeChanged (val), onUIScaleSliderChanged (val)
        -- upvalues: refreshUIScaleRows (val)
        local v1 = UIScaleOptions.get(GuiService)

        if not v1 then
            return
        end

        local v2, v3, v4 = Utility:AddNewRow(
            u12,
            u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleMode"),
            "Selector",
            {
                u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto"),
                (u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeManual")),
            },
            if v1.savedHundredths == 0 then 1 else 2,
            nil,
            (u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeDescription"))
        )
        u12.UIScaleModeFrame = v2
        u12.UIScaleModeLabel = v3
        u12.UIScaleModeSelector = v4
        u12.UIScaleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleEngineModeFrame
        v2, v3, v4 = Utility:AddNewRow(u12, u121:Format("CoreScripts.InGameMenu.GameSettings.UIScale"), "Slider", #v1.values, v1.selectedIndex, nil, u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleDescription"), u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleSmallest"), (u121:Format("CoreScripts.InGameMenu.GameSettings.UIScaleLargest")))
        u12.UIScaleFrame = v2
        u12.UIScaleLabel = v3
        u12.UIScaleSlider = v4
        u12.UIScaleFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleEngineFrame

        u12.UIScaleSlider:SetMinStep(1)
        u12.UIScaleModeSelector.IndexChanged:Connect(onUIScaleModeChanged)
        u12.UIScaleSlider.ValueChanged:connect(onUIScaleSliderChanged)
        refreshUIScaleRows()
    end

    local function createUiNavigationKeyBindOptions()
        -- Line: 1221
        -- upvalues: GameSettings (upval), RobloxTranslator (upval), UserInputService (upval), u12 (val)
        -- upvalues: Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), reportSettingsChangeForAnalytics (upval)
        -- upvalues: reportSettingsForAnalytics (upval)
        local u0 = {On = 1, Off = 2}
        local v1 = 2

        if GameSettings.UiNavigationKeyBindEnabled then
            v1 = 1
        end

        local v2 = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.UiNavigationKeyBind")
        local v3 = RobloxTranslator:FormatByKey(
            "Feature.Accessibility.Description.UiNavigationKeyBind",
            {
                uiNavigationKey = UserInputService:GetStringForKeyCode(Enum.KeyCode.BackSlash),
            }
        )
        local v4 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local v5 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")
        local v6 = u12
        local v7 = u12
        local v8 = u12
        local v9, v10, v11 = Utility:AddNewRow(
            u12,
            v2,
            "Selector",
            {v4, v5},
            v1,
            nil,
            v3
        )
        v6.UiNavigationKeyBindEnabledFrame = v9
        v7.UiNavigationKeyBindEnabledLabel = v10
        v8.UiNavigationKeyBindEnabledMode = v11
        u12.UiNavigationKeyBindEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UiNavigationKeyBindEnabledFrame

        u12.UiNavigationKeyBindEnabledMode.IndexChanged:connect(function(a1)
            -- Line: 1252
            -- upvalues: GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local UiNavigationKeyBindEnabled = GameSettings.UiNavigationKeyBindEnabled
            GameSettings.UiNavigationKeyBindEnabled = a1 == 1

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("ui_navigation_key_bind_enabled", UiNavigationKeyBindEnabled, GameSettings.UiNavigationKeyBindEnabled)
            end

            reportSettingsForAnalytics()
        end)

        local function updateUiNavigationKeyBindVisibility()
            -- Line: 1265
            -- upvalues: UserInputService (upval), u12 (upval), GameSettings (upval)
            local KeyboardEnabled = UserInputService.KeyboardEnabled

            if u12.UiNavigationKeyBindEnabledFrame then
                u12.UiNavigationKeyBindEnabledFrame.Visible = KeyboardEnabled

                if KeyboardEnabled then
                    u12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(if not GameSettings.UiNavigationKeyBindEnabled then 2 else 1)
                    return
                end

                u12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(2)

                GameSettings.UiNavigationKeyBindEnabled = false
            end
        end

        local KeyboardEnabled = UserInputService.KeyboardEnabled

        if u12.UiNavigationKeyBindEnabledFrame then
            u12.UiNavigationKeyBindEnabledFrame.Visible = KeyboardEnabled

            if not KeyboardEnabled then
                u12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(u0.Off)

                GameSettings.UiNavigationKeyBindEnabled = false
            else
                u12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(GameSettings.UiNavigationKeyBindEnabled and u0.On or u0.Off)
            end
        end

        ;(UserInputService:GetPropertyChangedSignal("KeyboardEnabled")):Connect(function()
            -- Line: 1280
            -- upvalues: UserInputService (upval), u12 (upval), GameSettings (upval), u0 (val)
            local KeyboardEnabled = UserInputService.KeyboardEnabled

            if u12.UiNavigationKeyBindEnabledFrame then
                u12.UiNavigationKeyBindEnabledFrame.Visible = KeyboardEnabled

                if KeyboardEnabled then
                    u12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(GameSettings.UiNavigationKeyBindEnabled and u0.On or u0.Off)
                    return
                end

                u12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(u0.Off)

                GameSettings.UiNavigationKeyBindEnabled = false
            end
        end)
    end

    local function createPerformanceStatsOptions()
        -- Line: 1285
        -- upvalues: u12 (val), GameSettings (upval), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: Create (upval), Theme (upval), u282 (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        local v1 = u12
        local v2 = u12
        local v3 = u12
        u12.PerformanceStatsFrame = nil
        v1.PerformanceStatsLabel = nil
        v2.PerformanceStatsMode = nil
        v3.PerformanceStatsOverrideText = nil

        function GetDesiredPerformanceStatsIndex() -- Line: 1291; upvalues: GameSettings (upval)
            if GameSettings.PerformanceStatsVisible then
                return 1
            end

            return 2
        end

        local v4 = GetDesiredPerformanceStatsIndex()
        v1 = u12
        v2 = u12
        v3 = u12
        local v5, v6, v7 = Utility:AddNewRow(
            u12,
            "Performance Stats",
            "Selector",
            {"On", "Off"},
            v4
        )
        v1.PerformanceStatsFrame = v5
        v2.PerformanceStatsLabel = v6
        v3.PerformanceStatsMode = v7
        u12.PerformanceStatsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PerformanceStatsFrame
        v1 = u12
        local TextLabel = Create("TextLabel")
        v3 = {
            Name = "PerformanceStatsLabel",
            Text = "Set by Developer",
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 2,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
            FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
        }
        v5 = if not u282 then UDim2.new(0, 200, 1, 0) else UDim2.new(0.6, 0, 1, 0)
        v3.Size = v5
        v5 = if not u282 then UDim2.new(1, -350, 0, 0) else UDim2.new(1, 0, 0.5, 0)
        v3.Position = v5
        v3.AnchorPoint = if not u282 then nil else Vector2.new(1, 0.5)
        v3.Parent = u12.PerformanceStatsFrame
        v1.PerformanceStatsOverrideText = TextLabel(v3)

        u12.PerformanceStatsMode.IndexChanged:connect(function(a1)
            -- Line: 1320
            -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), GameSettings (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local PerformanceStatsVisible = nil

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                PerformanceStatsVisible = GameSettings.PerformanceStatsVisible
            end

            if a1 ~= 1 then
                GameSettings.PerformanceStatsVisible = false
            else
                GameSettings.PerformanceStatsVisible = true
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("show_performance_stats", PerformanceStatsVisible, GameSettings.PerformanceStatsVisible)
            end

            reportSettingsForAnalytics()
        end)

        GameSettings.PerformanceStatsVisibleChanged:connect(function() -- Line: 1342; upvalues: u12 (upval)
            local v1 = GetDesiredPerformanceStatsIndex()

            if v1 ~= u12.PerformanceStatsMode.CurrentIndex then
                u12.PerformanceStatsMode:SetSelectionIndex(v1)
            end
        end)
    end

    local function createWebServerInformationRow()
        -- Line: 1352
        -- upvalues: u12 (val), Utility (upval), u294 (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), TouchEnabled (upval)
        -- upvalues: Create (upval), Theme (upval)
        local v1, v2, v3 = Utility:AddNewRow(u12, "MicroProfiler Information", "TextBox", nil, nil, 5, nil, nil, nil, if not u294 then nil else false)
        u12.InformationFrame = v1
        u12.InformationLabel = v2
        u12.InformationTextBox = v3
        u12.InformationFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.InformationFrame
        u12.InformationFrame.Position = UDim2.new(0.5, 0, 0.5, 0)

        if not TouchEnabled then
            u12.InformationText = Create("TextLabel")({
                Name = "InformationLabel",
                Text = "Information Loading",
                BackgroundTransparency = 1,
                Visible = true,
                ZIndex = 2,
                Font = Theme.font(Enum.Font.SourceSans),
                FontSize = Theme.fontSize(Enum.FontSize.Size14),
                Size = UDim2.new(0, 800, 1, 0),
                Position = UDim2.new(1, -650, 0, 20),
                Parent = u12.InformationFrame,
            })
        else
            u12.InformationText = Create("TextLabel")({
                Name = "InformationLabel",
                Text = "Information Loading",
                BackgroundTransparency = 1,
                Visible = true,
                ZIndex = 2,
                Font = Theme.font(Enum.Font.SourceSans),
                FontSize = Theme.fontSize(Enum.FontSize.Size18),
                Size = UDim2.new(0, 800, 1, 0),
                Position = UDim2.new(0, 5, 0, 0),
                Parent = u12.InformationFrame,
            })
        end

        return u12.InformationFrame, u12.InformationText
    end

    local function createMicroProfilerOptions()
        -- Line: 1392
        -- upvalues: u12 (val), GameSettings (upval), createWebServerInformationRow (val), u819 (upval)
        -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), u813 (upval)
        -- upvalues: isInExperienceUIVREnabled (upval), isSpatial (upval), RbxAnalyticsService (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        -- upvalues: RobloxTranslator (upval), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        local v1 = u12
        local v2 = u12
        local v3 = u12
        u12.MicroProfilerFrame = nil
        v1.MicroProfilerLabel = nil
        v2.MicroProfilerMode = nil
        v3.MicroProfilerOverrideText = nil

        local function tryContentLabel()
            -- Line: 1397
            -- upvalues: GameSettings (upval), u12 (upval), createWebServerInformationRow (upval)
            local MicroProfilerWebServerPort = GameSettings.MicroProfilerWebServerPort

            if MicroProfilerWebServerPort == 0 then
                return false
            end

            local v1 = u12
            local v2 = u12
            local v3, v4 = createWebServerInformationRow()
            v1.InformationFrame = v3
            v2.InformationText = v4
            u12.InformationText.Text = GameSettings.MicroProfilerWebServerIP .. MicroProfilerWebServerPort

            return true
        end

        local function setMicroProfilerIndex(a1)
            -- Line: 1409
            -- upvalues: GameSettings (upval), u12 (upval), u819 (upval)
            -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), createWebServerInformationRow (upval)
            -- upvalues: u813 (upval), isInExperienceUIVREnabled (upval), isSpatial (upval), RbxAnalyticsService (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local function hideContentLabel() -- Line: 1410; upvalues: GameSettings (upval), u12 (upval)
                GameSettings.MicroProfilerWebServerEnabled = false

                if u12.InformationFrame or u12.InformationText then
                    u12.InformationFrame.Visible = false
                    u12.InformationFrame.Parent = nil
                    u12.InformationText.Parent = nil
                    u12.InformationFrame = nil
                    u12.InformationText = nil
                end
            end

            local v1 = nil
            local MicroProfilerWebServerEnabled = nil
            local MicroProfilerWebServerEnabled_2 = nil

            if u819 then
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    v1 = "webserver"
                    MicroProfilerWebServerEnabled = GameSettings.MicroProfilerWebServerEnabled
                end

                if a1 ~= 1 then
                    GameSettings.MicroProfilerWebServerEnabled = false

                    if u12.InformationFrame or u12.InformationText then
                        u12.InformationFrame.Visible = false
                        u12.InformationFrame.Parent = nil
                        u12.InformationText.Parent = nil
                        u12.InformationFrame = nil
                        u12.InformationText = nil
                    end
                else
                    local MicroProfilerWebServerPort, v2, v3, v4, v5, v6
                    GameSettings.MicroProfilerWebServerEnabled = true
                    local v7 = 30

                    while v7 >= 1 do
                        MicroProfilerWebServerPort = GameSettings.MicroProfilerWebServerPort

                        if MicroProfilerWebServerPort == 0 then
                            v4 = false
                        else
                            v5 = u12
                            v6 = u12
                            v2, v3 = createWebServerInformationRow()
                            v5.InformationFrame = v2
                            v6.InformationText = v3
                            u12.InformationText.Text = GameSettings.MicroProfilerWebServerIP
                                .. MicroProfilerWebServerPort
                            v4 = true
                        end

                        if v4 then
                            break
                        end

                        v7 = v7 - 1
                        wait(0.1)
                    end

                    if v7 <= 0 then
                        u12.MicroProfilerMode:SetSelectionIndex(2)

                        GameSettings.MicroProfilerWebServerEnabled = false

                        if u12.InformationFrame or u12.InformationText then
                            u12.InformationFrame.Visible = false
                            u12.InformationFrame.Parent = nil
                            u12.InformationText.Parent = nil
                            u12.InformationFrame = nil
                            u12.InformationText = nil
                        end
                    end
                end

                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    MicroProfilerWebServerEnabled_2 = GameSettings.MicroProfilerWebServerEnabled
                end
            elseif u813 or isInExperienceUIVREnabled and isSpatial() then
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    v1 = "regular"
                    MicroProfilerWebServerEnabled = GameSettings.OnScreenProfilerEnabled
                end

                GameSettings.OnScreenProfilerEnabled = a1 == 1

                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    MicroProfilerWebServerEnabled_2 = GameSettings.OnScreenProfilerEnabled
                end
            end

            RbxAnalyticsService:ReportCounter("MicroprofilerSettingsPressed")

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics(
                    "microprofiler_enabled",
                    MicroProfilerWebServerEnabled,
                    MicroProfilerWebServerEnabled_2,
                    {microprofiler_type = v1}
                )
            end

            reportSettingsForAnalytics()
        end

        local function GetDesiredWebServerIndex()
            -- Line: 1483
            -- upvalues: u819 (upval), GameSettings (upval), u813 (upval), isInExperienceUIVREnabled (upval)
            -- upvalues: isSpatial (upval)
            if u819 then
                if GameSettings.MicroProfilerWebServerEnabled then
                    return 1
                end

                return 2
            end

            if u813 then
                if GameSettings.OnScreenProfilerEnabled then
                    return 1
                end

                return 2
            end

            if isInExperienceUIVREnabled and isSpatial() then
                if GameSettings.OnScreenProfilerEnabled then
                    return 1
                end

                return 2
            end

            return 2
        end

        v3 = if not u819 then
            if u813 then
                if not GameSettings.OnScreenProfilerEnabled then 2 else 1
            else
                if not isInExperienceUIVREnabled then
                    2
                else
                    if not isSpatial() then
                        2
                    else
                        if not GameSettings.OnScreenProfilerEnabled then 2 else 1
        else
            if not GameSettings.MicroProfilerWebServerEnabled then 2 else 1
        local v4 = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MicroProfiler")
        local v5 = u12
        local v6 = u12
        local v7 = u12
        local v8, v9, v10 = Utility:AddNewRow(
            u12,
            v4,
            "Selector",
            {"On", "Off"},
            v3
        )
        v5.MicroProfilerFrame = v8
        v6.MicroProfilerLabel = v9
        v7.MicroProfilerMode = v10
        u12.MicroProfilerFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MicroProfilerFrame
        local MicroProfilerWebServerPort = GameSettings.MicroProfilerWebServerPort

        if MicroProfilerWebServerPort ~= 0 then
            v6 = u12
            v7 = u12
            v8, v9 = createWebServerInformationRow()
            v6.InformationFrame = v8
            v7.InformationText = v9
            u12.InformationText.Text = GameSettings.MicroProfilerWebServerIP .. MicroProfilerWebServerPort
        end

        local u64 = false
        ;(GameSettings:GetPropertyChangedSignal("OnScreenProfilerEnabled")):Connect(function()
            -- Line: 1512
            -- upvalues: u64 (ref), GameSettings (upval), u12 (upval)
            u64 = true

            if GameSettings.OnScreenProfilerEnabled then
                u12.MicroProfilerMode:SetSelectionIndex(1)
                return
            end

            u12.MicroProfilerMode:SetSelectionIndex(2)
        end)

        u12.MicroProfilerMode.IndexChanged:connect(function(...)
            -- Line: 1522
            -- upvalues: u64 (ref), setMicroProfilerIndex (val)
            if u64 then
                u64 = false
                return
            end

            setMicroProfilerIndex(...)
        end)
    end

    local function createCameraModeOptions(a1)
        -- Line: 1533
        -- upvalues: u12 (val), GameSettings (upval), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), u17 (val)
        -- upvalues: Create (upval), Theme (upval), u282 (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), LocalPlayer (upval)
        -- upvalues: UserInputService (upval), CoreUtility (upval), u533 (upval), VRService (upval)
        -- upvalues: GetFFlagAlwaysShowVRToggle (upval), getAppFeaturePolicies (upval), RobloxTranslator (upval)
        -- upvalues: Constants (upval), u535 (upval), u540 (upval), u532 (upval), u531 (upval)
        local v1
        local v2 = u12
        local v3 = u12
        local v4 = u12
        u12.ShiftLockFrame = nil
        v2.ShiftLockLabel = nil
        v3.ShiftLockMode = nil
        v4.ShiftLockOverrideText = nil
        local v5 = 2

        if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch then
            v5 = 1
        end

        v2 = u12
        v3 = u12
        v4 = u12
        local v6, v7, v8 = Utility:AddNewRow(
            u12,
            "Shift Lock Switch",
            "Selector",
            {"On", "Off"},
            v5
        )
        v2.ShiftLockFrame = v6
        v3.ShiftLockLabel = v7
        v4.ShiftLockMode = v8
        u12.ShiftLockFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ShiftLockFrame
        u17[u12.ShiftLockFrame] = true
        v2 = u12
        local TextLabel = Create("TextLabel")
        v4 = {
            Name = "ShiftLockOverrideLabel",
            Text = "Set by Developer",
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 2,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
            FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
        }
        v6 = if not u282 then UDim2.new(0, 200, 1, 0) else UDim2.new(0.6, 0, 1, 0)
        v4.Size = v6
        v6 = if not u282 then UDim2.new(1, -350, 0, 0) else UDim2.new(1, 0, 0.5, 0)
        v4.Position = v6
        v4.AnchorPoint = if not u282 then nil else Vector2.new(1, 0.5)
        v4.Parent = u12.ShiftLockFrame
        v2.ShiftLockOverrideText = TextLabel(v4)

        u12.ShiftLockMode.IndexChanged:connect(function(a1)
            -- Line: 1564
            -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), GameSettings (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local v1 = nil

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                v1 = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
            end

            if a1 ~= 1 then
                GameSettings.ControlMode = Enum.ControlMode.Classic
            else
                GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("shift_lock_enabled", v1, GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch)
            end

            reportSettingsForAnalytics()
        end)

        local function setShiftLockSelectorVisible(a1)
            -- Line: 1586
            -- upvalues: LocalPlayer (upval), u12 (upval)
            -- types: a1: boolean
            local DevEnableMouseLock = a1 and LocalPlayer.DevEnableMouseLock

            if u12.ShiftLockMode then
                u12.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
                u12.ShiftLockMode:SetInteractable(DevEnableMouseLock)
            end
        end

        local function applyDevOverrideShiftLockSelector() -- Line: 1594; upvalues: LocalPlayer (upval), u12 (upval)
            local v1 = not LocalPlayer.DevEnableMouseLock

            if u12.ShiftLockOverrideText then
                u12.ShiftLockOverrideText.Visible = v1
                local DevEnableMouseLock = not v1 and LocalPlayer.DevEnableMouseLock

                if u12.ShiftLockMode then
                    u12.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
                    u12.ShiftLockMode:SetInteractable(DevEnableMouseLock)
                end
            end
        end

        local function updateShiftLockVisibility()
            -- Line: 1602
            -- upvalues: UserInputService (upval), u12 (upval), LocalPlayer (upval)
            local MouseEnabled = UserInputService.MouseEnabled and UserInputService.KeyboardEnabled

            if u12.ShiftLockFrame then
                u12.ShiftLockFrame.Visible = MouseEnabled
            end

            local v1 = not LocalPlayer.DevEnableMouseLock

            if u12.ShiftLockOverrideText then
                u12.ShiftLockOverrideText.Visible = v1
                local DevEnableMouseLock = not v1 and LocalPlayer.DevEnableMouseLock

                if u12.ShiftLockMode then
                    u12.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
                    u12.ShiftLockMode:SetInteractable(DevEnableMouseLock)
                end
            end
        end

        local MouseEnabled = UserInputService.MouseEnabled and UserInputService.KeyboardEnabled

        if u12.ShiftLockFrame then
            u12.ShiftLockFrame.Visible = MouseEnabled
        end

        v7 = not LocalPlayer.DevEnableMouseLock

        if u12.ShiftLockOverrideText then
            u12.ShiftLockOverrideText.Visible = v7
            local DevEnableMouseLock = not v7 and LocalPlayer.DevEnableMouseLock

            if u12.ShiftLockMode then
                u12.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
                u12.ShiftLockMode:SetInteractable(DevEnableMouseLock)
            end
        end

        ;(UserInputService:GetPropertyChangedSignal("MouseEnabled")):Connect(function()
            -- Line: 1612
            -- upvalues: UserInputService (upval), u12 (upval), LocalPlayer (upval)
            local MouseEnabled = UserInputService.MouseEnabled and UserInputService.KeyboardEnabled

            if u12.ShiftLockFrame then
                u12.ShiftLockFrame.Visible = MouseEnabled
            end

            local v1 = not LocalPlayer.DevEnableMouseLock

            if u12.ShiftLockOverrideText then
                u12.ShiftLockOverrideText.Visible = v1
                local DevEnableMouseLock = not v1 and LocalPlayer.DevEnableMouseLock

                if u12.ShiftLockMode then
                    u12.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
                    u12.ShiftLockMode:SetInteractable(DevEnableMouseLock)
                end
            end
        end)

        ;(UserInputService:GetPropertyChangedSignal("KeyboardEnabled")):Connect(function()
            -- Line: 1616
            -- upvalues: UserInputService (upval), u12 (upval), LocalPlayer (upval)
            local MouseEnabled = UserInputService.MouseEnabled and UserInputService.KeyboardEnabled

            if u12.ShiftLockFrame then
                u12.ShiftLockFrame.Visible = MouseEnabled
            end

            local v1 = not LocalPlayer.DevEnableMouseLock

            if u12.ShiftLockOverrideText then
                u12.ShiftLockOverrideText.Visible = v1
                local DevEnableMouseLock = not v1 and LocalPlayer.DevEnableMouseLock

                if u12.ShiftLockMode then
                    u12.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
                    u12.ShiftLockMode:SetInteractable(DevEnableMouseLock)
                end
            end
        end)

        function cameraModeIsUserChoice() -- Line: 1622; upvalues: UserInputService (upval), LocalPlayer (upval)
            if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                return LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice
            end

            return LocalPlayer.DevComputerCameraMode
                == Enum.DevComputerCameraMovementMode.UserChoice
        end

        function setCameraModeVisible(a1) -- Line: 1631; upvalues: u12 (upval)
            if u12.CameraMode then
                u12.CameraMode.SelectorFrame.Visible = a1
                u12.CameraMode:SetInteractable(a1)

                u12.CameraModeOverrideText.Visible = not a1
            end
        end

        local u172 = CoreUtility.waitForChildOfClass(LocalPlayer, "PlayerScripts")
        local u173 = {}
        local u174 = {}

        local function updateCurrentCameraMovementIndex(a1)
            -- Line: 1645
            -- upvalues: u174 (ref), u173 (ref), UserInputService (upval)
            -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), GameSettings (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval)
            local u1 = nil

            if pcall(function() -- Line: 1647; upvalues: u1 (ref), u174 (upval), u173 (upval), a1 (val)
                    u1 = u174[u173[a1]]
                end)
                and u1 ~= nil then
                local v1
                local Value = nil

                if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                        Value = GameSettings.ComputerCameraMovementMode.Value
                    end

                    v1 = GameSettings.ComputerCameraMovementMode.Value ~= u1
                    GameSettings.ComputerCameraMovementMode = u1
                else
                    if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                        Value = GameSettings.TouchCameraMovementMode.Value
                    end

                    v1 = GameSettings.TouchCameraMovementMode.Value ~= u1
                    GameSettings.TouchCameraMovementMode = u1
                end

                if GetFFlagEnableExplicitSettingsChangeAnalytics() and v1 then
                    reportSettingsChangeForAnalytics("camera_mode", Value, u1)
                end

                return v1
            end

            return false
        end

        local function updateCameraMovementModes()
            -- Line: 1681
            -- upvalues: u172 (val), UserInputService (upval), u173 (ref), u174 (ref), u533 (upval), u12 (upval)
            -- upvalues: GameSettings (upval), updateCurrentCameraMovementIndex (val)
            local Name, v1
            local v2 = {}

            if u172 then
                v2 = if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                    u172:GetRegisteredComputerCameraMovementModes()
                else
                    u172:GetRegisteredTouchCameraMovementModes()
            end

            u173 = {}
            u174 = {}

            if #v2 <= 0 then
                setCameraModeVisible(false)
                return
            end

            local v3 = #v2

            for i = 1, v3 do
                v1 = v2[i]
                Name = v1.Name

                if Name == "Default" then
                    Name = if not (UserInputService.PreferredInput
                        == Enum.PreferredInput.Touch) then
                        u533.DEFAULT_CLASSIC
                    else
                        u533.DEFAULT_FOLLOW
                end

                u173[#u173 + 1] = Name
                u174[Name] = v1.Value
            end

            if u12.CameraMode then
                local v4 = u173
                u12.CameraMode:UpdateOptions(v4)
            end

            local Value = if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
                GameSettings.ComputerCameraMovementMode.Value
            else
                GameSettings.TouchCameraMovementMode.Value

            if Value > -1 then
                local v5

                if v5
                    or GameSettings.ComputerCameraMovementMode
                        ~= Enum.ComputerCameraMovementMode.CameraToggle then
                    Value = Value + 1
                end

                updateCurrentCameraMovementIndex(Value)
                u12.CameraMode:SetSelectionIndex(Value)
            end

            setCameraModeVisible(cameraModeIsUserChoice())
        end

        local v9 = u12
        local v10 = u12
        local v11 = u12
        local v12, v13, v14 = Utility:AddNewRow(u12, "Camera Mode", "Selector", u173, 1)
        v9.CameraModeFrame = v12
        v10.CameraModeLabel = v13
        v11.CameraMode = v14
        u12.CameraModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.CameraModeFrame
        u17[u12.CameraMode] = true
        u12.CameraModeOverrideText = Create("TextLabel")({
            Name = "CameraDevOverrideLabel",
            Text = "Set by Developer",
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 2,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
            FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
            Size = UDim2.new(0.6, 0, 1, 0),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            Parent = u12.CameraModeFrame,
        })

        if u172 then
            u172.TouchCameraMovementModeRegistered:connect(function(a1)
                -- Line: 1767
                -- upvalues: UserInputService (upval), updateCameraMovementModes (val)
                if UserInputService.TouchEnabled then
                    updateCameraMovementModes()
                end
            end)

            u172.ComputerCameraMovementModeRegistered:connect(function(a1)
                -- Line: 1773
                -- upvalues: UserInputService (upval), updateCameraMovementModes (val)
                if UserInputService.MouseEnabled then
                    updateCameraMovementModes()
                end
            end)
        end

        ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
            -- Line: 1780
            -- upvalues: updateCameraMovementModes (val)
            updateCameraMovementModes()
        end)

        local u260 = false
        u12.CameraMode.IndexChanged:connect(function(a1)
            -- Line: 1785
            -- upvalues: updateCurrentCameraMovementIndex (val), u260 (ref), reportSettingsForAnalytics (upval)
            if updateCurrentCameraMovementIndex(a1) then
                if u260 then
                    reportSettingsForAnalytics()
                end

                u260 = true
            end
        end)

        updateCameraMovementModes()

        local u271 = false

        local function createVROption()
            -- Line: 1801
            -- upvalues: u271 (ref), GameSettings (upval), u12 (upval), Utility (upval)
            -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), reportSettingsChangeForAnalytics (upval)
            if not u271 then
                local v1, v2
                u271 = true
                local u12_2 = if not GameSettings.VREnabled then
                    {"On (restart pending)", "Off"}
                else
                    {"On", "Off (restart pending)"}
                local v3 = u12
                local v4 = u12
                local v5 = u12
                local v6 = Utility
                local v7 = if not GameSettings.VREnabled then 2 else 1
                v6, v1, v2 = v6:AddNewRow(u12, "VR", "Selector", u12_2, v7)
                v3.VREnabledFrame = v6
                v4.VREnabledLabel = v1
                v5.VREnabledSelector = v2
                u12.VREnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VREnabledFrame

                u12.VREnabledSelector.IndexChanged:connect(function(a1)
                    -- Line: 1816
                    -- upvalues: GameSettings (upval), u12_2 (ref), reportSettingsChangeForAnalytics (upval)
                    local v1 = {On = {Name = "On", Value = 1}, Off = {Name = "Off", Value = 2}}
                    local v2 = a1 == v1.On.Value

                    if GameSettings.VREnabled ~= v2 then
                        GameSettings.VREnabled = v2
                        local v3 = u12_2[v1.On.Value]
                        local v4 = u12_2[a1]

                        if v4 == u12_2[v1.On.Value] then
                            v3 = u12_2[v1.Off.Value]
                        end

                        reportSettingsChangeForAnalytics("vr_mode", v3, v4)
                    end
                end)
            end
        end

        if not GetFFlagAlwaysShowVRToggle()
            or not getAppFeaturePolicies().getIsLinkedVRModeAvailable() then
            if VRService.VREnabled then
                GameSettings.HasEverUsedVR = true
                createVROption()
            elseif GameSettings.HasEverUsedVR then
                createVROption()
            end

            ;(VRService:GetPropertyChangedSignal("VREnabled")):connect(function()
                -- Line: 1835
                -- upvalues: VRService (upval), GameSettings (upval), createVROption (val)
                if VRService.VREnabled then
                    GameSettings.HasEverUsedVR = true
                    createVROption()

                    return
                end

                if GameSettings.HasEverUsedVR then
                    createVROption()
                end
            end)
        else
            createVROption()
        end

        local u304 = {}
        local u305 = {}
        local u306 = {}
        local u307 = {}

        local function u393(a1) -- Line: 1860; types: a1: boolean
        end

        local function setMovementModeVisible(a1) -- Line: 1864; upvalues: u12 (upval), u304 (ref)
            if u12.MovementMode then
                local v1 = a1 and #u304 > 0
                u12.MovementMode.SelectorFrame.Visible = v1

                u12.MovementMode:SetInteractable(v1)

                u12.MovementModeOverrideText.Visible = not v1
            end
        end

        if a1 then
            local u327 = CoreUtility.waitForChildOfClass(LocalPlayer, "PlayerScripts")

            local function getDisplayName(a1)
                -- Line: 1878
                -- upvalues: UserInputService (upval), RobloxTranslator (upval), Constants (upval), u535 (upval)
                -- upvalues: u540 (upval)
                local v1 = a1

                if a1 == "Default" then
                    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                        return (RobloxTranslator:FormatByKey(Constants.MovementModeDynamicThumbstickKey))
                    end

                    return u535.DEFAULT_KEYBOARD
                end

                if a1 == "KeyboardMouse" then
                    return "Keyboard + Mouse"
                end

                if a1 == "ClickToMove" then
                    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                        return u535.TAP_TO_MOVE
                    end

                    return u535.CLICK_TO_MOVE
                end

                if a1 == "DynamicThumbstick" then
                    return "Dynamic Thumbstick"
                end

                if a1 == "Thumbstick" then
                    v1 = u540
                end

                return v1
            end

            v1 = u12
            local v15 = u12
            local v16 = u12
            local v17, v18, v19 = Utility:AddNewRow(
                u12,
                "Movement Mode",
                "Selector",
                {},
                1
            )
            v1.MovementModeFrame = v17
            v15.MovementModeLabel = v18
            v16.MovementMode = v19
            u12.MovementModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MovementModeFrame
            u17[u12.MovementMode] = true
            u12.MovementModeOverrideText = Create("TextLabel")({
                Name = "MovementDevOverrideLabel",
                Text = "Set by Developer",
                BackgroundTransparency = 1,
                Visible = false,
                ZIndex = 2,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
                FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
                Size = UDim2.new(0.6, 0, 1, 0),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                Parent = u12.MovementModeFrame,
            })

            local function setMovementMode(a1)
                -- Line: 1919
                -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), GameSettings (upval)
                -- upvalues: reportSettingsChangeForAnalytics (upval)
                local TouchMovementMode = nil

                if a1.EnumType ~= Enum.TouchMovementMode then
                    if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                        TouchMovementMode = GameSettings.ComputerMovementMode
                    end

                    GameSettings.ComputerMovementMode = a1
                else
                    if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                        TouchMovementMode = GameSettings.TouchMovementMode
                    end

                    GameSettings.TouchMovementMode = a1
                end

                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    reportSettingsChangeForAnalytics("movement_mode", TouchMovementMode, a1)
                end
            end

            function u393(a1)
                -- Line: 1936
                -- upvalues: LocalPlayer (upval), u12 (upval), u304 (ref)
                -- types: a1: boolean
                local v1 = if not a1 then
                    LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
                else
                    LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice

                if u12.MovementMode then
                    local v2 = v1 and #u304 > 0
                    u12.MovementMode.SelectorFrame.Visible = v2

                    u12.MovementMode:SetInteractable(v2)

                    u12.MovementModeOverrideText.Visible = not v2
                end

                if u12.MovementModeOverrideText then
                    u12.MovementModeOverrideText.Visible = not v1
                end
            end

            local function updateMovementModes()
                -- Line: 1948
                -- upvalues: UserInputService (upval), u327 (val), u304 (ref), u305 (ref), u306 (ref), u307 (ref)
                -- upvalues: u12 (upval), RobloxTranslator (upval), Constants (upval), u535 (upval), u540 (upval)
                -- upvalues: GameSettings (upval), setMovementMode (val), u393 (ref)
                local DEFAULT_KEYBOARD, Name, v1
                local v2 = UserInputService.PreferredInput == Enum.PreferredInput.Touch

                if u327 then
                    u304 = if not v2 then
                        u327:GetRegisteredComputerMovementModes()
                    else
                        u327:GetRegisteredTouchMovementModes()
                end

                u305 = {}
                u306 = {}
                u307 = {}

                if #u304 <= 0 then
                    if u12.MovementMode then
                        u12.MovementMode.SelectorFrame.Visible = false
                        u12.MovementMode:SetInteractable(false)

                        u12.MovementModeOverrideText.Visible = true
                    end

                    return
                end

                if u12.MovementMode then
                    local v3 = #u304 > 0
                    u12.MovementMode.SelectorFrame.Visible = v3

                    u12.MovementMode:SetInteractable(v3)

                    u12.MovementModeOverrideText.Visible = not v3
                end

                local v4 = nil
                local v5 = nil

                for i, j in u304, v4, v5 do
                    u306[i] = j
                    v1 = u307
                    Name = j.Name
                    DEFAULT_KEYBOARD = Name

                    if Name ~= "Default" then
                        if Name == "KeyboardMouse" then
                            DEFAULT_KEYBOARD = "Keyboard + Mouse"
                        elseif Name == "ClickToMove" then
                            DEFAULT_KEYBOARD = if not (UserInputService.PreferredInput
                                == Enum.PreferredInput.Touch) then
                                u535.CLICK_TO_MOVE
                            else
                                u535.TAP_TO_MOVE
                        elseif Name == "DynamicThumbstick" then
                            DEFAULT_KEYBOARD = "Dynamic Thumbstick"
                        elseif Name == "Thumbstick" then
                            DEFAULT_KEYBOARD = u540
                        end
                    else
                        DEFAULT_KEYBOARD = if not (UserInputService.PreferredInput
                            == Enum.PreferredInput.Touch) then
                            u535.DEFAULT_KEYBOARD
                        else
                            RobloxTranslator:FormatByKey(Constants.MovementModeDynamicThumbstickKey)
                    end

                    v1[i] = DEFAULT_KEYBOARD
                    u305[j] = i
                end

                if u12.MovementMode then
                    v5 = u307
                    u12.MovementMode:UpdateOptions(v5)
                end

                local TouchMovementMode = if not v2 then
                    GameSettings.ComputerMovementMode
                else
                    GameSettings.TouchMovementMode

                if TouchMovementMode then
                    setMovementMode(TouchMovementMode)
                    u12.MovementMode:SetSelectionIndex(u305[TouchMovementMode])
                end

                u393(v2)
            end

            updateMovementModes()

            if u327 then
                u327.TouchMovementModeRegistered:connect(function(a1)
                    -- Line: 1992
                    -- upvalues: UserInputService (upval), updateMovementModes (val)
                    if UserInputService.TouchEnabled then
                        updateMovementModes()
                    end
                end)

                u327.ComputerMovementModeRegistered:connect(function(a1)
                    -- Line: 1998
                    -- upvalues: UserInputService (upval), updateMovementModes (val)
                    if UserInputService.MouseEnabled then
                        updateMovementModes()
                    end
                end)
            end

            ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
                -- Line: 2005
                -- upvalues: updateMovementModes (val)
                updateMovementModes()
            end)

            u12.MovementMode.IndexChanged:connect(function(a1)
                -- Line: 2009
                -- upvalues: setMovementMode (val), u306 (ref), reportSettingsForAnalytics (upval)
                setMovementMode(u306[a1])
                reportSettingsForAnalytics()
            end)
        end

        if if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
            LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice
        else
            LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice then
            u12.CameraModeOverrideText.Visible = false
            setCameraModeVisible(true)
        else
            u12.CameraModeOverrideText.Visible = true
            setCameraModeVisible(false)
        end

        local v20 = if not v14 then
            LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
        else
            LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice

        if u12.MovementModeOverrideText then
            if v20 then
                u12.MovementModeOverrideText.Visible = false

                if u12.MovementMode then
                    v1 = #u304 > 0
                    u12.MovementMode.SelectorFrame.Visible = v1

                    u12.MovementMode:SetInteractable(v1)

                    u12.MovementModeOverrideText.Visible = not v1
                end
            else
                u12.MovementModeOverrideText.Visible = true

                if u12.MovementMode then
                    u12.MovementMode.SelectorFrame.Visible = false
                    u12.MovementMode:SetInteractable(false)

                    u12.MovementModeOverrideText.Visible = true
                end
            end
        end

        v1 = not LocalPlayer.DevEnableMouseLock

        if u12.ShiftLockOverrideText then
            u12.ShiftLockOverrideText.Visible = v1
            local DevEnableMouseLock_2 = not v1 and LocalPlayer.DevEnableMouseLock

            if u12.ShiftLockMode then
                u12.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock_2
                u12.ShiftLockMode:SetInteractable(DevEnableMouseLock_2)
            end
        end

        local function updateUserSettingsMenu(a1)
            -- Line: 2055
            -- upvalues: LocalPlayer (upval), u12 (upval), u393 (ref), u304 (ref)
            local v1, v2

            if a1 == "DevEnableMouseLock" then
                v1 = not LocalPlayer.DevEnableMouseLock

                if u12.ShiftLockOverrideText then
                    u12.ShiftLockOverrideText.Visible = v1
                    local DevEnableMouseLock = not v1 and LocalPlayer.DevEnableMouseLock

                    if u12.ShiftLockMode then
                        u12.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
                        u12.ShiftLockMode:SetInteractable(DevEnableMouseLock)

                        return
                    end
                end

                return
            end

            if a1 == "DevComputerCameraMode" then
                v1 = LocalPlayer.DevComputerCameraMode
                    == Enum.DevComputerCameraMovementMode.UserChoice
                setCameraModeVisible(v1)

                u12.CameraModeOverrideText.Visible = not v1

                return
            end

            if a1 == "DevComputerMovementMode" then
                if u393 ~= nil then
                    u393(false)
                    return
                end

                v1 = LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice

                if u12.MovementMode then
                    v2 = v1 and #u304 > 0
                    u12.MovementMode.SelectorFrame.Visible = v2

                    u12.MovementMode:SetInteractable(v2)

                    u12.MovementModeOverrideText.Visible = not v2
                end

                if not u12.MovementModeOverrideText then
                    return
                end

                u12.MovementModeOverrideText.Visible = not v1

                return
            end

            if a1 ~= "DevTouchMovementMode" then
                if a1 == "DevTouchCameraMode" then
                    v1 = LocalPlayer.DevTouchCameraMode
                        == Enum.DevTouchCameraMovementMode.UserChoice
                    setCameraModeVisible(v1)

                    u12.CameraModeOverrideText.Visible = not v1
                end

                return
            end

            if u393 ~= nil then
                u393(true)
                return
            end

            v1 = LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice

            if u12.MovementMode then
                v2 = v1 and #u304 > 0
                u12.MovementMode.SelectorFrame.Visible = v2

                u12.MovementMode:SetInteractable(v2)

                u12.MovementModeOverrideText.Visible = not v2
            end

            if not u12.MovementModeOverrideText then
                return
            end

            u12.MovementModeOverrideText.Visible = not v1
        end

        LocalPlayer.Changed:connect(function(a1)
            -- Line: 2090
            -- upvalues: u532 (upval), updateUserSettingsMenu (val), u531 (upval)
            if u532[a1] then
                updateUserSettingsMenu(a1)
            end

            if u531[a1] then
                updateUserSettingsMenu(a1)
            end
        end)
    end

    local function createFeedbackModeOptions()
        -- Line: 2103
        -- upvalues: Url (upval), HttpService (upval), u920 (upval), u12 (val), SafetyService (upval), u98 (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), u914 (upval), Utility (upval), u548 (upval)
        -- upvalues: RobloxTranslator (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), u884 (upval), u791 (upval)
        local u3 = Url.ROLES_URL .. "v1/users/authenticated/roles"
        local v1 = HttpService:RequestInternal({Method = "GET", Url = u3})

        local function rolesCheckCallback(a1)
            -- Line: 2110
            -- upvalues: u920 (upval), u12 (upval), SafetyService (upval), u98 (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), u914 (upval), Utility (upval), u548 (upval)
            -- upvalues: RobloxTranslator (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
            if a1 then
                local v1, v2, v3, v4

                if not u920
                    and game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
                    and not u12.FeedbackEntryPointEnabled then
                    return
                end

                local function onToggleFeedbackMode()
                    -- Line: 2122
                    -- upvalues: u920 (upval), u12 (upval), SafetyService (upval), u98 (upval)
                    -- upvalues: reportSettingsChangeForAnalytics (upval)
                    if u920
                        and game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
                        and not u12.FeedbackEntryPointEnabled then
                        return
                    end

                    u12.HubRef:PopMenu(false, true)

                    if game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
                        SafetyService.IsCaptureModeForReport = false
                    end

                    if u98 ~= nil then
                        u98:ToggleCaptureMode()
                    end

                    reportSettingsChangeForAnalytics("translation_feedback", "", "pressed")
                end

                if not u914 then
                    v3, v4 = Utility:MakeStyledButton("toggleFeedbackModeButton", u548, UDim2.new(0, 300, 1, -20), onToggleFeedbackMode, u12)
                    v2 = v4
                    v3.Size = UDim2.new(0, 300, 0, 30)
                else
                    v3, v4 = Utility:MakeStyledButton("toggleFeedbackModeButton", u548, UDim2.new(1, 0, 1, -20), onToggleFeedbackMode, u12)
                    v2 = v4
                    v3.Size = UDim2.new(0.6, 0, 0, 40)
                end

                v1.Position = UDim2.new(0.4, 0, 0.5, 0)
                v1.AnchorPoint = Vector2.new(0, 0.5)
                v1.ZIndex = 2
                v1.Selectable = true
                v2.ZIndex = 2

                if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
                    u12.toggleFeedbackModeButton = v1
                    u12.toggleFeedbackModeText = v2
                end

                if u914 then
                    v3 = Utility:AddNewRowObject(u12, RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.OptionText"), v1, nil, true)
                    v3.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FeedbackModeButton

                    return
                end

                v3 = Utility:AddNewRowObject(u12, RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.OptionText"), v1)
                v3.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FeedbackModeButton
            end
        end

        if u884 then
            rolesCheckCallback(true)
            return
        end

        v1:Start(function(a1, a2)
            -- Line: 2206
            -- upvalues: HttpService (upval), u791 (upval), u3 (val), rolesCheckCallback (val)
            local v1
            local u2 = false
            local v2 = false

            if not a1 then
                v1 = "Roles Api Request: Connection error"
            elseif a2.StatusCode == 401 then
                v1 = "Roles Api Request: Unauthorized"
            elseif a2.StatusCode < 200 then
                v1 = "Roles Api Status code: " .. a2.StatusCode
            elseif not (400 <= a2.StatusCode) then
                local success, err = pcall(function() -- Line: 2218; upvalues: HttpService (upval), a2 (val), u2 (ref)
                    for k, v in pairs((HttpService:JSONDecode(a2.Body)).roles) do
                        if v == "Soothsayer" then
                            u2 = true
                        end
                    end
                end)
                v2 = success
                v1 = err
            else
                v1 = "Roles Api Status code: " .. a2.StatusCode
            end

            if not v2 then
                u791:warning("Feedback Mode initialization api call failed with url: " .. u3 .. " and with error message: " .. v1)
            end

            rolesCheckCallback(u2)
        end)
    end

    local function createTranslationOptions()
        -- Line: 2246
        -- upvalues: Players (upval), Url (upval), HttpService (upval), u791 (upval), u12 (val), Utility (upval)
        -- upvalues: RobloxTranslator (upval), u544 (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), LocalPlayer (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), RunService (upval)
        local u0 = 1
        local u1 = 1
        local u2 = false
        local u3 = nil
        local u4 = nil
        local LocaleId = Players.LocalPlayer.LocaleId
        local u8 = nil
        local u9 = nil
        local u10 = {}
        local u11 = {}
        local u12_2 = {}
        local u13 = {}
        local u14 = {}
        local u28 = Url.LOCALE_URL
            .. string.format("v1/locales?displayValueLocale=%s", Players.LocalPlayer.LocaleId:gsub("-", "_"))
        local v1 = HttpService:RequestInternal({Method = "GET", Url = u28})
        local u41 = Url.GAME_INTERNATIONALIZATION_URL
            .. string.format("v1/source-language/games/%d", game.GameId)
        local u46 = HttpService:RequestInternal({Method = "GET", Url = u41})
        local u54 = Url.GAME_INTERNATIONALIZATION_URL
            .. string.format("v1/supported-languages/games/%d/in-experience-language-selection", game.GameId)
        local u59 = HttpService:RequestInternal({Method = "GET", Url = u54})
        local u67 = Url.GAME_INTERNATIONALIZATION_URL
            .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
        local u72 = HttpService:RequestInternal({Method = "GET", Url = u67})

        local function userExperienceLanguageSettingsCallback(a1, a2)
            -- Line: 2311
            -- upvalues: u791 (upval), u12 (upval), Utility (upval), RobloxTranslator (upval), u544 (upval)
            -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), u14 (val), u12_2 (val), u3 (ref), u10 (val), u9 (ref)
            -- upvalues: u11 (val), u0 (ref), u1 (ref), LocalPlayer (upval), u4 (ref)
            -- upvalues: reportSettingsChangeForAnalytics (upval), Url (upval), HttpService (upval), u2 (ref)
            -- upvalues: RunService (upval)
            local v1, v2, v3, v4, v5, v6, v7

            if not a1 then
                if a2 == nil then
                    a2 = "Execution path did not set earliest error to non-nil value."
                end

                u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. a2)

                v1 = u12
                v2 = u12
                v3 = u12
                v4, v5, v6 = Utility:AddNewRow(
                    u12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    {u544},
                    1
                )
                v1.LanguageSelectorFrame = v4
                v2.LanguageSelectorLabel = v5
                v3.LanguageSelectorMode = v6

                u12.LanguageSelectorMode:SetInteractable(false)

                u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame

                return
            end

            v1 = false
            table.insert(u14, u12_2[u3].languageName .. " (Original)")

            for k, v in pairs(u10) do
                if v == u9 then
                    v1 = true
                end

                if v ~= u3 then
                    table.insert(u14, u12_2[v].languageName)
                end
            end

            if v1 == true then
                for k2, i in pairs(u14) do
                    if k2 ~= 1 and u11[i] == u9 then
                        u0 = k2
                        u1 = k2
                    end
                end
            end

            v2 = u12
            v3 = u12
            v4 = u12
            v5, v6, v7 = Utility:AddNewRow(u12, RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", u14, u0)
            v2.LanguageSelectorFrame = v5
            v3.LanguageSelectorLabel = v6
            v4.LanguageSelectorMode = v7
            u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame

            if u0 ~= 1 then
                v2 = u11[u14[u0]]
                LocalPlayer:SetExperienceSettingsLocaleId(u12_2[v2].localeCode)
            else
                LocalPlayer:SetExperienceSettingsLocaleId(u4)
            end

            u12.LanguageSelectorMode.CurrentLanguage = u12.LanguageSelectorMode.DropDownFrame.DropDownFrameTextLabel.Text
            u12.LanguageSelectorMode.IndexChanged:connect(function(a1)
                -- Line: 2391
                -- upvalues: u12 (upval), u12_2 (upval), u3 (upval), u11 (upval), u14 (upval)
                -- upvalues: reportSettingsChangeForAnalytics (upval), Url (upval), HttpService (upval), u1 (upval)
                -- upvalues: LocalPlayer (upval), u4 (upval), u791 (upval), u2 (upval), RunService (upval)
                u12.LanguageSelectorMode:SetInteractable(false)

                local id = if a1 ~= 1 then u12_2[u11[u14[a1]]].id else u12_2[u3].id
                local CurrentLanguage = u12.LanguageSelectorMode.CurrentLanguage
                local v1 = u14[a1]

                if CurrentLanguage ~= v1 then
                    u12.LanguageSelectorMode.CurrentLanguage = v1
                    reportSettingsChangeForAnalytics("experience_language", CurrentLanguage, v1)
                end

                local u43 = Url.GAME_INTERNATIONALIZATION_URL
                    .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
                local v2 = HttpService
                local v3 = {
                    Method = "POST",
                    Url = u43,
                    Headers = {["Content-Type"] = "application/json"},
                    Body = HttpService:JSONEncode({settingValue = {settingType = "LanguageFamily", settingTargetId = id}}),
                }
                v2 = v2:RequestInternal(v3)

                local function callback(a1_2, a2)
                    -- Line: 2438
                    -- upvalues: u1 (upval), a1 (val), LocalPlayer (upval), u4 (upval), u11 (upval), u14 (upval)
                    -- upvalues: u12_2 (upval), u791 (upval), u2 (upval), u12 (upval)
                    if not a1_2 then
                        u791:warning("Request to update user experience language status failed, keeping language toggle disabled for the remainder of the session. Error: " .. a2)

                        u2 = true
                        local v1 = u1

                        u12.LanguageSelectorMode:SetSelectionIndex(v1)
                    else
                        u1 = a1

                        if a1 ~= 1 then
                            local v2 = u11[u14[a1]]
                            LocalPlayer:SetExperienceSettingsLocaleId(u12_2[v2].localeCode)
                        else
                            LocalPlayer:SetExperienceSettingsLocaleId(u4)
                        end
                    end

                    u12.LanguageSelectorMode:SetInteractable(true)
                end

                if RunService:IsStudio() then
                    u1 = a1

                    if a1 ~= 1 then
                        v3 = u11[u14[a1]]
                        LocalPlayer:SetExperienceSettingsLocaleId(u12_2[v3].localeCode)
                    else
                        LocalPlayer:SetExperienceSettingsLocaleId(u4)
                    end

                    u12.LanguageSelectorMode:SetInteractable(true)

                    return
                end

                if not u2 then
                    v2:Start(function(a1, a2) -- Line: 2481; upvalues: u791 (upval), u43 (val), callback (val)
                        local v1 = false
                        local v2 = nil

                        if not a1 then
                            v2 = "User Experience Language Settings Update Request: Connection error"
                        elseif a2.StatusCode == 401 then
                            v2 = "User Experience Language Settings Update Request: Unauthorized"
                        elseif a2.StatusCode < 200 then
                            v2 = "User Experience Language Settings Update Request Status Code: "
                                .. a2.StatusCode
                        elseif not (400 <= a2.StatusCode) then
                            u791:info("User Experience Language Settings Update Request succeeded with code: " .. a2.StatusCode)

                            v1 = true
                        else
                            v2 = "User Experience Language Settings Update Request Status Code: "
                                .. a2.StatusCode
                        end

                        if not v1 then
                            u791:warning("GameSettings language selector toggle: Failed to update user experience language status from GameInternationalization API for " .. u43 .. " with error message: " .. v2)
                        end

                        callback(v1, v2)
                    end)
                    return
                end

                u2 = false
                u1 = a1

                if a1 ~= 1 then
                    v3 = u11[u14[a1]]
                    LocalPlayer:SetExperienceSettingsLocaleId(u12_2[v3].localeCode)
                else
                    LocalPlayer:SetExperienceSettingsLocaleId(u4)
                end

                u12.LanguageSelectorMode:SetInteractable(true)
            end)
        end

        local function experienceSupportedLanguagesCallback(a1, a2)
            -- Line: 2516
            -- upvalues: u72 (val), HttpService (upval), u9 (ref), u8 (ref), u3 (ref), u13 (val), u791 (upval)
            -- upvalues: u67 (val), userExperienceLanguageSettingsCallback (val), u12 (upval), Utility (upval)
            -- upvalues: RobloxTranslator (upval), u544 (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
            if a1 then
                u72:Start(function(a1, a2)
                    -- Line: 2518
                    -- upvalues: HttpService (upval), u9 (upval), u8 (upval), u3 (upval), u13 (upval), u791 (upval)
                    -- upvalues: u67 (upval), userExperienceLanguageSettingsCallback (upval)
                    local v1
                    local v2 = false

                    if not a1 then
                        v1 = "User Experience Language Setting Request: Connection error"
                    elseif a2.StatusCode == 401 then
                        v1 = "User Experience Language Setting Request: Unauthorized"
                    elseif a2.StatusCode < 200 then
                        v1 = "User Experience Language Setting Request Status code: " .. a2.StatusCode
                    elseif not (400 <= a2.StatusCode) then
                        local success, err = pcall(function()
                            -- Line: 2529
                            -- upvalues: HttpService (upval), a2 (val), u9 (upval), u8 (upval), u3 (upval), u13 (upval)
                            local userUniverseLocalizationSettingValue = HttpService:JSONDecode(a2.Body).userUniverseLocalizationSettingValue

                            if userUniverseLocalizationSettingValue == nil then
                                u9 = u8
                                return
                            end

                            if userUniverseLocalizationSettingValue.settingType == "SourceOrTranslation" then
                                u9 = if userUniverseLocalizationSettingValue.settingTargetId ~= 1 then
                                    u8
                                else
                                    u3
                            end

                            if userUniverseLocalizationSettingValue.settingType == "LanguageFamily" then
                                if u13[userUniverseLocalizationSettingValue.settingTargetId] == nil then
                                    u9 = u8
                                    return
                                end

                                u9 = u13[userUniverseLocalizationSettingValue.settingTargetId]
                            end
                        end)
                        v2 = success
                        v1 = err
                    else
                        v1 = "User Experience Language Setting Request Status code: " .. a2.StatusCode
                    end

                    if not v2 then
                        u791:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u67 .. " with error message: " .. v1)
                    end

                    userExperienceLanguageSettingsCallback(v2, v1)
                end)
                return
            end

            local v1 = a2

            if v1 == nil then
                v1 = "Execution path did not set earliest error to non-nil value."
            end

            u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v1)

            local v2 = u12
            local v3 = u12
            local v4 = u12
            local v5, v6, v7 = Utility:AddNewRow(
                u12,
                RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                "DropDown",
                {u544},
                1
            )
            v2.LanguageSelectorFrame = v5
            v3.LanguageSelectorLabel = v6
            v4.LanguageSelectorMode = v7

            u12.LanguageSelectorMode:SetInteractable(false)

            u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
        end

        local function experienceSourceLanguageCallback(a1, a2)
            -- Line: 2578
            -- upvalues: u59 (val), HttpService (upval), u10 (val), u791 (upval), u54 (val), u72 (val), u9 (ref)
            -- upvalues: u8 (ref), u3 (ref), u13 (val), u67 (val), userExperienceLanguageSettingsCallback (val)
            -- upvalues: u12 (upval), Utility (upval), RobloxTranslator (upval), u544 (upval)
            -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval)
            if not a1 then
                local v1 = a2

                if v1 == nil then
                    v1 = "Execution path did not set earliest error to non-nil value."
                end

                u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v1)

                local v2 = u12
                local v3 = u12
                local v4 = u12
                local v5, v6, v7 = Utility:AddNewRow(
                    u12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    {u544},
                    1
                )
                v2.LanguageSelectorFrame = v5
                v3.LanguageSelectorLabel = v6
                v4.LanguageSelectorMode = v7

                u12.LanguageSelectorMode:SetInteractable(false)

                u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
            else
                u59:Start(function(a1_2, a2_2)
                    -- Line: 2580
                    -- upvalues: HttpService (upval), u10 (upval), u791 (upval), u54 (upval), a2 (ref), a1 (val)
                    -- upvalues: u72 (upval), u9 (upval), u8 (upval), u3 (upval), u13 (upval), u67 (upval)
                    -- upvalues: userExperienceLanguageSettingsCallback (upval), u12 (upval), Utility (upval)
                    -- upvalues: RobloxTranslator (upval), u544 (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
                    local v1
                    local v2 = false

                    if not a1_2 then
                        v1 = "Experience Supported Language Request: Connection error"
                    elseif a2_2.StatusCode == 401 then
                        v1 = "Experience Supported Language Request: Unauthorized"
                    elseif a2_2.StatusCode < 200 then
                        v1 = "Experience Supported Language Request Status code: " .. a2_2.StatusCode
                    elseif not (400 <= a2_2.StatusCode) then
                        local success, err = pcall(function()
                            -- Line: 2590
                            -- upvalues: HttpService (upval), a2_2 (val), u10 (upval)
                            for k, v in pairs((HttpService:JSONDecode(a2_2.Body)).data) do
                                u10[k] = v.languageCode
                            end
                        end)
                        v2 = success
                        v1 = err
                    else
                        v1 = "Experience Supported Language Request Status code: " .. a2_2.StatusCode
                    end

                    if not v2 then
                        u791:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. u54 .. " with error message: " .. v1)
                    end

                    if a2 == nil then
                        a2 = v1
                    end

                    if v2 and a1 then
                        u72:Start(function(a1, a2)
                            -- Line: 2518
                            -- upvalues: HttpService (upval), u9 (upval), u8 (upval), u3 (upval), u13 (upval)
                            -- upvalues: u791 (upval), u67 (upval), userExperienceLanguageSettingsCallback (upval)
                            local v1
                            local v2 = false

                            if not a1 then
                                v1 = "User Experience Language Setting Request: Connection error"
                            elseif a2.StatusCode == 401 then
                                v1 = "User Experience Language Setting Request: Unauthorized"
                            elseif a2.StatusCode < 200 then
                                v1 = "User Experience Language Setting Request Status code: " .. a2.StatusCode
                            elseif not (400 <= a2.StatusCode) then
                                local success, err = pcall(function()
                                    -- Line: 2529
                                    -- upvalues: HttpService (upval), a2 (val), u9 (upval), u8 (upval), u3 (upval)
                                    -- upvalues: u13 (upval)
                                    local userUniverseLocalizationSettingValue = HttpService:JSONDecode(a2.Body).userUniverseLocalizationSettingValue

                                    if userUniverseLocalizationSettingValue == nil then
                                        u9 = u8
                                        return
                                    end

                                    if userUniverseLocalizationSettingValue.settingType == "SourceOrTranslation" then
                                        u9 = if userUniverseLocalizationSettingValue.settingTargetId ~= 1 then
                                            u8
                                        else
                                            u3
                                    end

                                    if userUniverseLocalizationSettingValue.settingType == "LanguageFamily" then
                                        if u13[userUniverseLocalizationSettingValue.settingTargetId] == nil then
                                            u9 = u8
                                            return
                                        end

                                        u9 = u13[userUniverseLocalizationSettingValue.settingTargetId]
                                    end
                                end)
                                v2 = success
                                v1 = err
                            else
                                v1 = "User Experience Language Setting Request Status code: " .. a2.StatusCode
                            end

                            if not v2 then
                                u791:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u67 .. " with error message: " .. v1)
                            end

                            userExperienceLanguageSettingsCallback(v2, v1)
                        end)
                        return
                    end

                    local v3 = a2

                    if v3 == nil then
                        v3 = "Execution path did not set earliest error to non-nil value."
                    end

                    u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)

                    local v4 = u12
                    local v5 = u12
                    local v6 = u12
                    local v7, v8, v9 = Utility:AddNewRow(
                        u12,
                        RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                        "DropDown",
                        {u544},
                        1
                    )
                    v4.LanguageSelectorFrame = v7
                    v5.LanguageSelectorLabel = v8
                    v6.LanguageSelectorMode = v9

                    u12.LanguageSelectorMode:SetInteractable(false)

                    u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                end)
            end
        end

        local function localeCodeToLanguageCodeMappingCallback(a1, a2)
            -- Line: 2619
            -- upvalues: u46 (val), HttpService (upval), u3 (ref), u4 (ref), u12_2 (val), u791 (upval), u41 (val)
            -- upvalues: u59 (val), u10 (val), u54 (val), u72 (val), u9 (ref), u8 (ref), u13 (val), u67 (val)
            -- upvalues: userExperienceLanguageSettingsCallback (val), u12 (upval), Utility (upval)
            -- upvalues: RobloxTranslator (upval), u544 (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
            if not a1 then
                local v1 = a2

                if v1 == nil then
                    v1 = "Execution path did not set earliest error to non-nil value."
                end

                u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v1)

                local v2 = u12
                local v3 = u12
                local v4 = u12
                local v5, v6, v7 = Utility:AddNewRow(
                    u12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    {u544},
                    1
                )
                v2.LanguageSelectorFrame = v5
                v3.LanguageSelectorLabel = v6
                v4.LanguageSelectorMode = v7

                u12.LanguageSelectorMode:SetInteractable(false)

                u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
            else
                u46:Start(function(a1_2, a2_2)
                    -- Line: 2621
                    -- upvalues: HttpService (upval), u3 (upval), u4 (upval), u12_2 (upval), u791 (upval), u41 (upval)
                    -- upvalues: a2 (ref), a1 (val), u59 (upval), u10 (upval), u54 (upval), u72 (upval), u9 (upval)
                    -- upvalues: u8 (upval), u13 (upval), u67 (upval), userExperienceLanguageSettingsCallback (upval)
                    -- upvalues: u12 (upval), Utility (upval), RobloxTranslator (upval), u544 (upval)
                    -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval)
                    local v1
                    local v2 = false

                    if not a1_2 then
                        v1 = "Experience Source Language Request: Connection error"
                    elseif a2_2.StatusCode == 401 then
                        v1 = "Experience Source Language Request: Unauthorized"
                    elseif a2_2.StatusCode < 200 then
                        v1 = "Experience Source Language Status code: " .. a2_2.StatusCode
                    elseif not (400 <= a2_2.StatusCode) then
                        local success, err = pcall(function()
                            -- Line: 2632
                            -- upvalues: HttpService (upval), a2_2 (val), u3 (upval), u4 (upval), u12_2 (upval)
                            u3 = HttpService:JSONDecode(a2_2.Body).languageCode
                            u4 = u12_2[u3].localeCode
                        end)
                        v2 = success
                        v1 = err
                    else
                        v1 = "Experience Source Language Status code: " .. a2_2.StatusCode
                    end

                    if not v2 then
                        u791:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u41 .. " with error message: " .. v1)
                    end

                    if a2 == nil then
                        a2 = v1
                    end

                    local u38 = v2

                    if u38 then
                        u38 = a1
                    end

                    local u39 = a2

                    if not u38 then
                        local v3 = u39

                        if v3 == nil then
                            v3 = "Execution path did not set earliest error to non-nil value."
                        end

                        u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)

                        local v4 = u12
                        local v5 = u12
                        local v6 = u12
                        local v7, v8, v9 = Utility:AddNewRow(
                            u12,
                            RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                            "DropDown",
                            {u544},
                            1
                        )
                        v4.LanguageSelectorFrame = v7
                        v5.LanguageSelectorLabel = v8
                        v6.LanguageSelectorMode = v9

                        u12.LanguageSelectorMode:SetInteractable(false)

                        u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                    else
                        u59:Start(function(a1, a2)
                            -- Line: 2580
                            -- upvalues: HttpService (upval), u10 (upval), u791 (upval), u54 (upval), u39 (ref)
                            -- upvalues: u38 (val), u72 (upval), u9 (upval), u8 (upval), u3 (upval), u13 (upval)
                            -- upvalues: u67 (upval), userExperienceLanguageSettingsCallback (upval), u12 (upval)
                            -- upvalues: Utility (upval), RobloxTranslator (upval), u544 (upval)
                            -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval)
                            local v1
                            local v2 = false

                            if not a1 then
                                v1 = "Experience Supported Language Request: Connection error"
                            elseif a2.StatusCode == 401 then
                                v1 = "Experience Supported Language Request: Unauthorized"
                            elseif a2.StatusCode < 200 then
                                v1 = "Experience Supported Language Request Status code: " .. a2.StatusCode
                            elseif not (400 <= a2.StatusCode) then
                                local success, err = pcall(function()
                                    -- Line: 2590
                                    -- upvalues: HttpService (upval), a2 (val), u10 (upval)
                                    for k, v in pairs((HttpService:JSONDecode(a2.Body)).data) do
                                        u10[k] = v.languageCode
                                    end
                                end)
                                v2 = success
                                v1 = err
                            else
                                v1 = "Experience Supported Language Request Status code: " .. a2.StatusCode
                            end

                            if not v2 then
                                u791:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. u54 .. " with error message: " .. v1)
                            end

                            if u39 == nil then
                                u39 = v1
                            end

                            if v2 and u38 then
                                u72:Start(function(a1, a2)
                                    -- Line: 2518
                                    -- upvalues: HttpService (upval), u9 (upval), u8 (upval), u3 (upval), u13 (upval)
                                    -- upvalues: u791 (upval), u67 (upval)
                                    -- upvalues: userExperienceLanguageSettingsCallback (upval)
                                    local v1
                                    local v2 = false

                                    if not a1 then
                                        v1 = "User Experience Language Setting Request: Connection error"
                                    elseif a2.StatusCode == 401 then
                                        v1 = "User Experience Language Setting Request: Unauthorized"
                                    elseif a2.StatusCode < 200 then
                                        v1 = "User Experience Language Setting Request Status code: "
                                            .. a2.StatusCode
                                    elseif not (400 <= a2.StatusCode) then
                                        local success, err = pcall(function()
                                            -- Line: 2529
                                            -- upvalues: HttpService (upval), a2 (val), u9 (upval), u8 (upval)
                                            -- upvalues: u3 (upval), u13 (upval)
                                            local userUniverseLocalizationSettingValue = HttpService:JSONDecode(a2.Body).userUniverseLocalizationSettingValue

                                            if userUniverseLocalizationSettingValue == nil then
                                                u9 = u8
                                                return
                                            end

                                            if userUniverseLocalizationSettingValue.settingType
                                                == "SourceOrTranslation" then
                                                u9 = if userUniverseLocalizationSettingValue.settingTargetId
                                                    ~= 1 then
                                                    u8
                                                else
                                                    u3
                                            end

                                            if userUniverseLocalizationSettingValue.settingType
                                                == "LanguageFamily" then
                                                if u13[userUniverseLocalizationSettingValue.settingTargetId]
                                                    == nil then
                                                    u9 = u8
                                                    return
                                                end

                                                u9 = u13[userUniverseLocalizationSettingValue.settingTargetId]
                                            end
                                        end)
                                        v2 = success
                                        v1 = err
                                    else
                                        v1 = "User Experience Language Setting Request Status code: "
                                            .. a2.StatusCode
                                    end

                                    if not v2 then
                                        u791:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u67 .. " with error message: " .. v1)
                                    end

                                    userExperienceLanguageSettingsCallback(v2, v1)
                                end)
                                return
                            end

                            local v3 = u39

                            if v3 == nil then
                                v3 = "Execution path did not set earliest error to non-nil value."
                            end

                            u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)

                            local v4 = u12
                            local v5 = u12
                            local v6 = u12
                            local v7, v8, v9 = Utility:AddNewRow(
                                u12,
                                RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                                "DropDown",
                                {u544},
                                1
                            )
                            v4.LanguageSelectorFrame = v7
                            v5.LanguageSelectorLabel = v8
                            v6.LanguageSelectorMode = v9

                            u12.LanguageSelectorMode:SetInteractable(false)

                            u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                        end)
                    end
                end)
            end
        end

        v1:Start(function(a1, a2)
            -- Line: 2663
            -- upvalues: HttpService (upval), u12_2 (val), u13 (val), u11 (val), LocaleId (val), u8 (ref), u791 (upval)
            -- upvalues: u28 (val), u46 (val), u3 (ref), u4 (ref), u41 (val), u59 (val), u10 (val), u54 (val), u72 (val)
            -- upvalues: u9 (ref), u67 (val), userExperienceLanguageSettingsCallback (val), u12 (upval), Utility (upval)
            -- upvalues: RobloxTranslator (upval), u544 (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
            local v1
            local u15 = false

            if not a1 then
                v1 = "Locale Code to Language Code Mapping Request: Connection error"
            elseif a2.StatusCode == 401 then
                v1 = "Locale Code to Language Code Mapping Request: Unauthorized"
            elseif a2.StatusCode < 200 then
                v1 = "Locale Code to Language Code Mapping Request Status code: " .. a2.StatusCode
            elseif not (400 <= a2.StatusCode) then
                local success, err = pcall(function()
                    -- Line: 2674
                    -- upvalues: HttpService (upval), a2 (val), u12_2 (upval), u13 (upval), u11 (upval)
                    -- upvalues: LocaleId (upval), u8 (upval)
                    local id, languageCode, locale_2, name

                    for k, v in pairs((HttpService:JSONDecode(a2.Body)).data) do
                        languageCode = v.locale.language.languageCode
                        locale_2 = v.locale.locale
                        name = v.locale.language.name
                        id = v.locale.language.id
                        u12_2[languageCode] = {localeCode = locale_2, languageName = name, id = id}
                        u13[id] = languageCode
                        u11[name] = languageCode

                        if v.locale.locale == LocaleId:gsub("-", "_") then
                            u8 = v.locale.language.languageCode
                        end
                    end
                end)
                u15 = success
                v1 = err
            else
                v1 = "Locale Code to Language Code Mapping Request Status code: " .. a2.StatusCode
            end

            if not u15 then
                u791:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. u28 .. " with error message: " .. v1)
            end

            local u34 = v1

            if not u15 then
                local v2 = u34

                if v2 == nil then
                    v2 = "Execution path did not set earliest error to non-nil value."
                end

                u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v2)

                local v3 = u12
                local v4 = u12
                local v5 = u12
                local v6, v7, v8 = Utility:AddNewRow(
                    u12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    {u544},
                    1
                )
                v3.LanguageSelectorFrame = v6
                v4.LanguageSelectorLabel = v7
                v5.LanguageSelectorMode = v8

                u12.LanguageSelectorMode:SetInteractable(false)

                u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
            else
                u46:Start(function(a1, a2)
                    -- Line: 2621
                    -- upvalues: HttpService (upval), u3 (upval), u4 (upval), u12_2 (upval), u791 (upval), u41 (upval)
                    -- upvalues: u34 (ref), u15 (val), u59 (upval), u10 (upval), u54 (upval), u72 (upval), u9 (upval)
                    -- upvalues: u8 (upval), u13 (upval), u67 (upval), userExperienceLanguageSettingsCallback (upval)
                    -- upvalues: u12 (upval), Utility (upval), RobloxTranslator (upval), u544 (upval)
                    -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval)
                    local v1
                    local v2 = false

                    if not a1 then
                        v1 = "Experience Source Language Request: Connection error"
                    elseif a2.StatusCode == 401 then
                        v1 = "Experience Source Language Request: Unauthorized"
                    elseif a2.StatusCode < 200 then
                        v1 = "Experience Source Language Status code: " .. a2.StatusCode
                    elseif not (400 <= a2.StatusCode) then
                        local success, err = pcall(function()
                            -- Line: 2632
                            -- upvalues: HttpService (upval), a2 (val), u3 (upval), u4 (upval), u12_2 (upval)
                            u3 = HttpService:JSONDecode(a2.Body).languageCode
                            u4 = u12_2[u3].localeCode
                        end)
                        v2 = success
                        v1 = err
                    else
                        v1 = "Experience Source Language Status code: " .. a2.StatusCode
                    end

                    if not v2 then
                        u791:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u41 .. " with error message: " .. v1)
                    end

                    if u34 == nil then
                        u34 = v1
                    end

                    local u38 = v2

                    if u38 then
                        u38 = u15
                    end

                    local u39 = u34

                    if not u38 then
                        local v3 = u39

                        if v3 == nil then
                            v3 = "Execution path did not set earliest error to non-nil value."
                        end

                        u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)

                        local v4 = u12
                        local v5 = u12
                        local v6 = u12
                        local v7, v8, v9 = Utility:AddNewRow(
                            u12,
                            RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                            "DropDown",
                            {u544},
                            1
                        )
                        v4.LanguageSelectorFrame = v7
                        v5.LanguageSelectorLabel = v8
                        v6.LanguageSelectorMode = v9

                        u12.LanguageSelectorMode:SetInteractable(false)

                        u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                    else
                        u59:Start(function(a1, a2)
                            -- Line: 2580
                            -- upvalues: HttpService (upval), u10 (upval), u791 (upval), u54 (upval), u39 (ref)
                            -- upvalues: u38 (val), u72 (upval), u9 (upval), u8 (upval), u3 (upval), u13 (upval)
                            -- upvalues: u67 (upval), userExperienceLanguageSettingsCallback (upval), u12 (upval)
                            -- upvalues: Utility (upval), RobloxTranslator (upval), u544 (upval)
                            -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval)
                            local v1
                            local v2 = false

                            if not a1 then
                                v1 = "Experience Supported Language Request: Connection error"
                            elseif a2.StatusCode == 401 then
                                v1 = "Experience Supported Language Request: Unauthorized"
                            elseif a2.StatusCode < 200 then
                                v1 = "Experience Supported Language Request Status code: " .. a2.StatusCode
                            elseif not (400 <= a2.StatusCode) then
                                local success, err = pcall(function()
                                    -- Line: 2590
                                    -- upvalues: HttpService (upval), a2 (val), u10 (upval)
                                    for k, v in pairs((HttpService:JSONDecode(a2.Body)).data) do
                                        u10[k] = v.languageCode
                                    end
                                end)
                                v2 = success
                                v1 = err
                            else
                                v1 = "Experience Supported Language Request Status code: " .. a2.StatusCode
                            end

                            if not v2 then
                                u791:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. u54 .. " with error message: " .. v1)
                            end

                            if u39 == nil then
                                u39 = v1
                            end

                            if v2 and u38 then
                                u72:Start(function(a1, a2)
                                    -- Line: 2518
                                    -- upvalues: HttpService (upval), u9 (upval), u8 (upval), u3 (upval), u13 (upval)
                                    -- upvalues: u791 (upval), u67 (upval)
                                    -- upvalues: userExperienceLanguageSettingsCallback (upval)
                                    local v1
                                    local v2 = false

                                    if not a1 then
                                        v1 = "User Experience Language Setting Request: Connection error"
                                    elseif a2.StatusCode == 401 then
                                        v1 = "User Experience Language Setting Request: Unauthorized"
                                    elseif a2.StatusCode < 200 then
                                        v1 = "User Experience Language Setting Request Status code: "
                                            .. a2.StatusCode
                                    elseif not (400 <= a2.StatusCode) then
                                        local success, err = pcall(function()
                                            -- Line: 2529
                                            -- upvalues: HttpService (upval), a2 (val), u9 (upval), u8 (upval)
                                            -- upvalues: u3 (upval), u13 (upval)
                                            local userUniverseLocalizationSettingValue = HttpService:JSONDecode(a2.Body).userUniverseLocalizationSettingValue

                                            if userUniverseLocalizationSettingValue == nil then
                                                u9 = u8
                                                return
                                            end

                                            if userUniverseLocalizationSettingValue.settingType
                                                == "SourceOrTranslation" then
                                                u9 = if userUniverseLocalizationSettingValue.settingTargetId
                                                    ~= 1 then
                                                    u8
                                                else
                                                    u3
                                            end

                                            if userUniverseLocalizationSettingValue.settingType
                                                == "LanguageFamily" then
                                                if u13[userUniverseLocalizationSettingValue.settingTargetId]
                                                    == nil then
                                                    u9 = u8
                                                    return
                                                end

                                                u9 = u13[userUniverseLocalizationSettingValue.settingTargetId]
                                            end
                                        end)
                                        v2 = success
                                        v1 = err
                                    else
                                        v1 = "User Experience Language Setting Request Status code: "
                                            .. a2.StatusCode
                                    end

                                    if not v2 then
                                        u791:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u67 .. " with error message: " .. v1)
                                    end

                                    userExperienceLanguageSettingsCallback(v2, v1)
                                end)
                                return
                            end

                            local v3 = u39

                            if v3 == nil then
                                v3 = "Execution path did not set earliest error to non-nil value."
                            end

                            u791:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)

                            local v4 = u12
                            local v5 = u12
                            local v6 = u12
                            local v7, v8, v9 = Utility:AddNewRow(
                                u12,
                                RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                                "DropDown",
                                {u544},
                                1
                            )
                            v4.LanguageSelectorFrame = v7
                            v5.LanguageSelectorLabel = v8
                            v6.LanguageSelectorMode = v9

                            u12.LanguageSelectorMode:SetInteractable(false)

                            u12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                        end)
                    end
                end)
            end
        end)
    end

    local function getChatTranslationLayerData(a1)
        -- Line: 2713
        -- upvalues: GetFFlagChatTranslationWaitForIXP (upval), IXPServiceWrapper (upval)
        -- upvalues: GetFFlagChatTranslationNewDefaults (upval)
        local v1 = {ChatTranslationEnabled = false, ChatTranslationToggleEnabled = false}

        if a1 and a1 ~= "" then
            if a1 == "override" then
                v1.ChatTranslationEnabled = true
                return v1
            end

            if GetFFlagChatTranslationWaitForIXP() then
                IXPServiceWrapper:WaitForInitialization()
            end

            local success, err = pcall(function() -- Line: 2735; upvalues: IXPServiceWrapper (upval), a1 (val)
                return IXPServiceWrapper:GetLayerData(a1)
            end)

            if success then
                if GetFFlagChatTranslationNewDefaults() then
                    v1.ChatTranslationEnabled = err.ChatTranslationEnabled or true
                    v1.ChatTranslationToggleEnabled = err.ChatTranslationToggleEnabled or false

                    return v1
                end

                v1.ChatTranslationEnabled = err.chatTranslationEnabled or false
                v1.ChatTranslationToggleEnabled = err.chatTranslationToggleEnabled or false
            end

            return v1
        end

        return v1
    end

    local function createVolumeOptions()
        -- Line: 2753
        -- upvalues: GameSettings (upval), u12 (val), Utility (upval), FFlagRenameVolumeToMainVolume (upval)
        -- upvalues: RobloxTranslator (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), reportSettingsChangeForAnalytics (upval)
        -- upvalues: reportSettingsForAnalytics (upval)
        local v1 = math.floor(GameSettings.MasterVolume * 10)
        local v2, v3, v4 = Utility:AddNewRow(u12, if not FFlagRenameVolumeToMainVolume then "Volume" else RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.MainVolume"), "Slider", 10, v1)
        u12.VolumeFrame = v2
        u12.VolumeLabel = v3
        u12.VolumeSlider = v4
        u12.VolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VolumeFrame
        local u45 = Instance.new("Sound", game:GetService("CoreGui").RobloxGui.Sounds)
        u45.Name = "VolumeChangeSound"
        u45.SoundId = "rbxasset://sounds/uuhhh.mp3"

        u12.VolumeSlider.ValueChanged:connect(function(a1)
            -- Line: 2766
            -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), GameSettings (upval), u45 (val)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local v1 = nil

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                v1 = math.floor(GameSettings.MasterVolume * 10 + 0.5)
            end

            local v2 = a1 / 10
            u45.Volume = v2

            u45:Play()

            GameSettings.MasterVolume = v2

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("volume", v1, (math.floor(GameSettings.MasterVolume * 10 + 0.5)))
            end

            reportSettingsForAnalytics()
        end)
    end

    local function createPartyVoiceVolumeOptions()
        -- Line: 2784
        -- upvalues: GameSettings (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty (upval), default_3 (upval)
        -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), reportSettingsChangeForAnalytics (upval)
        -- upvalues: reportSettingsForAnalytics (upval)
        local u4 = math.floor(GameSettings.PartyVoiceVolume * 10)
        local v1 = u12
        local v2 = u12
        local v3 = u12
        local v4, v5, v6 = Utility:AddNewRow(u12, "Party Voice Volume", "Slider", 10, u4)
        v1.PartyVoiceVolumeFrame = v4
        v2.PartyVoiceVolumeLabel = v5
        v3.PartyVoiceVolumeSlider = v6
        u12.PartyVoiceVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PartyVoiceVolumeFrame

        if GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty() then
            u12.PartyVoiceVolumeFrame.Visible = default_3.hasExperienceStarted
            default_3.ExperienceJoined.Event:Connect(function() -- Line: 2793; upvalues: u12 (upval)
                u12.PartyVoiceVolumeFrame.Visible = true
            end)

            default_3.ExperienceLeft.Event:Connect(function() -- Line: 2796; upvalues: u12 (upval)
                u12.PartyVoiceVolumeFrame.Visible = false
            end)
        end

        u12.PartyVoiceVolumeSlider.ValueChanged:connect(function(a1)
            -- Line: 2801
            -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), u4 (val), GameSettings (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local v1 = nil

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                v1 = if u4 == nil then 0 else math.floor(u4 * 10 + 0.5)
            end

            local v2 = a1 / 10
            GameSettings.PartyVoiceVolume = v2

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("party_voice_volume", v1, (math.floor(a1 * 10 + 0.5)))
            end

            reportSettingsForAnalytics()
        end)
    end

    local function createCallVolumeOptions()
        -- Line: 2817
        -- upvalues: u393 (upval), u401 (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: Signals (upval), u408 (upval), u415 (upval), u436 (upval), u422 (upval), u429 (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        if u393 ~= nil and u401 ~= nil then
            local u4 = u401(false)
            local u5 = 10
            local v1 = u12
            local v2 = u12
            local v3, v4, v5 = Utility:AddNewRow(u12, "Call Volume", "Slider", 10, u5)
            v1.CallVolumeFrame = v3
            _ = v4
            v2.CallVolumeSlider = v5
            u12.CallVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.CallVolumeFrame
            u12.CallVolumeFrame.Visible = false
            local u26 = nil
            u12.CallVolumeDisposeEffect = Signals.createEffect(function(a1)
                -- Line: 2830
                -- upvalues: u4 (val), u12 (upval), u26 (ref), u5 (ref)
                local v1 = u4.getCall(a1)
                local v2 = if not v1 then
                    nil
                else
                    if v1.phase ~= Enum.FriendsCallingPhase.Active then nil else v1
                u12.CallVolumeFrame.Visible = v2 ~= nil

                if v2 and v2.callId ~= u26 then
                    u26 = v2.callId
                    u5 = math.floor(v2.volume * 10 + 0.5)
                    local v3 = u5

                    u12.CallVolumeSlider:SetValue(v3)
                end
            end)

            u12.CallVolumeSlider.ValueChanged:connect(function(a1)
                -- Line: 2843
                -- upvalues: u5 (ref), u393 (upval), u408 (upval), u415 (upval), u436 (upval), u422 (upval)
                -- upvalues: u429 (upval), u26 (ref), reportSettingsChangeForAnalytics (upval)
                -- upvalues: reportSettingsForAnalytics (upval)
                if a1 == u5 then
                    return
                end

                local v1 = u5
                u5 = a1

                u393:SetVolume(a1 / 10)

                if u408 and u415 ~= nil then
                    u415(
                        u436.GameSettings,
                        u422.UserSetVolumeSlider,
                        u429.UserAction,
                        u26,
                        {new = a1, old = v1}
                    )
                end

                reportSettingsChangeForAnalytics("call_volume", v1, a1)
                reportSettingsForAnalytics()
            end)
        end
    end

    local function createVoiceChatVolumeOptions()
        -- Line: 2868
        -- upvalues: GameSettings (upval), u121 (upval), u791 (upval), u12 (val), Utility (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), u448 (upval)
        -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
        -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        local v1 = math.floor(GameSettings.VoiceChatVolume * 5 + 0.5)
        local success, err = pcall(function() -- Line: 2870; upvalues: u121 (upval)
            return u121:Format("CoreScripts.InGameMenu.GameSettings.VoiceChatVolume")
        end)

        if not success then
            err = "Voice Chat Volume"
            u791:debug("[GameSettings] createVoiceChatVolumeOptions failed to get translation for Voice Chat Volume label, using placeholder text instead")
        end

        local v2 = u12
        local v3 = u12
        local v4 = u12
        local v5, v6, v7 = Utility:AddNewRow(u12, err, "Slider", 10, v1)
        v2.VoiceChatVolumeFrame = v5
        v3.VoiceChatVolumeLabel = v6
        v4.VoiceChatVolumeSlider = v7
        u12.VoiceChatVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VoiceChatVolumeFrame
        u12.VoiceChatVolumeFrame.Visible = false

        if u448 then
            local function updateVoiceChatVolumeSliderInteractable(a1)
                -- Line: 2885
                -- upvalues: GameSettings (upval), u12 (upval)
                -- types: a1: number?
                if if a1 == nil then GameSettings.MasterVolume == 0 else a1 == 0 then
                    u12.VoiceChatVolumeSlider:SetZIndex(1)

                    u12.VoiceChatVolumeLabel.ZIndex = 1
                    u12.VoiceChatVolumeSlider:SetInteractable(false)

                    return
                end

                u12.VoiceChatVolumeSlider:SetZIndex(2)

                u12.VoiceChatVolumeLabel.ZIndex = 2
                u12.VoiceChatVolumeSlider:SetInteractable(true)
            end

            updateVoiceChatVolumeSliderInteractable()
            u12.VolumeSlider.ValueChanged:connect(updateVoiceChatVolumeSliderInteractable)
        end

        u12.VoiceChatVolumeSlider.ValueChanged:connect(function(a1)
            -- Line: 2905
            -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), GameSettings (upval)
            -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (upval), u12 (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local v1 = nil

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                v1 = math.floor(GameSettings.VoiceChatVolume * 5 + 0.5)
            end

            GameSettings.VoiceChatVolume = a1 / 5

            if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
                and u12.maxVoiceChatVolumeDuringSession ~= nil then
                u12.maxVoiceChatVolumeDuringSession = math.max(u12.maxVoiceChatVolumeDuringSession, GameSettings.VoiceChatVolume)
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("voice_chat_volume", v1, (math.floor(GameSettings.VoiceChatVolume * 5 + 0.5)))
            end

            reportSettingsForAnalytics()
        end)
    end

    local function createHapticsToggle()
        -- Line: 2930
        -- upvalues: GameSettings (upval), getAppFeaturePolicies (upval), u121 (upval), u12 (val), Utility (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
        local v1 = if GameSettings.HapticStrength ~= 0 then 2 else 1
        local v2, v3, v4 = Utility:AddNewRow(
            u12,
            if not getAppFeaturePolicies().getShouldUseVibrationInsteadOfHaptics() then "Haptics" else u121:Format("CoreScripts.InGameMenu.Vibration"),
            "Selector",
            {"Off", "On"},
            v1
        )
        u12.HapticsFrame = v2
        _ = v3
        u12.HapticsSelector = v4
        u12.HapticsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.HapticsFrame

        u12.HapticsSelector.IndexChanged:connect(function(a1)
            -- Line: 2939
            -- upvalues: GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalytics (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local HapticStrength = GameSettings.HapticStrength

            if a1 ~= 2 then
                GameSettings.HapticStrength = 0
            else
                GameSettings.HapticStrength = 1
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("haptics_toggle", HapticStrength, GameSettings.HapticStrength)
            end

            reportSettingsForAnalytics()
        end)
    end

    local function createCameraInvertedOptions()
        -- Line: 2955
        -- upvalues: GameSettings (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), u17 (val)
        -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), reportSettingsChangeForAnalytics (upval)
        -- upvalues: reportSettingsForAnalytics (upval)
        local u0 = 1

        if pcall(function() -- Line: 2957; upvalues: GameSettings (upval), u0 (ref)
            if GameSettings.CameraYInverted == true then
                u0 = 2
            end
        end)
            == false then
            return
        end

        local v1, v2, v3 = Utility:AddNewRow(
            u12,
            "Camera Inverted",
            "Selector",
            {"Off", "On"},
            u0
        )
        u12.CameraInvertedFrame = v1
        _ = v2
        u12.CameraInvertedSelector = v3
        u12.CameraInvertedFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.CameraInvertedFrame
        u17[u12.CameraInvertedFrame] = true

        u12.CameraInvertedSelector.IndexChanged:connect(function(a1)
            -- Line: 2972
            -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), GameSettings (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
            local CameraYInverted = nil

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                CameraYInverted = GameSettings.CameraYInverted
            end

            if a1 ~= 2 then
                GameSettings.CameraYInverted = false
            else
                GameSettings.CameraYInverted = true
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("camera_y_inverted", CameraYInverted, GameSettings.CameraYInverted)
            end

            reportSettingsForAnalytics()
        end)
    end

    local function setCameraSensitivity(a1)
        -- Line: 2991
        -- upvalues: UserInputService (upval), GameSettings (upval)
        -- upvalues: GetFFlagEnableExplicitSettingsChangeAnalytics (upval), reportSettingsChangeForAnalytics (upval)
        -- upvalues: reportSettingsForAnalytics (upval)
        local v1 = nil
        local GamepadCameraSensitivity = nil

        if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                v1 = "gamepad"
                GamepadCameraSensitivity = GameSettings.GamepadCameraSensitivity
            end

            GameSettings.GamepadCameraSensitivity = a1
        end

        if UserInputService.MouseEnabled then
            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                v1 = "mouse"
                GamepadCameraSensitivity = GameSettings.MouseSensitivityFirstPerson.X
            end

            local v2 = Vector2.new(a1, a1)
            GameSettings.MouseSensitivityFirstPerson = v2
            GameSettings.MouseSensitivityThirdPerson = v2
        end

        if GetFFlagEnableExplicitSettingsChangeAnalytics()
            and typeof(GamepadCameraSensitivity) == "number"
            and typeof(a1) == "number" then
            reportSettingsChangeForAnalytics(
                "camera_sensitivity",
                tonumber((string.format("%.2f", GamepadCameraSensitivity))),
                tonumber((string.format("%.2f", a1))),
                {sensitivity_type = v1}
            )
        end

        reportSettingsForAnalytics()
    end

    local function createMouseOptions()
        -- Line: 3029
        -- upvalues: GameSettings (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), u17 (val)
        -- upvalues: Create (upval), Theme (upval), setCameraSensitivity (val)
        local function translateEngineMouseSensitivityToGui(a1) -- Line: 3034
            local v1 = a1 <= 1 and math.floor((a1 - 0.2) / 0.16 + 0.5)
                or math.floor((a1 + 2) / 0.6 + 0.5)

            if a1 <= 0.2 then
                return 0
            end

            return v1
        end

        local function translateGuiMouseSensitivityToEngine(a1) -- Line: 3042
            local v1 = a1 <= 5 and 0.16 * a1 + 0.2 or 0.6 * a1 - 2

            if v1 <= 0.2 then
                return 0.2
            end

            return v1
        end

        local MouseSensitivity = GameSettings.MouseSensitivity
        local v1 = MouseSensitivity <= 1 and math.floor((MouseSensitivity - 0.2) / 0.16 + 0.5)
            or math.floor((MouseSensitivity + 2) / 0.6 + 0.5)
        local u21 = true

        tostring(GameSettings.MouseSensitivityFirstPerson.X)

        local v2 = u12
        local v3 = u12
        local v4 = u12
        local v5, v6, v7 = Utility:AddNewRow(u12, "Camera Sensitivity", "Slider", 10, if not (MouseSensitivity <= 0.2) then v1 else 0)
        v2.MouseAdvancedFrame = v5
        v3.MouseAdvancedLabel = v6
        v4.MouseAdvancedEntry = v7
        u12.MouseAdvancedFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MouseAdvancedFrame
        u17[u12.MouseAdvancedFrame] = true
        u12.MouseAdvancedEntry.SliderFrame.Size = UDim2.new(u12.MouseAdvancedEntry.SliderFrame.Size.X.Scale, u12.MouseAdvancedEntry.SliderFrame.Size.X.Offset - 60 - 20, u12.MouseAdvancedEntry.SliderFrame.Size.Y.Scale, u12.MouseAdvancedEntry.SliderFrame.Size.Y.Offset - 6)
        u12.MouseAdvancedEntry.SliderFrame.Position = UDim2.new(u12.MouseAdvancedEntry.SliderFrame.Position.X.Scale, u12.MouseAdvancedEntry.SliderFrame.Position.X.Offset - 60 - 20, u12.MouseAdvancedEntry.SliderFrame.Position.Y.Scale, u12.MouseAdvancedEntry.SliderFrame.Position.Y.Offset)
        u12.MouseAdvancedLabel.ZIndex = 2

        u12.MouseAdvancedEntry:SetInteractable(true)

        local u168 = Create("TextBox")({
            Name = "CameraSensitivityTextBox",
            ZIndex = 3,
            Selectable = false,
            BorderSizePixel = 0,
            TextColor3 = Color3.new(1, 1, 1),
            BorderColor3 = Color3.new(0.8, 0.8, 0.8),
            BackgroundColor3 = Color3.new(0.2, 0.2, 0.2),
            Font = Theme.font(Enum.Font.SourceSans),
            TextSize = Theme.textSize(18),
            Size = UDim2.new(0, 60, 0.8, 0),
            Position = UDim2.new(1, 10, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            Parent = u12.MouseAdvancedEntry.SliderFrame,
        })
        Create("UICorner")({CornerRadius = Theme.DefaultCornerRadius, Parent = u168})

        local function setMouseSensitivityText(a1) -- Line: 3101; upvalues: u168 (val)
            u168.Text = tostring((tonumber((string.format("%.3f", math.floor(a1 * 1000 + 0.5) / 1000)))))
        end

        u168.Text = tostring((tonumber((string.format("%.3f", math.floor(GameSettings.MouseSensitivityFirstPerson.X * 1000 + 0.5) / 1000)))))
        local MouseAdvancedEntry_3 = u12.MouseAdvancedEntry
        local X_5 = GameSettings.MouseSensitivityFirstPerson.X
        local v8 = X_5 <= 1 and math.floor((X_5 - 0.2) / 0.16 + 0.5)
            or math.floor((X_5 + 2) / 0.6 + 0.5)

        MouseAdvancedEntry_3:SetValue(if not (X_5 <= 0.2) then v8 else 0)

        function clampMouseSensitivity(a1) -- Line: 3116
            if a1 < 0 then
                a1 = -a1
            end

            if a1 > 100 then
                return 100
            end

            if a1 < 0.001 then
                a1 = 0.001
            end

            return a1
        end

        function setMouseSensitivity(a1, a2)
            -- Line: 3134
            -- upvalues: u21 (ref), setCameraSensitivity (upval), u12 (upval), u168 (val)
            if not u21 then
                return
            end

            setCameraSensitivity(a1)

            u21 = false

            if a2 ~= u12.MouseAdvancedEntry then
                local MouseAdvancedEntry = u12.MouseAdvancedEntry
                local v1 = a1 <= 1 and math.floor((a1 - 0.2) / 0.16 + 0.5)
                    or math.floor((a1 + 2) / 0.6 + 0.5)

                MouseAdvancedEntry:SetValue(if not (a1 <= 0.2) then v1 else 0)
            end

            u168.Text = tostring((tonumber((string.format("%.3f", math.floor(a1 * 1000 + 0.5) / 1000)))))
            u21 = true
        end

        u168.FocusLost:connect(function() -- Line: 3152; upvalues: u12 (upval), u168 (val), GameSettings (upval)
            u12.MouseAdvancedEntry:SetInteractable(true)

            local v1 = tonumber((string.match(u168.Text, "([%d%.]+)")))

            if v1 then
                setMouseSensitivity(clampMouseSensitivity(v1), u168)
                return
            end

            setMouseSensitivity(GameSettings.MouseSensitivityFirstPerson.X, u168)
        end)

        u168.Focused:connect(function() -- Line: 3164; upvalues: u12 (upval)
            u12.MouseAdvancedEntry:SetInteractable(false)
        end)

        u12.MouseAdvancedEntry.ValueChanged:connect(function(a1) -- Line: 3168; upvalues: u12 (upval)
            local v1 = clampMouseSensitivity(a1)
            local v2 = v1 <= 5 and 0.16 * v1 + 0.2 or 0.6 * v1 - 2
            local v3 = if not (v2 <= 0.2) then v2 else 0.2

            setMouseSensitivity(v3, u12.MouseAdvancedEntry)
        end)
    end

    local function createGamepadOptions()
        -- Line: 3175
        -- upvalues: GameSettings (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: setCameraSensitivity (val)
        local function translateEngineGamepadSensitivityToGui(a1) -- Line: 3180
            local v1 = a1 <= 1 and math.floor((a1 - 0.2) / 0.16 + 0.5)
                or math.floor((a1 + 2) / 0.6 + 0.5)

            if a1 <= 0.2 then
                return 0
            end

            return v1
        end

        local function translateGuiGamepadSensitivityToEngine(a1) -- Line: 3187
            local v1 = a1 <= 5 and 0.16 * a1 + 0.2 or 0.6 * a1 - 2

            if v1 <= 0.2 then
                return 0.2
            end

            return v1
        end

        local GamepadCameraSensitivity = GameSettings.GamepadCameraSensitivity
        local v1 = GamepadCameraSensitivity <= 1
            and math.floor((GamepadCameraSensitivity - 0.2) / 0.16 + 0.5)
            or math.floor((GamepadCameraSensitivity + 2) / 0.6 + 0.5)
        local v2 = if not (GamepadCameraSensitivity <= 0.2) then v1 else 0
        local v3, v4, v5 = Utility:AddNewRow(u12, "Camera Sensitivity", "Slider", 10, v2)
        u12.GamepadSensitivityFrame = v3
        u12.GamepadSensitivityLabel = v4
        u12.GamepadSensitivitySlider = v5
        u12.GamepadSensitivityFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.GamepadSensitivityFrame

        u12.GamepadSensitivitySlider.ValueChanged:connect(function(a1)
            -- Line: 3202
            -- upvalues: setCameraSensitivity (upval)
            local v1 = setCameraSensitivity
            local v2 = a1 <= 5 and 0.16 * a1 + 0.2 or 0.6 * a1 - 2

            v1(if not (v2 <= 0.2) then v2 else 0.2)
        end)
    end

    local function createOverscanOption()
        -- Line: 3207
        -- upvalues: RobloxGui (upval), CorePackages (upval), ContextActionService (upval), Utility (upval), u12 (val)
        -- upvalues: Theme (upval), RunService (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        local v1, v2, v3 = Utility:MakeStyledButton(
            "AdjustButton",
            "Adjust",
            UDim2.new(0, 300, 1, -20),
            function() -- Line: 3208; upvalues: RobloxGui (upval), CorePackages (upval), ContextActionService (upval)
                local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
                local v1 = require(RobloxGui.Modules.Shell.Components.Overscan10ft.Overscan)
                v1 = require(RobloxGui.Modules.Settings.Components.OverscanWrapper)(v1)
                local Roact = require(CorePackages.Packages.Roact)
                local u31 = nil
                local v2 = {
                    onUnmount = function()
                        -- Line: 3219
                        -- upvalues: u31 (ref), Roact (val), ContextActionService (upval), SettingsHub (val)
                        if u31 then
                            Roact.unmount(u31)
                            ContextActionService:UnbindCoreAction("RbxStopOverscanMovement")
                            SettingsHub:SetVisibility(true, true)
                        end
                    end,
                    ImageVisible = false,
                    BackgroundTransparency = 0.2,
                }

                SettingsHub:SetVisibility(false, true)

                local v3 = ContextActionService
                local Gamepad1 = Enum.UserInputType.Gamepad1
                local Gamepad2 = Enum.UserInputType.Gamepad2
                local Gamepad3 = Enum.UserInputType.Gamepad3
                local Gamepad4 = Enum.UserInputType.Gamepad4

                v3:BindCoreAction(
                    "RbxStopOverscanMovement",
                    function() -- Line: 3235
                    end,
                    false,
                    Gamepad1,
                    Gamepad2,
                    Gamepad3,
                    Gamepad4
                )

                u31 = (Roact.mount(Roact.createElement(v1, v2), RobloxGui, (tostring(v1))))
            end,
            u12
        )
        v2.Font = Theme.font(Enum.Font.SourceSans)
        v1.Position = UDim2.new(1, -400, 0, 12)
        v1.Size = UDim2.new(0, 300, 0, 40)
        v1.Position = UDim2.new(1, -400, 0.5, 0)
        v1.AnchorPoint = Vector2.new(0, 0.5)

        if RunService:IsStudio() then
            v1.Selectable = false
            v1.Active = false
            v1.Enabled.Value = false
            v2.TextColor3 = Color3.fromRGB(100, 100, 100)
        end

        local v4 = Utility:AddNewRowObject(u12, "Safe Zone", v1)
        v4.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.OverscanAdjustButton

        v3(v4)
    end

    local function createDeveloperConsoleOption()
        -- Line: 3274
        -- upvalues: reportSettingsChangeForAnalytics (upval), u902 (upval), Utility (upval), u12 (val), Theme (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), RunService (upval), PlayerPermissionsModule (upval)
        -- upvalues: Players (upval)
        local function makeDevConsoleOption()
            -- Line: 3276
            -- upvalues: reportSettingsChangeForAnalytics (upval), u902 (upval), Utility (upval), u12 (upval)
            -- upvalues: Theme (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
            local v1, v2, v3, v4

            local function onOpenDevConsole() -- Line: 3277; upvalues: reportSettingsChangeForAnalytics (upval)
                local DevConsoleMaster = require(script.Parent.Parent.Parent.DevConsoleMaster)

                if DevConsoleMaster then
                    DevConsoleMaster:SetVisibility(true)

                    local SettingsHub = require(script.Parent.Parent.SettingsHub)

                    if SettingsHub then
                        SettingsHub:SetVisibility(false)
                    end

                    reportSettingsChangeForAnalytics("dev_console", "", "pressed")
                end
            end

            if u902 then
                v1, v2, v3 = Utility:MakeStyledButton("DevConsoleButton", "Open", UDim2.new(1, 0, 1, -20), onOpenDevConsole, u12)
                v2.Font = Theme.font(Enum.Font.SourceSans)
                v1.Size = UDim2.new(0.6, -10, 0, 35)
                v1.Position = UDim2.new(0.4, 10, 0.5, 0)
                v1.AnchorPoint = Vector2.new(0, 0.5)
                v4 = Utility:AddNewRowObject(u12, "Developer Console", v1, nil, true)
                v4.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DeveloperConsoleButton

                v3(v4)

                return
            end

            v1, v2, v3 = Utility:MakeStyledButton("DevConsoleButton", "Open", UDim2.new(0, 300, 1, -20), onOpenDevConsole, u12)
            v2.Font = Theme.font(Enum.Font.SourceSans)
            v1.Size = UDim2.new(0.6, -10, 0, 35)
            v1.Position = UDim2.new(1, -400, 0.5, 0)
            v1.AnchorPoint = Vector2.new(0, 0.5)
            v4 = Utility:AddNewRowObject(u12, "Developer Console", v1)
            v4.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DeveloperConsoleButton

            v3(v4)
        end

        if RunService:IsStudio() then
            makeDevConsoleOption()
            return
        end

        spawn(function()
            -- Line: 3329
            -- upvalues: PlayerPermissionsModule (upval), Players (upval), makeDevConsoleOption (val)
            if PlayerPermissionsModule.CanPlayerManagePlaceAsync(Players.LocalPlayer) then
                makeDevConsoleOption()
            end
        end)
    end

    local function createUiToggleOptions()
        -- Line: 3338
        -- upvalues: u896 (upval), u890 (upval), RobloxTranslator (upval), u12 (val), Utility (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), GuiService (upval), LocalPlayer (upval)
        local v1, v2, v3, v4, v5

        if not u896 and not u890 then
            local v6, v7, v8 = Utility:AddNewRow(
                u12,
                "BillboardGui Visibility",
                "Selector",
                {"All visible", "Hide nameplates/bubble chat"},
                1
            )
            u12.uiToggleRow = v6
            u12.uiToggleFrame = v7
            u12.uiToggleSelector = v8
            u12.uiToggleRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UiToggleRow

            u12.uiToggleSelector.IndexChanged:connect(function(a1) -- Line: 3407; upvalues: GuiService (upval)
                GuiService:ToggleGuiIsVisibleIfAllowed(Enum.GuiType.PlayerNameplates)
            end)

            return
        end

        local v9 = {
            {
                label = "Custom",
                layoutOrderKey = "UiToggleRowCustom",
                type = Enum.GuiType.Custom,
            },
            {
                label = "CustomBillboards",
                layoutOrderKey = "UiToggleRowBillboards",
                type = Enum.GuiType.CustomBillboards,
            },
            {
                label = "PlayerNameplates",
                layoutOrderKey = "UiToggleRowNameplates",
                type = Enum.GuiType.PlayerNameplates,
            },
        }
        local v10 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local v11 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")
        u12.uiToggleSelectors = {}

        for i, j in v9 do
            v4 = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.GameSettings.GuiVisibility.ShowGuiType",
                {GuiType = j.label}
            )
            v5, v1, v2 = Utility:AddNewRow(
                u12,
                v4,
                "Selector",
                {v10, v11},
                1
            )
            v5.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER[j.layoutOrderKey]

            v2.IndexChanged:Connect(function(a1) -- Line: 3366; upvalues: GuiService (upval), j (val)
                if (if not GuiService:GetGuiIsVisible(j.type) then 2 else 1) ~= a1 then
                    GuiService:ToggleGuiIsVisibleIfAllowed(j.type)
                end
            end)

            u12.uiToggleSelectors[j.label] = {
                label = v4,
                type = j.type,
                row = v5,
                frame = v1,
                selector = v2,
            }
        end

        local v12 = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.GuiVisibility.Freecam")
        v3, v4, v5 = Utility:AddNewRow(
            u12,
            v12,
            "Selector",
            {v11, v10},
            1
        )
        u12.freecamRow = v3
        u12.freecamFrame = v4
        u12.freecamSelector = v5
        u12.freecamRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FreecamToggleRow

        u12.freecamSelector.IndexChanged:Connect(function(a1) -- Line: 3388; upvalues: LocalPlayer (upval)
            local FreecamScript = LocalPlayer:FindFirstChild("FreecamScript", true)

            if not FreecamScript then
                warn("Freecam not present")
                return
            end

            FreecamScript:SetAttribute("FreecamEnabled", a1 == 2)
        end)
    end

    local function updateUiToggleSelection()
        -- Line: 3413
        -- upvalues: u896 (upval), u890 (upval), u12 (val), GuiService (upval), LocalPlayer (upval)
        local v1

        if not u896 and not u890 then
            local v2

            if not u12.uiToggleSelector then
                return
            end

            if (if not GuiService:GetGuiIsVisible(Enum.GuiType.PlayerNameplates) then 2 else 1)
                == u12.uiToggleSelector:GetSelectedIndex() then
                return
            end

            u12.uiToggleSelector:SetSelectionIndex(v2)

            return
        end

        if not u12.uiToggleSelectors then
            return
        end

        local v3 = nil
        local v4 = nil

        for i, j in u12.uiToggleSelectors, v3, v4 do
            v1 = if not GuiService:GetGuiIsVisible(j.type) then 2 else 1

            if v1 ~= j.selector:GetSelectedIndex() then
                j.selector:SetSelectionIndex(v1)
            end
        end

        local FreecamScript = LocalPlayer:FindFirstChild("FreecamScript", true)

        if not FreecamScript then
            return
        end

        u12.freecamSelector:SetSelectionIndex(if not FreecamScript:GetAttribute("FreecamEnabled") then 1 else 2)
    end

    local function isValidDeviceList(a1, a2, a3) -- Line: 3455
        local v1 = a1

        if v1 then
            v1 = a2

            if v1 then
                v1 = a3

                if v1 then
                    v1 = false

                    if #a1 > 0 then
                        v1 = false

                        if a3 > 0 then
                            v1 = false

                            if a3 <= #a1 then
                                v1 = #a1 == #a2
                            end
                        end
                    end
                end
            end
        end

        return v1
    end

    local function SwitchOutputDevice(a1, a2) -- Line: 3468; upvalues: SoundService (upval), u791 (upval)
        SoundService:SetOutputDevice(a1, a2)
        u791:info("[SwitchOutputDevice] Setting SS Speaker Device To {} {}", a1, a2)
    end

    local function createDeviceOptions(a1)
        -- Line: 3473
        -- upvalues: u12 (val), RobloxTranslator (upval), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: GetFIntVoiceChatDeviceChangeDebounceDelay (upval), default_2 (upval), SoundService (upval)
        -- upvalues: u791 (upval), GetFFlagEnableCrossExpVoice (upval), default_3 (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval)
        local v1 = u12[a1 .. "DeviceIndex"] or 0
        local v2 = u12[a1 .. "DeviceNames"] or {}
        local v3 = u12[a1 .. "DeviceGuids"] or {}
        local v4 = u12
        local v5 = a1 .. "DeviceFrame"
        local v6 = u12
        local v7 = a1 .. "DeviceSelector"
        local v8, v9, v10 = Utility:AddNewRow(u12, not (a1 ~= "Input") and RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.InputDevice") or RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.OutputDevice"), "Selector", v2, v1)
        v4[v5] = v8
        _ = v9
        v6[v7] = v10
        v4 = u12[a1 .. "DeviceFrame"]
        local DeviceFrameInput = not (a1 ~= "Input") and SETTINGS_MENU_LAYOUT_ORDER.DeviceFrameInput
            or SETTINGS_MENU_LAYOUT_ORDER.DeviceFrameOutput
        v4.LayoutOrder = DeviceFrameInput
        v4 = u12
        v5 = a1 .. "DeviceInfo"
        v6 = {Name = v1 > 0 and v2[v1] or nil}
        v6.Guid = v1 > 0 and v3[v1] or nil
        v4[v5] = v6
        v4 = u12
        v5 = a1 .. "PrevDeviceName"
        v4[v5] = u12[a1 .. "DeviceInfo"].Name
        local u127 = 0
        local u129 = GetFIntVoiceChatDeviceChangeDebounceDelay()

        u12[a1 .. "DeviceSelector"].IndexChanged:connect(function(a1_2)
            -- Line: 3496
            -- upvalues: u12 (upval), a1 (val), u127 (ref), u129 (val), default_2 (upval), SoundService (upval)
            -- upvalues: u791 (upval), GetFFlagEnableCrossExpVoice (upval), default_3 (upval)
            -- upvalues: reportSettingsChangeForAnalytics (upval)
            if u12[a1 .. "DeviceInfo"].Name == u12[a1 .. "DeviceNames"][a1_2]
                and u12[a1 .. "DeviceInfo"].Guid == u12[a1 .. "DeviceGuids"][a1_2] then
                return
            end

            local v1 = u127 + 1
            wait(u129)

            if v1 == v1 then
                u127 = 0
                local v2 = u12
                local v3 = a1 .. "DeviceInfo"
                v2[v3] = {
                    Name = u12[a1 .. "DeviceNames"][a1_2],
                    Guid = u12[a1 .. "DeviceGuids"][a1_2],
                }
                local Name = u12[a1 .. "DeviceInfo"].Name
                local Guid = u12[a1 .. "DeviceInfo"].Guid

                if not u12.VoiceChatOptionsEnabled then
                    SoundService:SetOutputDevice(Name, Guid)
                    u791:info("[SwitchOutputDevice] Setting SS Speaker Device To {} {}", Name, Guid)
                else
                    default_2:SwitchDevice(a1, Name, Guid)
                end

                if GetFFlagEnableCrossExpVoice() then
                    u791:debug("[GameSettings] Changing {} device to {} {} ", a1, Name, Guid)

                    if a1 ~= "Input" then
                        default_3:changeOutputDevice(Name, Guid)
                    else
                        default_3:changeInputDevice(Name, Guid)
                    end
                end

                reportSettingsChangeForAnalytics(a1, u12[a1 .. "PrevDeviceName"], Name)

                u12[a1 .. "PrevDeviceName"] = Name
            end
        end)
    end

    local function createBadgeVisibilityOptions()
        -- Line: 3538
        -- upvalues: PlayerPermissionsModule (upval), LocalPlayer (upval), RobloxTranslator (upval), u952 (upval)
        -- upvalues: u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), GameSettings (upval)
        spawn(function()
            -- Line: 3539
            -- upvalues: PlayerPermissionsModule (upval), LocalPlayer (upval), RobloxTranslator (upval), u952 (upval)
            -- upvalues: u12 (upval), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), GameSettings (upval)
            local v1 = 2

            if PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(LocalPlayer) then
                v1 = 1
            end

            local v2 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Show")
            local v3 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Hide")
            local v4 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Description.PeoplesNames")
            local v5 = u12
            local v6 = u12
            local v7 = u12
            local v8 = {v3, v2}
            local v9, v10, v11 = Utility:AddNewRow(u12, if not u952 then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.DisplayBadges") else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MyBadges"), "Selector", v8, v1, nil, v4)
            v5.badgeVisibleRow = v9
            v6.badgeVisibleFrame = v10
            v7.badgeVisibleSelector = v11
            u12.badgeVisibleRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.BadgeVisibilityFrame

            u12.badgeVisibleSelector.IndexChanged:connect(function(a1)
                -- Line: 3553
                -- upvalues: GameSettings (upval), PlayerPermissionsModule (upval), LocalPlayer (upval)
                GameSettings.BadgeVisible = a1 == 2
                local SetPlayerInExperienceNameEnabled = PlayerPermissionsModule.SetPlayerInExperienceNameEnabled
                local v1 = a1 == 1

                SetPlayerInExperienceNameEnabled(LocalPlayer, v1)
            end)
        end)
    end

    local function createChatModerationOptions()
        -- Line: 3560
        -- upvalues: u12 (val), Utility (upval), u121 (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), CorePackages (upval)
        -- upvalues: Signals (upval), reportSettingsChangeForAnalytics (upval)
        local v1 = u12
        local v2 = u12
        local v3, v4, v5 = Utility:AddNewRow(
            u12,
            u121:Format("CoreScripts.InGameMenu.GameSettings.ReadOnlyView"),
            "Selector",
            {u121:Format("InGame.CommonUI.Label.Off"), (u121:Format("InGame.CommonUI.Label.On"))},
            1,
            nil,
            (u121:Format("CoreScripts.InGameMenu.GameSettings.ReadOnlyViewDescription"))
        )
        v1.ChatModerationFrame = v3
        _ = v4
        v2.ChatModerationSelector = v5
        u12.ChatModerationFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ChatModerationFrame
        u12.ChatModerationFrame.Visible = false
        local u51 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetChatModerationStore(false)
        u12.ChatModerationDisposeEffect = Signals.createEffect(function(a1)
            -- Line: 3584
            -- upvalues: u12 (upval), u51 (val)
            u12.ChatModerationFrame.Visible = u51.getIsSettingVisible(a1)
            local v1 = if not u51.getIsSettingEnabled(a1) then 1 else 2

            if u12.ChatModerationSelector:GetSelectedIndex() ~= v1 then
                u12.ChatModerationSelector:SetSelectionIndex(v1)
            end
        end)

        u12.ChatModerationSelector.IndexChanged:connect(function(a1)
            -- Line: 3593
            -- upvalues: u51 (val), reportSettingsChangeForAnalytics (upval)
            local v1
            u51.setIsSettingEnabled(a1 == 2)
            reportSettingsChangeForAnalytics("moderate_chat", not v1, v1)
        end)

        u51.initialize()
    end

    local function createAIRephraseSettingOptions()
        -- Line: 3602
        -- upvalues: RobloxTranslator (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: CorePackages (upval), GetFIntDebounceAIRephraseSettingDelay (upval), Signals (upval)
        -- upvalues: TextChatService (upval), reportSettingsChangeForAnalytics (upval), u958 (upval)
        -- upvalues: ThrottleFunctionCall (upval)
        local v1 = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AIRephraseMessages")
        local v2 = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AIRephraseMessagesDescription")
        local v3 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local v4 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")
        local v5 = u12
        local v6 = u12
        local v7, v8, v9 = Utility:AddNewRow(
            u12,
            v1,
            "Selector",
            {v4, v3},
            1,
            nil,
            v2
        )
        v5.AIRephraseFrame = v7
        _ = v8
        v6.AIRephraseSelector = v9
        u12.AIRephraseFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AIRephraseFrame
        u12.AIRephraseFrame.Visible = false
        local u54 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetUserChatSettingsStore.getAIRephraseSettingStore(false)
        local u56 = GetFIntDebounceAIRephraseSettingDelay()
        v8 = u56 > 0
        local u65 = if not u54.getIsSettingEnabled(false) then 1 else 2
        u12.AIRephraseDisposeEffect = Signals.createEffect(function(a1)
            -- Line: 3628
            -- upvalues: u12 (upval), u54 (val), u65 (ref)
            u12.AIRephraseFrame.Visible = u54.getIsSettingVisible(a1)
            local v1 = if not u54.getIsSettingEnabled(a1) then 1 else 2

            if u12.AIRephraseSelector:GetSelectedIndex() ~= v1 then
                u65 = v1
                u12.AIRephraseSelector:SetSelectionIndex(v1)
            end
        end)

        local function v10(a1)
            -- Line: 3639
            -- upvalues: u65 (ref), TextChatService (upval), u54 (val), reportSettingsChangeForAnalytics (upval)
            -- upvalues: u12 (upval)
            if a1 == u65 then
                return
            end

            local u3 = a1 == 2
            task.spawn(function()
                -- Line: 3645
                -- upvalues: TextChatService (upval), u3 (val), u54 (upval), u65 (upval), a1 (val)
                -- upvalues: reportSettingsChangeForAnalytics (upval), u12 (upval)
                local v1 = if not u3 then "Disabled" else "Enabled"

                if not TextChatService:OnUserChatSettingUpdateAsync("allowAIRephrase", v1) then
                    v1 = u65
                    u12.AIRephraseSelector:SetSelectionIndex(v1)

                    return
                end

                u54.setIsSettingEnabled(u3)

                u65 = a1
                reportSettingsChangeForAnalytics("ai_rephrase", not u3, u3)
            end)
        end

        if not u958 then
            u12.AIRephraseSelector.IndexChanged:connect(if not v8 then v10 else ThrottleFunctionCall(u56, v10))
        elseif not v8 then
            u12.AIRephraseSelector.IndexChanged:connect(v10)
        else
            local u77 = nil
            u12.AIRephraseSelector.IndexChanged:connect(function(a1)
                -- Line: 3662
                -- upvalues: u77 (ref), u56 (val), u65 (ref), TextChatService (upval), u54 (val)
                -- upvalues: reportSettingsChangeForAnalytics (upval), u12 (upval)
                if u77 then
                    task.cancel(u77)
                end

                u77 = task.delay(
                    u56,
                    function()
                        -- Line: 3666
                        -- upvalues: u77 (upval), a1 (val), u65 (upval), TextChatService (upval), u54 (upval)
                        -- upvalues: reportSettingsChangeForAnalytics (upval), u12 (upval)
                        u77 = nil
                        local u1 = a1

                        if u1 == u65 then
                            return
                        end

                        local u4 = u1 == 2
                        task.spawn(function()
                            -- Line: 3645
                            -- upvalues: TextChatService (upval), u4 (val), u54 (upval), u65 (upval), u1 (val)
                            -- upvalues: reportSettingsChangeForAnalytics (upval), u12 (upval)
                            local v1 = if not u4 then "Disabled" else "Enabled"

                            if not TextChatService:OnUserChatSettingUpdateAsync("allowAIRephrase", v1) then
                                v1 = u65
                                u12.AIRephraseSelector:SetSelectionIndex(v1)

                                return
                            end

                            u54.setIsSettingEnabled(u4)

                            u65 = u1
                            reportSettingsChangeForAnalytics("ai_rephrase", not u4, u4)
                        end)
                    end
                )
            end)
        end
    end

    local function createChatSummariesSettingOptions()
        -- Line: 3679
        -- upvalues: RobloxTranslator (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: CorePackages (upval), GetFIntDebounceChatSummariesSettingDelay (upval), Signals (upval)
        -- upvalues: TextChatService (upval), reportSettingsChangeForAnalytics (upval)
        local v1 = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.ChatSummaries")
        local v2 = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.ChatSummariesDescription")
        local v3 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local v4 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")
        local v5 = u12
        local v6 = u12
        local v7, v8, v9 = Utility:AddNewRow(
            u12,
            v1,
            "Selector",
            {v4, v3},
            1,
            nil,
            v2
        )
        v5.ChatSummariesFrame = v7
        _ = v8
        v6.ChatSummariesSelector = v9
        u12.ChatSummariesFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ChatSummariesFrame
        u12.ChatSummariesFrame.Visible = false
        local u54 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetUserChatSettingsStore.getChatSummariesSettingStore(false)
        local u56 = GetFIntDebounceChatSummariesSettingDelay()
        v8 = u56 > 0
        local u65 = if not u54.getIsSettingEnabled(false) then 1 else 2
        u12.ChatSummariesDisposeEffect = Signals.createEffect(function(a1)
            -- Line: 3705
            -- upvalues: u12 (upval), u54 (val), u65 (ref)
            u12.ChatSummariesFrame.Visible = u54.getIsSettingVisible(a1)
            local v1 = if not u54.getIsSettingEnabled(a1) then 1 else 2

            if u12.ChatSummariesSelector:GetSelectedIndex() ~= v1 then
                u65 = v1
                u12.ChatSummariesSelector:SetSelectionIndex(v1)
            end
        end)

        if not v8 then
            u12.ChatSummariesSelector.IndexChanged:connect(function(a1)
                -- Line: 3716
                -- upvalues: u65 (ref), TextChatService (upval), u54 (val), reportSettingsChangeForAnalytics (upval)
                -- upvalues: u12 (upval)
                if a1 == u65 then
                    return
                end

                local u3 = a1 == 2
                task.spawn(function()
                    -- Line: 3722
                    -- upvalues: TextChatService (upval), u3 (val), u54 (upval), u65 (upval), a1 (val)
                    -- upvalues: reportSettingsChangeForAnalytics (upval), u12 (upval)
                    local v1 = if not u3 then "Disabled" else "Enabled"

                    if not TextChatService:OnUserChatSettingUpdateAsync("AllowThirdPartySummary", v1) then
                        v1 = u65
                        u12.ChatSummariesSelector:SetSelectionIndex(v1)

                        return
                    end

                    u54.setIsSettingEnabled(u3)

                    u65 = a1
                    reportSettingsChangeForAnalytics("chat_summaries", not u3, u3)
                end)
            end)
        else
            local u76 = nil
            u12.ChatSummariesSelector.IndexChanged:connect(function(a1)
                -- Line: 3738
                -- upvalues: u76 (ref), u56 (val), u65 (ref), TextChatService (upval), u54 (val)
                -- upvalues: reportSettingsChangeForAnalytics (upval), u12 (upval)
                if u76 then
                    task.cancel(u76)
                end

                u76 = task.delay(
                    u56,
                    function()
                        -- Line: 3742
                        -- upvalues: u76 (upval), a1 (val), u65 (upval), TextChatService (upval), u54 (upval)
                        -- upvalues: reportSettingsChangeForAnalytics (upval), u12 (upval)
                        u76 = nil
                        local u1 = a1

                        if u1 == u65 then
                            return
                        end

                        local u4 = u1 == 2
                        task.spawn(function()
                            -- Line: 3722
                            -- upvalues: TextChatService (upval), u4 (val), u54 (upval), u65 (upval), u1 (val)
                            -- upvalues: reportSettingsChangeForAnalytics (upval), u12 (upval)
                            local v1 = if not u4 then "Disabled" else "Enabled"

                            if not TextChatService:OnUserChatSettingUpdateAsync("AllowThirdPartySummary", v1) then
                                v1 = u65
                                u12.ChatSummariesSelector:SetSelectionIndex(v1)

                                return
                            end

                            u54.setIsSettingEnabled(u4)

                            u65 = u1
                            reportSettingsChangeForAnalytics("chat_summaries", not u4, u4)
                        end)
                    end
                )
            end)
        end
    end

    local function createVoiceTypingModeSettingOptions()
        -- Line: 3752
        -- upvalues: u121 (upval), u791 (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: CorePackages (upval), Signals (upval), reportSettingsChangeForAnalytics (upval)
        local v1, v2, v3, v4, v5
        local u0 = {"standard", "continuous"}

        local function formatWithFallback(a1, a2)
            -- Line: 3757
            -- upvalues: u121 (upval), u791 (upval)
            -- types: a1: string, a2: string
            local success, err = pcall(function() -- Line: 3758; upvalues: u121 (upval), a1 (val)
                return u121:Format(a1)
            end)

            if success then
                return err
            end

            u791:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", a1)

            return a2
        end

        local v6 = u12
        local v7 = u12
        local v8 = Utility
        local u8 = "CoreScripts.InGameMenu.GameSettings.VoiceTypingMode"
        local success, err = pcall(function() -- Line: 3758; upvalues: u121 (upval), u8 (val)
            return u121:Format(u8)
        end)

        if success then
            v5 = err
        else
            u791:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", "CoreScripts.InGameMenu.GameSettings.VoiceTypingMode")

            v5 = "Voice typing mode"
        end

        local v9 = {}
        local u23 = "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeStandard"
        local success_2, err_2 = pcall(function() -- Line: 3758; upvalues: u121 (upval), u23 (val)
            return u121:Format(u23)
        end)

        if success_2 then
            v1 = err_2
        else
            u791:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeStandard")

            v1 = "Manual Send"
        end

        local u36 = "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeContinuous"
        local success_3, err_3 = pcall(function() -- Line: 3758; upvalues: u121 (upval), u36 (val)
            return u121:Format(u36)
        end)

        if success_3 then
            v2 = err_3
        else
            u791:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeContinuous")

            v2 = "Auto Send"
        end

        v9[1] = v1
        v9[2] = v2
        v8, v3, v4 = v8:AddNewRow(u12, v5, "Selector", v9, 1)
        v6.VoiceTypingModeFrame = v8
        _ = v3
        v7.VoiceTypingModeSelector = v4
        u12.VoiceTypingModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VoiceTypingModeFrame
        local u91 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetDictationModeSettingStore(false)
        u12.VoiceTypingModeDisposeEffect = Signals.createEffect(function(a1)
            -- Line: 3785
            -- upvalues: u0 (val), u91 (val), u12 (upval)
            local v1 = table.find(u0, u91.getMode(a1)) or 1

            if u12.VoiceTypingModeSelector:GetSelectedIndex() ~= v1 then
                u12.VoiceTypingModeSelector:SetSelectionIndex(v1)
            end
        end)

        u12.VoiceTypingModeSelector.IndexChanged:connect(function(a1)
            -- Line: 3792
            -- upvalues: u91 (val), u0 (val), reportSettingsChangeForAnalytics (upval)
            local v1 = u91.getMode(false)
            local v2 = u0[a1]

            if v2 ~= nil and v2 ~= v1 then
                u91.setMode(v2)
                reportSettingsChangeForAnalytics("voice_typing_mode", v1, v2)
            end
        end)
    end

    local function createChatNotificationsSettingOptions()
        -- Line: 3803
        -- upvalues: CorePackages (upval), RobloxTranslator (upval), u12 (val), Utility (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), reportSettingsChangeForAnalytics (upval)
        local ToastNotification = require(CorePackages.Workspace.Packages.ToastNotification)
        local default = ToastNotification.ToastNotificationSnoozeManager.default
        local NotificationGroups = ToastNotification.NotificationGroups
        local ToastNotificationTypeModule = ToastNotification.ToastNotificationTypeModule
        local NotificationSnoozedSignal = ToastNotification.Signals.NotificationSnoozedSignal
        local NotificationTypeEnum = ToastNotificationTypeModule.NotificationTypeEnum
        local SnoozeActionEnum = ToastNotificationTypeModule.SnoozeActionEnum
        local u14 = {Off = 1, On = 2}
        local v1 = RobloxTranslator:FormatByKey("Feature.Chat.Label.InGameFriendsChatNotifications")
        local v2 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local v3 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

        local function getSelectorIndex() -- Line: 3821; upvalues: default (val), NotificationTypeEnum (val)
            if default:isSnoozedNotificationType(NotificationTypeEnum.ChatNewMessage) then
                return 1
            end

            return 2
        end

        local Off = if not default:isSnoozedNotificationType(NotificationTypeEnum.ChatNewMessage) then
            u14.On
        else
            u14.Off
        local v4 = u12
        local v5 = u12
        local v6, v7, v8 = Utility:AddNewRow(
            u12,
            v1,
            "Selector",
            {v3, v2},
            Off
        )
        v4.ChatNotificationsFrame = v6
        _ = v7
        v5.ChatNotificationsSelector = v8
        u12.ChatNotificationsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ChatNotificationsFrame

        u12.ChatNotificationsSelector.IndexChanged:connect(function(a1)
            -- Line: 3836
            -- upvalues: Off (ref), default (val), NotificationGroups (val), reportSettingsChangeForAnalytics (upval)
            if a1 == Off then
                return
            end

            local v1 = Off == 2
            local v2 = a1 == 2
            Off = a1

            if not v2 then
                default:snoozeNotification({
                    durationMinutes = -1,
                    context = "InGameSettings",
                    notificationType = NotificationGroups.ChatLandingNotificationsGroup,
                })
            else
                default:unmuteNotification({
                    context = "InGameSettings",
                    notificationType = NotificationGroups.ChatLandingNotificationsGroup,
                })
            end

            reportSettingsChangeForAnalytics("chat_notifications", v1, v2)
        end)

        NotificationSnoozedSignal:connect(function(a1)
            -- Line: 3862
            -- upvalues: NotificationTypeEnum (val), SnoozeActionEnum (val), u12 (upval), Off (ref)
            if a1.notificationType ~= NotificationTypeEnum.ChatNewMessage then
                return
            end

            local v1 = if a1.actionType ~= SnoozeActionEnum.Mute then 2 else 1

            if u12.ChatNotificationsSelector:GetSelectedIndex() ~= v1 then
                Off = v1
                u12.ChatNotificationsSelector:SetSelectionIndex(v1)
            end
        end)

        u12.Displayed.Event:Connect(function()
            -- Line: 3877
            -- upvalues: default (val), NotificationTypeEnum (val), u14 (val), u12 (upval), Off (ref)
            local Off_2 = if not default:isSnoozedNotificationType(NotificationTypeEnum.ChatNewMessage) then
                u14.On
            else
                u14.Off

            if u12.ChatNotificationsSelector:GetSelectedIndex() ~= Off_2 then
                Off = Off_2
                u12.ChatNotificationsSelector:SetSelectionIndex(Off_2)
            end
        end)
    end

    local function createCameraDeviceOptions()
        -- Line: 3889
        -- upvalues: u12 (val), u780 (upval), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), u791 (upval)
        -- upvalues: UserGameSettings (upval), reportSettingsChangeForAnalytics (upval)
        local v1 = u12.CameraDeviceIndex or 1
        local CameraDeviceNames = u12.CameraDeviceNames or {}
        local CameraDeviceGuids = u12.CameraDeviceGuids or {}
        local v2 = u12
        local v3 = u12
        local v4, v5, v6 = Utility:AddNewRow(u12, u780, "Selector", CameraDeviceNames, v1)
        v2.CameraDeviceFrame = v4
        _ = v5
        v3.CameraDeviceSelector = v6
        u12.CameraDeviceFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.CameraDeviceFrame
        v2 = u12
        v3 = {Name = v1 > 0 and CameraDeviceNames[v1] or nil}
        v3.Guid = v1 > 0 and CameraDeviceGuids[v1] or nil
        v2.CameraDeviceInfo = v3
        u12.prevCameraDeviceName = u12.CameraDeviceInfo.Name

        u12.CameraDeviceSelector.IndexChanged:connect(function(a1)
            -- Line: 3906
            -- upvalues: u12 (upval), u791 (upval), UserGameSettings (upval), reportSettingsChangeForAnalytics (upval)
            if u12.CameraDeviceInfo.Name == u12.CameraDeviceNames[a1]
                and u12.CameraDeviceInfo.Guid == u12.CameraDeviceGuids[a1] then
                return
            end

            u12.CameraDeviceInfo = {Name = u12.CameraDeviceNames[a1], Guid = u12.CameraDeviceGuids[a1]}
            local Guid = u12.CameraDeviceInfo.Guid

            u791:info("Changed webcam to: {}", Guid)

            UserGameSettings.DefaultCameraID = Guid
            reportSettingsChangeForAnalytics("video_camera", u12.prevCameraDeviceName or "None", u12.CameraDeviceInfo.Name)

            u12.prevCameraDeviceName = u12.CameraDeviceInfo.Name
        end)
    end

    local function updateAudioDevices(a1)
        -- Line: 3931
        -- upvalues: SoundService (upval), u121 (upval), u12 (val), GetFFlagVoiceChatUILogging (upval), u791 (upval)
        -- upvalues: createDeviceOptions (val)
        local success, err, v1, v2 = pcall(function() -- Line: 3932; upvalues: a1 (val), SoundService (upval)
            if a1 == "Input" then
                return SoundService:GetInputDevices()
            end

            return SoundService:GetOutputDevices()
        end)

        if not success then
            if GetFFlagVoiceChatUILogging() then
                u791:warning("Errors in get {} device info", a1)
            end

            u12[a1 .. "DeviceNames"] = {}
            u12[a1 .. "DeviceGuids"] = {}
            u12[a1 .. "DeviceIndex"] = 0
        else
            local v3 = err

            if v3 then
                v3 = v1

                if v3 then
                    v3 = v2

                    if v3 then
                        v3 = false

                        if #err > 0 then
                            v3 = false

                            if v2 > 0 then
                                v3 = false

                                if v2 <= #err then
                                    v3 = #err == #v1
                                end
                            end
                        end
                    end
                end
            end

            if not v3 then
                if GetFFlagVoiceChatUILogging() then
                    u791:warning("Errors in get {} device info", a1)
                end

                u12[a1 .. "DeviceNames"] = {}
                u12[a1 .. "DeviceGuids"] = {}
                u12[a1 .. "DeviceIndex"] = 0
            else
                if v1[1] == "" then
                    err[1] = (u121:Format("CoreScripts.InGameMenu.GameSettings.Default"))
                        .. " (" .. err[1] .. ")"
                end

                u12[a1 .. "DeviceNames"] = err
                u12[a1 .. "DeviceGuids"] = v1
                u12[a1 .. "DeviceIndex"] = v2
            end
        end

        if not u12[a1 .. "DeviceSelector"] then
            createDeviceOptions(a1)
            return
        end

        u12[a1 .. "DeviceSelector"]:UpdateOptions(err)
        u12[a1 .. "DeviceSelector"]:SetSelectionIndex(v2)
    end

    local function updateVoiceChatDevices(a1)
        -- Line: 3964
        -- upvalues: GetFFlagVoiceChatUILogging (upval), u791 (upval), SoundService (upval), u121 (upval), u12 (val)
        -- upvalues: createDeviceOptions (val)
        local v1

        if a1 ~= "Input" and a1 ~= "Output" and GetFFlagVoiceChatUILogging() then
            u791:warning("{} is not supported in VoiceChat devices", a1)
        end

        local success, err, v2, v3 = pcall(function() -- Line: 3971; upvalues: a1 (val), SoundService (upval)
            if a1 == "Input" then
                return SoundService:GetInputDevices()
            end

            return SoundService:GetOutputDevices()
        end)

        if not success then
            if GetFFlagVoiceChatUILogging() then
                if not (#err > 0) then
                    u791:warning("Empty deviceNames list for {}", a1)
                else
                    u791:warning("Errors in get {} device info success: {}", a1, success)
                end
            end

            u12[a1 .. "DeviceNames"] = {}
            u12[a1 .. "DeviceGuids"] = {}
            u12[a1 .. "DeviceIndex"] = 0
        else
            v1 = err

            if v1 then
                v1 = v2

                if v1 then
                    v1 = v3

                    if v1 then
                        v1 = false

                        if #err > 0 then
                            v1 = false

                            if v3 > 0 then
                                v1 = false

                                if v3 <= #err then
                                    v1 = #err == #v2
                                end
                            end
                        end
                    end
                end
            end

            if not v1 then
                if GetFFlagVoiceChatUILogging() then
                    if not (#err > 0) then
                        u791:warning("Empty deviceNames list for {}", a1)
                    else
                        u791:warning("Errors in get {} device info success: {}", a1, success)
                    end
                end

                u12[a1 .. "DeviceNames"] = {}
                u12[a1 .. "DeviceGuids"] = {}
                u12[a1 .. "DeviceIndex"] = 0
            else
                if v2[1] == "" then
                    err[1] = (u121:Format("CoreScripts.InGameMenu.GameSettings.Default"))
                        .. " (" .. err[1] .. ")"
                end

                u12[a1 .. "DeviceNames"] = err
                u12[a1 .. "DeviceGuids"] = v2
                u12[a1 .. "DeviceIndex"] = v3
            end
        end

        if u12[a1 .. "DeviceSelector"] then
            u12[a1 .. "DeviceSelector"]:UpdateOptions(err)
            u12[a1 .. "DeviceSelector"]:SetSelectionIndex(v3)
        else
            createDeviceOptions(a1)
        end

        if u12[a1 .. "DeviceFrame"] then
            if #err > 0 then
                v1 = u12[a1 .. "DeviceFrame"]
                v1.Visible = true

                return
            end

            v1 = u12[a1 .. "DeviceFrame"]
            v1.Visible = false
        end
    end

    local function updateCameraDevices()
        -- Line: 4023
        -- upvalues: VideoCaptureService (upval), u776 (upval), UserGameSettings (upval), u12 (val)
        -- upvalues: createCameraDeviceOptions (val)
        local CameraDevices = VideoCaptureService:GetCameraDevices()
        local v1 = {}
        local v2 = {}
        local v3 = 1

        table.insert(v1, u776)
        table.insert(v2, "{DefaultDeviceGuid}")

        for k, v in pairs(CameraDevices) do
            if k == UserGameSettings.DefaultCameraID then
                v3 = #v1 + 1
            end

            table.insert(v1, v)
            table.insert(v2, k)
        end

        u12.CameraDeviceNames = v1
        u12.CameraDeviceGuids = v2
        u12.CameraDeviceIndex = 0

        if u12.CameraDeviceSelector then
            u12.CameraDeviceSelector:UpdateOptions(v1)
        else
            createCameraDeviceOptions()
        end

        u12.CameraDeviceSelector:SetSelectionIndex(v3)
    end

    local u102 = nil
    local u103 = nil

    local function updateAudioOptions()
        -- Line: 4053
        -- upvalues: u12 (val), updateVoiceChatDevices (val), GetFFlagEnableCrossExpVoice (upval), default_3 (upval)
        -- upvalues: updateAudioDevices (val)
        if u12.VoiceChatOptionsEnabled then
            updateVoiceChatDevices("Input")
            updateVoiceChatDevices("Output")

            return
        end

        if GetFFlagEnableCrossExpVoice() and default_3:getIsConnected() then
            updateAudioDevices("Input")
        end

        updateAudioDevices("Output")
    end

    local function setupDeviceChangedListener()
        -- Line: 4065
        -- upvalues: SoundService (upval), u102 (ref), u12 (val), updateAudioOptions (val)
        if SoundService.DeviceListChanged then
            u102 = SoundService.DeviceListChanged:Connect(function()
                -- Line: 4067
                -- upvalues: u12 (upval), updateAudioOptions (upval)
                if u12.PageOpen then
                    updateAudioOptions()
                end
            end)
        end
    end

    local function setupVideoCameraDeviceChangedListener()
        -- Line: 4075
        -- upvalues: VideoCaptureService (upval), u103 (ref), u12 (val), updateCameraDevices (val)
        if VideoCaptureService.DevicesChanged then
            u103 = VideoCaptureService.DevicesChanged:Connect(function()
                -- Line: 4077
                -- upvalues: u12 (upval), updateCameraDevices (upval)
                if u12.PageOpen then
                    updateCameraDevices()
                end
            end)
        end
    end

    local function teardownDeviceChangedListener() -- Line: 4085; upvalues: SoundService (upval), u102 (ref)
        if SoundService.DeviceListChanged and u102 then
            u102:Disconnect()
        end
    end

    local function teardownVideoCameraDeviceChangedListener()
        -- Line: 4091
        -- upvalues: VideoCaptureService (upval), u103 (ref)
        if VideoCaptureService.DevicesChanged and u103 then
            u103:Disconnect()

            u103 = nil
        end
    end

    local u109 = nil
    local u110 = nil
    local u111 = nil

    local function setupUIScaleViewportChangedListener()
        -- Line: 4102
        -- upvalues: EngineFeature_3 (upval), FFlagUIScaleEngineOptions (upval), u109 (ref), RunService (upval)
        -- upvalues: u12 (val), refreshUIScaleRows (val), u110 (ref), createUIScaleOptionsImpl (val), u111 (ref)
        if not EngineFeature_3 then
            return
        end

        if FFlagUIScaleEngineOptions and not u109 then
            local u3 = 0
            u109 = RunService.Heartbeat:Connect(function(a1)
                -- Line: 4111
                -- upvalues: u3 (ref), u12 (upval), refreshUIScaleRows (upval)
                u3 = u3 + a1

                if u3 >= 0.1 and u12.PageOpen then
                    u3 = 0
                    refreshUIScaleRows()
                end
            end)
        end

        local function rebindToCurrentCamera()
            -- Line: 4120
            -- upvalues: u110 (upval), u12 (upval), FFlagUIScaleEngineOptions (upval), refreshUIScaleRows (upval)
            -- upvalues: createUIScaleOptionsImpl (upval)
            if u110 then
                u110:Disconnect()

                u110 = nil
            end

            local CurrentCamera = workspace.CurrentCamera

            if not CurrentCamera then
                return
            end

            u110 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 4130
                -- upvalues: u12 (upval), FFlagUIScaleEngineOptions (upval), refreshUIScaleRows (upval)
                -- upvalues: createUIScaleOptionsImpl (upval)
                if u12.PageOpen then
                    if FFlagUIScaleEngineOptions then
                        refreshUIScaleRows()
                        return
                    end

                    local success, err = pcall(createUIScaleOptionsImpl)

                    if not success then
                        warn("createUIScaleOptions failed: " .. tostring(err))
                    end
                end
            end)
        end

        rebindToCurrentCamera()

        u111 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(rebindToCurrentCamera)
    end

    local function teardownUIScaleViewportChangedListener()
        -- Line: 4148
        -- upvalues: u109 (ref), u110 (ref), u111 (ref), u57 (ref), u58 (ref)
        if u109 then
            u109:Disconnect()

            u109 = nil
        end

        if u110 then
            u110:Disconnect()

            u110 = nil
        end

        if u111 then
            u111:Disconnect()

            u111 = nil
        end

        u57 = nil
        u58 = nil
    end

    local function checkVoiceChatOptions() -- Line: 4168; upvalues: default_2 (upval), u12 (val)
        if default_2:VoiceChatAvailable() then
            u12.VoiceChatOptionsEnabled = true
        end
    end

    local function updateInputDeviceVisibility()
        -- Line: 4174
        -- upvalues: u12 (val), GetFFlagEnableCrossExpVoice (upval), default_3 (upval)
        local VoiceChatOptionsEnabled = u12.VoiceChatOptionsEnabled
            or GetFFlagEnableCrossExpVoice() and default_3:getIsConnected()

        if u12.InputDeviceFrame then
            u12.InputDeviceFrame.Visible = VoiceChatOptionsEnabled
        end
    end

    local u116 = false
    local u119 = nil

    if u313 then
        u119 = false
    end

    local function syncSelectorToVoiceState(a1) -- Line: 4188; upvalues: u12 (val), default_2 (upval), u556 (upval)
        local VoiceConnectDisconnectSelector = u12.VoiceConnectDisconnectSelector

        if not VoiceConnectDisconnectSelector then
            return
        end

        local VoiceToggleDisplayState = default_2:GetVoiceToggleDisplayState(a1)
        local v1 = if not VoiceToggleDisplayState then nil else u556[VoiceToggleDisplayState]

        if v1 and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= v1 then
            VoiceConnectDisconnectSelector:SetSelectionIndex(v1)
        end
    end

    local function createVoiceChatSelector()
        -- Line: 4200
        -- upvalues: u301 (upval), u12 (val), u121 (upval), default_2 (upval), Utility (upval)
        -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), u362 (upval), u556 (upval), u313 (upval)
        -- upvalues: GetFIntDebounceDisconnectButtonDelay (upval), u119 (ref), FFlagVoiceRewarmTelemetry (upval)
        -- upvalues: Constants_2 (upval), u348 (upval), u116 (ref), ThrottleFunctionCall (upval), u368 (upval)
        -- upvalues: debounce (upval), u288 (upval), GuiService (upval), u342 (upval), u319 (upval)
        local v1

        if u301 and u12.VoiceConnectDisconnectFrame and u12.VoiceConnectDisconnectSelector then
            return
        end

        local u9 = u121:Format("Feature.GameDetails.Label.VoiceChat")
        local v2 = u121:Format("Feature.SettingsHub.Label.Disconnected")
        local v3 = u121:Format("Feature.SettingsHub.Label.Connected")
        local v4 = u12
        local v5 = u12
        local v6, v7, v8 = Utility:AddNewRow(
            u12,
            u9,
            "Selector",
            {v2, v3},
            if not default_2:VoiceChatEnded() then 2 else 1
        )
        v4.VoiceConnectDisconnectFrame = v6
        _ = v7
        v5.VoiceConnectDisconnectSelector = v8
        u12.VoiceConnectDisconnectFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VoiceConnectDisconnectSelector
        v4 = default_2:getService()

        if u362 then
            local VoiceConnectDisconnectSelector = u12.VoiceConnectDisconnectSelector

            if VoiceConnectDisconnectSelector then
                local VoiceToggleDisplayState = default_2:GetVoiceToggleDisplayState(nil)
                v7 = if not VoiceToggleDisplayState then nil else u556[VoiceToggleDisplayState]

                if v7 and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= v7 then
                    VoiceConnectDisconnectSelector:SetSelectionIndex(v7)
                end
            end

            u12.Displayed.Event:Connect(function()
                -- Line: 4221
                -- upvalues: u12 (upval), default_2 (upval), u556 (upval)
                local VoiceConnectDisconnectSelector = u12.VoiceConnectDisconnectSelector

                if not VoiceConnectDisconnectSelector then
                    return
                end

                local VoiceToggleDisplayState = default_2:GetVoiceToggleDisplayState(nil)
                local v1 = if not VoiceToggleDisplayState then nil else u556[VoiceToggleDisplayState]

                if v1 and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= v1 then
                    VoiceConnectDisconnectSelector:SetSelectionIndex(v1)
                end
            end)
        elseif v4 and not u313 then
            v4.StateChanged:Connect(function(a1, a2)
                -- Line: 4225
                -- upvalues: u301 (upval), u12 (upval), default_2 (upval)
                if not u301 then
                    if a1 == a2 then
                        return
                    end

                    if a2 == Enum.VoiceChatState.Joined then
                        u12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                        return
                    end

                    if default_2:VoiceChatEnded() then
                        u12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                    end

                    return
                end

                if a1 == a2 then
                    return
                end

                if a2 == Enum.VoiceChatState.Joined
                    and u12.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 2 then
                    u12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                    return
                end

                if a2 ~= Enum.VoiceChatState.Ended
                    and a2 ~= Enum.VoiceChatState.Failed
                    and a2 ~= Enum.VoiceChatState.Idle then
                    return
                end

                if u12.VoiceConnectDisconnectSelector:GetSelectedIndex() == 1 then
                    return
                end

                u12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
            end)
        end

        local u89 = v1
        v6 = GetFIntDebounceDisconnectButtonDelay()
        v7 = v6 > 0

        function v8(a1)
            -- Line: 4259
            -- upvalues: u89 (ref), u313 (upval), u119 (upval), FFlagVoiceRewarmTelemetry (upval), default_2 (upval)
            -- upvalues: Constants_2 (upval), u348 (upval), u116 (upval), u12 (upval)
            if a1 == u89 then
                return
            end

            u89 = a1

            if u313 and u119 then
                return
            end

            if not FFlagVoiceRewarmTelemetry then
                default_2.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("clicked", (default_2:GetConnectDisconnectButtonAnalyticsData(a1 == 2)))
            else
                local ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2,
                    ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4 = default_2:GetConnectDisconnectButtonAnalyticsData(a1 == 2)
                default_2.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("clicked", ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2, ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4, default_2.joinVoiceButtonContext)
            end

            if a1 == 2 then
                default_2.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
                default_2:JoinVoice()
            elseif u348 then
                local v1 = default_2:getService()
                local v2 = false

                if v1 ~= nil then
                    v2 = v1.VoiceChatState == Enum.VoiceChatState.Failed
                end

                if not default_2:VoiceChatEnded() and not v2 then
                    default_2.pendingDisconnectReason = Constants_2.VOICE_DISCONNECT_REASON.USER_DISCONNECT
                    default_2:Leave()
                end
            elseif not default_2:VoiceChatEnded() then
                default_2.pendingDisconnectReason = Constants_2.VOICE_DISCONNECT_REASON.USER_DISCONNECT
                default_2:Leave()
            end

            if u116 then
                task.spawn(function() -- Line: 4303; upvalues: a1 (val), u12 (upval)
                    task.wait(0.5)

                    if a1 ~= 1 then
                        u12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                    end
                end)
            end
        end

        if not u362 then
            u12.VoiceConnectDisconnectSelector.IndexChanged:connect(if not v7 then v8 else ThrottleFunctionCall(v6, v8))
        else
            local function v9(a1) -- Line: 4313; upvalues: default_2 (upval), u116 (upval), u12 (upval)
                default_2:UserToggleVoice(a1 == 2)

                if u116 and a1 ~= 1 then
                    task.delay(
                        0.5,
                        function() -- Line: 4317; upvalues: u12 (upval)
                            u12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                        end
                    )
                end
            end

            local u105 = if not v7 then v9 else ThrottleFunctionCall(v6, v9)

            if u368 and v7 then
                u105 = debounce(v9, v6)
            end

            u12.VoiceConnectDisconnectSelector.IndexChanged:connect(function(a1, a2)
                -- Line: 4328
                -- upvalues: u105 (ref)
                if a2 then
                    u105(a1)
                end
            end)
        end

        if u288 then
            u12.VoiceConnectDisconnectFrame.SelectionChanged:Connect(function(a1, a2, a3)
                -- Line: 4342
                -- upvalues: u9 (val), u12 (upval), GuiService (upval)
                if a3
                    and a2
                    and a2.Parent
                    and a2.Parent.Name == u9 .. "Frame"
                    and a3.Name == "ImageButton"
                    and u12.Active then
                    GuiService.SelectedCoreObject = a2
                end
            end)
        end

        default_2:subscribe(
            "OnStateChanged",
            function(a1, a2)
                -- Line: 4349
                -- upvalues: u362 (upval), u12 (upval), default_2 (upval), u556 (upval), u313 (upval), u119 (upval)
                -- upvalues: u342 (upval), u319 (upval)
                if u362 then
                    local VoiceConnectDisconnectSelector = u12.VoiceConnectDisconnectSelector

                    if not VoiceConnectDisconnectSelector then
                        return
                    end

                    local VoiceToggleDisplayState = default_2:GetVoiceToggleDisplayState(a2)
                    local v1 = if not VoiceToggleDisplayState then nil else u556[VoiceToggleDisplayState]

                    if v1 and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= v1 then
                        VoiceConnectDisconnectSelector:SetSelectionIndex(v1)
                    end

                    return
                end

                if u313 then
                    u119 = true

                    if not u342 then
                        if a2 == Enum.VoiceChatState.Joined then
                            u12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                        end
                    elseif a2 == Enum.VoiceChatState.Joined
                        and u12.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 2 then
                        u12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                    end
                end

                if not u342 then
                    if a2 == Enum.VoiceChatState.Failed then
                        u12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                    end
                elseif a2 == Enum.VoiceChatState.Failed
                    and u12.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 1 then
                    u12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                end

                if u313 then
                    if u319 then
                        task.defer(function() -- Line: 4386; upvalues: u119 (upval)
                            u119 = false
                        end)
                        return
                    end

                    u119 = false
                end
            end
        )

        default_2:subscribe(
            "OnRequestMicPermissionRejected",
            function()
                -- Line: 4395
                -- upvalues: u116 (upval), u362 (upval), u12 (upval), default_2 (upval), u556 (upval), u313 (upval)
                -- upvalues: u119 (upval), u319 (upval)
                task.spawn(function()
                    -- Line: 4396
                    -- upvalues: u116 (upval), u362 (upval), u12 (upval), default_2 (upval), u556 (upval), u313 (upval)
                    -- upvalues: u119 (upval), u319 (upval)
                    task.wait(0.5)

                    u116 = true

                    if u362 then
                        local VoiceConnectDisconnectSelector = u12.VoiceConnectDisconnectSelector

                        if not VoiceConnectDisconnectSelector then
                            return
                        end

                        local VoiceToggleDisplayState = default_2:GetVoiceToggleDisplayState(nil)
                        local v1 = if not VoiceToggleDisplayState then nil else u556[VoiceToggleDisplayState]

                        if v1 and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= v1 then
                            VoiceConnectDisconnectSelector:SetSelectionIndex(v1)
                        end

                        return
                    end

                    if u313 then
                        u119 = true
                    end

                    u12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)

                    if u313 then
                        if u319 then
                            task.defer(function() -- Line: 4409; upvalues: u119 (upval)
                                u119 = false
                            end)
                            return
                        end

                        u119 = false
                    end
                end)
            end
        )
    end

    local function createVRComfortSettingOptions()
        -- Line: 4420
        -- upvalues: u121 (upval), GameSettings (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        local v1, v2, v3, v4, v5, v6
        local EnumItems = Enum.VRComfortSetting:GetEnumItems()
        local v7 = {
            title = "CoreScripts.InGameMenu.PageTitle.VRComfortSettings",
            description = "CoreScripts.InGameMenu.GameSettings.ComfortSettingsDescription",
            ["Enum.VRComfortSetting.Comfort"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingComfort",
            ["Enum.VRComfortSetting.Normal"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingNormal",
            ["Enum.VRComfortSetting.Expert"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingExpert",
            ["Enum.VRComfortSetting.Custom"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingCustom",
            vignetteEnabled = "CoreScripts.InGameMenu.GameSettings.VignetteEnabled",
            steppedRotationEnabled = "CoreScripts.InGameMenu.GameSettings.VRSteppedRotationEnabled",
            thirdPersonFixedCamEnabled = "CoreScripts.InGameMenu.GameSettings.VRThirdPersonFixedCamEnabled",
            on = "InGame.CommonUI.Label.On",
            off = "InGame.CommonUI.Label.Off",
        }
        local v8 = {}

        for i, v in ipairs(EnumItems) do
            v5 = u121
            v1 = v7[(tostring(v))]
            v8[i] = (v5:Format(v1))
        end

        local v9 = table.find(EnumItems, GameSettings.VRComfortSetting)
        local v10 = u12
        local v11 = u12
        local v12 = u12
        v4, v5, v6 = Utility:AddNewRow(u12, u121:Format("CoreScripts.InGameMenu.PageTitle.VRComfortSettings"), "Selector", v8, v9, nil, (u121:Format("CoreScripts.InGameMenu.GameSettings.ComfortSettingsDescription")))
        v10.VRComfortSettingFrame = v4
        v11.VRComfortSettingLabel = v5
        v12.VRComfortSettingSelector = v6
        u12.VRComfortSettingFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRComfortSettingFrame
        v10 = if not GameSettings.VignetteEnabled then 2 else 1
        v11 = u12
        v12 = u12
        v4 = u12
        v5, v6, v1 = Utility:AddNewRow(
            u12,
            u121:Format("CoreScripts.InGameMenu.GameSettings.VignetteEnabled"),
            "Selector",
            {u121:Format("InGame.CommonUI.Label.On"), (u121:Format("InGame.CommonUI.Label.Off"))},
            v10
        )
        v11.VRVignetteEnabledFrame = v5
        v12.VRVignetteEnabledLabel = v6
        v4.VRVignetteEnabledSelector = v1
        u12.VRVignetteEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRVignetteEnabledFrame
        v11 = if not GameSettings.VRSmoothRotationEnabled then 1 else 2
        v12 = u12
        v4 = u12
        v5 = u12
        v6, v1, v2 = Utility:AddNewRow(
            u12,
            u121:Format("CoreScripts.InGameMenu.GameSettings.VRSteppedRotationEnabled"),
            "Selector",
            {u121:Format("InGame.CommonUI.Label.On"), (u121:Format("InGame.CommonUI.Label.Off"))},
            v11
        )
        v12.VRSteppedRotationEnabledFrame = v6
        v4.VRSteppedRotationEnabledLabel = v1
        v5.VRSteppedRotationEnabledSelector = v2
        u12.VRSteppedRotationEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRSteppedRotationEnabledFrame
        v12 = if not GameSettings.VRThirdPersonFollowCamEnabled then 1 else 2
        v4 = u12
        v5 = u12
        v6 = u12
        v1, v2, v3 = Utility:AddNewRow(
            u12,
            u121:Format("CoreScripts.InGameMenu.GameSettings.VRThirdPersonFixedCamEnabled"),
            "Selector",
            {u121:Format("InGame.CommonUI.Label.On"), (u121:Format("InGame.CommonUI.Label.Off"))},
            v12
        )
        v4.VRThirdPersonFixedCamEnabledFrame = v1
        v5.VRThirdPersonFixedCamEnabledLabel = v2
        v6.VRThirdPersonFixedCamEnabledSelector = v3
        u12.VRThirdPersonFixedCamEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRThirdPersonFixedCamEnabledFrame

        local function u175(a1) -- Line: 4486; upvalues: u12 (upval)
            if a1 == Enum.VRComfortSetting.Custom then
                u12.VRVignetteEnabledSelector:SetZIndex(2)

                u12.VRVignetteEnabledLabel.ZIndex = 2
                u12.VRVignetteEnabledSelector:SetInteractable(true)
                u12.VRSteppedRotationEnabledSelector:SetZIndex(2)

                u12.VRSteppedRotationEnabledLabel.ZIndex = 2
                u12.VRSteppedRotationEnabledSelector:SetInteractable(true)
                u12.VRThirdPersonFixedCamEnabledSelector:SetZIndex(2)

                u12.VRThirdPersonFixedCamEnabledLabel.ZIndex = 2
                u12.VRThirdPersonFixedCamEnabledSelector:SetInteractable(true)

                return
            end

            u12.VRVignetteEnabledSelector:SetZIndex(1)

            u12.VRVignetteEnabledLabel.ZIndex = 1
            u12.VRVignetteEnabledSelector:SetInteractable(false)
            u12.VRSteppedRotationEnabledSelector:SetZIndex(1)

            u12.VRSteppedRotationEnabledLabel.ZIndex = 1
            u12.VRSteppedRotationEnabledSelector:SetInteractable(false)
            u12.VRThirdPersonFixedCamEnabledSelector:SetZIndex(1)

            u12.VRThirdPersonFixedCamEnabledLabel.ZIndex = 1
            u12.VRThirdPersonFixedCamEnabledSelector:SetInteractable(false)
        end

        u12.VRComfortSettingSelector.IndexChanged:connect(function(a1)
            -- Line: 4510
            -- upvalues: EnumItems (val), GameSettings (upval), u175 (val)
            local v1 = EnumItems[a1]
            GameSettings.VRComfortSetting = v1

            u175(v1)
        end)

        u175(GameSettings.VRComfortSetting)

        u12.VRVignetteEnabledSelector.IndexChanged:connect(function(a1) -- Line: 4517; upvalues: GameSettings (upval)
            if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
                GameSettings.VignetteEnabledCustomOption = a1 == 1
            end
        end)

        u12.VRSteppedRotationEnabledSelector.IndexChanged:connect(function(a1)
            -- Line: 4523
            -- upvalues: GameSettings (upval)
            if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
                GameSettings.VRSmoothRotationEnabledCustomOption = a1 == 2
            end
        end)

        u12.VRThirdPersonFixedCamEnabledSelector.IndexChanged:connect(function(a1)
            -- Line: 4529
            -- upvalues: GameSettings (upval)
            if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
                GameSettings.VRThirdPersonFollowCamEnabledCustomOption = a1 == 2
            end
        end)

        ;(GameSettings:GetPropertyChangedSignal("VRComfortSetting")):Connect(function()
            -- Line: 4535
            -- upvalues: EnumItems (val), GameSettings (upval), u12 (upval)
            local v1 = table.find(EnumItems, GameSettings.VRComfortSetting)

            if u12.VRComfortSettingSelector:GetSelectedIndex() ~= v1 then
                u12.VRComfortSettingSelector:SetSelectionIndex(v1)
            end
        end)

        ;(GameSettings:GetPropertyChangedSignal("VignetteEnabled")):Connect(function()
            -- Line: 4542
            -- upvalues: GameSettings (upval), u12 (upval)
            local v1 = if not GameSettings.VignetteEnabled then 2 else 1

            if u12.VRVignetteEnabledSelector:GetSelectedIndex() ~= v1 then
                u12.VRVignetteEnabledSelector:SetSelectionIndex(v1)
            end
        end)

        ;(GameSettings:GetPropertyChangedSignal("VRSmoothRotationEnabled")):Connect(function()
            -- Line: 4549
            -- upvalues: GameSettings (upval), u12 (upval)
            local v1 = if not GameSettings.VRSmoothRotationEnabled then 1 else 2

            if u12.VRSteppedRotationEnabledSelector:GetSelectedIndex() ~= v1 then
                u12.VRSteppedRotationEnabledSelector:SetSelectionIndex(v1)
            end
        end)

        ;(GameSettings:GetPropertyChangedSignal("VRThirdPersonFollowCamEnabled")):Connect(function()
            -- Line: 4556
            -- upvalues: GameSettings (upval), u12 (upval)
            local v1 = if not GameSettings.VRThirdPersonFollowCamEnabled then 1 else 2

            if u12.VRThirdPersonFixedCamEnabledSelector:GetSelectedIndex() ~= v1 then
                u12.VRThirdPersonFixedCamEnabledSelector:SetSelectionIndex(v1)
            end
        end)
    end

    local function createVRSafetyBubbleModeOptions()
        -- Line: 4564
        -- upvalues: u121 (upval), GameSettings (upval), u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        local v1, v2
        local EnumItems = Enum.VRSafetyBubbleMode:GetEnumItems()
        local v3 = {
            title = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeTitle",
            description = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeDescription",
            ["Enum.VRSafetyBubbleMode.NoOne"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeNoOne",
            ["Enum.VRSafetyBubbleMode.OnlyFriends"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeOnlyFriends",
            ["Enum.VRSafetyBubbleMode.Anyone"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeAnyone",
        }
        local u10 = {}

        for i, v in ipairs(EnumItems) do
            v2 = u121
            v1 = v3[(tostring(v))]
            u10[i] = (v2:Format(v1))
        end

        local u28 = table.find(EnumItems, GameSettings.VRSafetyBubbleMode)
        task.defer(function()
            -- Line: 4580
            -- upvalues: u12 (upval), Utility (upval), u121 (upval), u10 (val), u28 (val)
            -- upvalues: SETTINGS_MENU_LAYOUT_ORDER (upval), EnumItems (val), GameSettings (upval)
            local v1 = u12
            local v2 = u12
            local v3 = u12
            local v4, v5, v6 = Utility:AddNewRow(u12, u121:Format("CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeTitle"), "DropDown", u10, u28, nil, (u121:Format("CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeDescription")))
            v1.VRSafetyBubbleModeFrame = v4
            v2.VRSafetyBubbleModeLabel = v5
            v3.VRSafetyBubbleModeSelector = v6
            u12.VRSafetyBubbleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRSafetyBubbleModeFrame

            u12.VRSafetyBubbleModeSelector.IndexChanged:connect(function(a1)
                -- Line: 4593
                -- upvalues: EnumItems (upval), GameSettings (upval)
                local v1 = EnumItems[a1]
                GameSettings.VRSafetyBubbleMode = v1
            end)

            ;(GameSettings:GetPropertyChangedSignal("VRSafetyBubbleMode")):Connect(function()
                -- Line: 4598
                -- upvalues: EnumItems (upval), GameSettings (upval), u12 (upval)
                local v1 = table.find(EnumItems, GameSettings.VRSafetyBubbleMode)

                if u12.VRSafetyBubbleModeSelector:GetSelectedIndex() ~= v1 then
                    u12.VRSafetyBubbleModeSelector:SetSelectionIndex(v1)
                end
            end)
        end)
    end

    u12.VoiceChatOptionsEnabled = false
    local u165 = nil

    if game:GetEngineFeature("VoiceChatSupported") then
        spawn(function()
            -- Line: 4612
            -- upvalues: u276 (upval), default_2 (upval), createVoiceChatSelector (val), isVoiceFocused (upval)
            -- upvalues: u12 (val), observeIsVoiceFocused (upval)
            -- upvalues: FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (upval), u442 (upval), u470 (upval)
            -- upvalues: GetFFlagEnableCrossExpVoice (upval)
            -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
            -- upvalues: VoiceVolumeControlsEligibility (upval), u791 (upval), u301 (upval)
            -- upvalues: GetFFlagEnableUniveralVoiceToasts (upval)
            -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (upval), u362 (upval)
            -- upvalues: u556 (upval), u313 (upval), u319 (upval), u119 (ref), GetFFlagVoiceChatUILogging (upval)
            if u276 then
                if default_2:IsSeamlessVoice() and default_2:verifyUniverseAndPlaceCanUseVoice() then
                    createVoiceChatSelector()

                    if isVoiceFocused() and u12.VoiceConnectDisconnectFrame then
                        u12.VoiceConnectDisconnectFrame.Visible = false
                    end

                    observeIsVoiceFocused(function(a1) -- Line: 4621; upvalues: u12 (upval)
                        if not a1 then
                            if u12.VoiceConnectDisconnectFrame then
                                u12.VoiceConnectDisconnectFrame.Visible = true
                            end

                            return
                        end

                        if not u12.VoiceConnectDisconnectFrame then
                            return
                        end

                        u12.VoiceConnectDisconnectFrame.Visible = false
                    end)
                end
            elseif default_2:EligibleForFaeUpsell() then
                if default_2:verifyUniverseAndPlaceCanUseVoice() then
                    createVoiceChatSelector()

                    if isVoiceFocused() and u12.VoiceConnectDisconnectFrame then
                        u12.VoiceConnectDisconnectFrame.Visible = false
                    end

                    observeIsVoiceFocused(function(a1) -- Line: 4621; upvalues: u12 (upval)
                        if not a1 then
                            if u12.VoiceConnectDisconnectFrame then
                                u12.VoiceConnectDisconnectFrame.Visible = true
                            end

                            return
                        end

                        if not u12.VoiceConnectDisconnectFrame then
                            return
                        end

                        u12.VoiceConnectDisconnectFrame.Visible = false
                    end)
                end
            elseif default_2:IsSeamlessVoice() and default_2:verifyUniverseAndPlaceCanUseVoice() then
                createVoiceChatSelector()

                if isVoiceFocused() and u12.VoiceConnectDisconnectFrame then
                    u12.VoiceConnectDisconnectFrame.Visible = false
                end

                observeIsVoiceFocused(function(a1) -- Line: 4621; upvalues: u12 (upval)
                    if not a1 then
                        if u12.VoiceConnectDisconnectFrame then
                            u12.VoiceConnectDisconnectFrame.Visible = true
                        end

                        return
                    end

                    if not u12.VoiceConnectDisconnectFrame then
                        return
                    end

                    u12.VoiceConnectDisconnectFrame.Visible = false
                end)
            end

            ;((default_2:asyncInit()):andThen(function()
                -- Line: 4634
                -- upvalues: default_2 (upval), u12 (upval), FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (upval)
                -- upvalues: u442 (upval), u470 (upval), GetFFlagEnableCrossExpVoice (upval)
                -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval), isVoiceFocused (upval)
                -- upvalues: VoiceVolumeControlsEligibility (upval), u791 (upval), observeIsVoiceFocused (upval)
                -- upvalues: u301 (upval), createVoiceChatSelector (upval), GetFFlagEnableUniveralVoiceToasts (upval)
                -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (upval), u362 (upval)
                -- upvalues: u556 (upval), u313 (upval), u319 (upval), u119 (upval)
                VoiceChatService = default_2:getService()

                if default_2:VoiceChatAvailable() then
                    u12.VoiceChatOptionsEnabled = true
                end

                if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider and u12.VoiceChatVolumeFrame then
                    local function updateVoiceChatVolumeVisibility(a1)
                        -- Line: 4638
                        -- upvalues: default_2 (upval), u442 (upval), u470 (upval), GetFFlagEnableCrossExpVoice (upval)
                        -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval), isVoiceFocused (upval)
                        -- upvalues: u12 (upval), VoiceVolumeControlsEligibility (upval), u791 (upval)
                        local success, err = pcall(function()
                            -- Line: 4639
                            -- upvalues: default_2 (upval), u442 (upval), a1 (val), u470 (upval)
                            -- upvalues: GetFFlagEnableCrossExpVoice (upval)
                            -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
                            -- upvalues: isVoiceFocused (upval), u12 (upval), VoiceVolumeControlsEligibility (upval)
                            local VoiceChatService_2 = game:GetService("VoiceChatService")
                            local v1 = default_2:getService()
                            local v2 = (u442 and a1 or v1 and v1.VoiceChatState)
                                == Enum.VoiceChatState.Joined
                            local UseNewAudioApi = VoiceChatService_2 and VoiceChatService_2.UseNewAudioApi
                            local v3 = u470
                                and GetFFlagEnableCrossExpVoice()
                                    and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
                                        and isVoiceFocused()
                            local VoiceChatVolumeFrame = u12.VoiceChatVolumeFrame
                            local v4 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(v2, UseNewAudioApi)
                                and not v3
                            VoiceChatVolumeFrame.Visible = v4
                        end)

                        if not success then
                            u791:debug("[GameSettings] updateVoiceChatVolumeVisibility ERROR:", err)
                        end
                    end

                    local u14 = nil
                    local success, err = pcall(function()
                        -- Line: 4639
                        -- upvalues: default_2 (upval), u442 (upval), u14 (val), u470 (upval)
                        -- upvalues: GetFFlagEnableCrossExpVoice (upval)
                        -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval), isVoiceFocused (upval)
                        -- upvalues: u12 (upval), VoiceVolumeControlsEligibility (upval)
                        local VoiceChatService_2 = game:GetService("VoiceChatService")
                        local v1 = default_2:getService()
                        local v2 = (u442 and u14 or v1 and v1.VoiceChatState)
                            == Enum.VoiceChatState.Joined
                        local UseNewAudioApi = VoiceChatService_2 and VoiceChatService_2.UseNewAudioApi
                        local v3 = u470
                            and GetFFlagEnableCrossExpVoice()
                                and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() and isVoiceFocused()
                        local VoiceChatVolumeFrame = u12.VoiceChatVolumeFrame
                        local v4 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(v2, UseNewAudioApi)
                            and not v3
                        VoiceChatVolumeFrame.Visible = v4
                    end)

                    if not success then
                        u791:debug("[GameSettings] updateVoiceChatVolumeVisibility ERROR:", err)
                    end

                    if u470
                        and GetFFlagEnableCrossExpVoice()
                        and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() then
                        observeIsVoiceFocused(function()
                            -- Line: 4667
                            -- upvalues: default_2 (upval), u442 (upval), u470 (upval)
                            -- upvalues: GetFFlagEnableCrossExpVoice (upval)
                            -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
                            -- upvalues: isVoiceFocused (upval), u12 (upval), VoiceVolumeControlsEligibility (upval)
                            -- upvalues: u791 (upval)
                            local u0 = nil
                            local success, err = pcall(function()
                                -- Line: 4639
                                -- upvalues: default_2 (upval), u442 (upval), u0 (val), u470 (upval)
                                -- upvalues: GetFFlagEnableCrossExpVoice (upval)
                                -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
                                -- upvalues: isVoiceFocused (upval), u12 (upval), VoiceVolumeControlsEligibility (upval)
                                local VoiceChatService_2 = game:GetService("VoiceChatService")
                                local v1 = default_2:getService()
                                local v2 = (u442 and u0 or v1 and v1.VoiceChatState)
                                    == Enum.VoiceChatState.Joined
                                local UseNewAudioApi = VoiceChatService_2
                                    and VoiceChatService_2.UseNewAudioApi
                                local v3 = u470
                                    and GetFFlagEnableCrossExpVoice()
                                        and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
                                            and isVoiceFocused()
                                local VoiceChatVolumeFrame = u12.VoiceChatVolumeFrame
                                local v4 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(v2, UseNewAudioApi)
                                    and not v3
                                VoiceChatVolumeFrame.Visible = v4
                            end)

                            if not success then
                                u791:debug("[GameSettings] updateVoiceChatVolumeVisibility ERROR:", err)
                            end
                        end)
                    end

                    if not u442 then
                        local v1 = default_2:getService()

                        if v1 then
                            v1.StateChanged:Connect(function()
                                -- Line: 4678
                                -- upvalues: default_2 (upval), u442 (upval), u470 (upval)
                                -- upvalues: GetFFlagEnableCrossExpVoice (upval)
                                -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
                                -- upvalues: isVoiceFocused (upval), u12 (upval), VoiceVolumeControlsEligibility (upval)
                                -- upvalues: u791 (upval)
                                local u0 = nil
                                local success, err = pcall(function()
                                    -- Line: 4639
                                    -- upvalues: default_2 (upval), u442 (upval), u0 (val), u470 (upval)
                                    -- upvalues: GetFFlagEnableCrossExpVoice (upval)
                                    -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
                                    -- upvalues: isVoiceFocused (upval), u12 (upval)
                                    -- upvalues: VoiceVolumeControlsEligibility (upval)
                                    local VoiceChatService_2 = game:GetService("VoiceChatService")
                                    local v1 = default_2:getService()
                                    local v2 = (u442 and u0 or v1 and v1.VoiceChatState)
                                        == Enum.VoiceChatState.Joined
                                    local UseNewAudioApi = VoiceChatService_2
                                        and VoiceChatService_2.UseNewAudioApi
                                    local v3 = u470
                                        and GetFFlagEnableCrossExpVoice()
                                            and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
                                                and isVoiceFocused()
                                    local VoiceChatVolumeFrame = u12.VoiceChatVolumeFrame
                                    local v4 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(v2, UseNewAudioApi)
                                        and not v3
                                    VoiceChatVolumeFrame.Visible = v4
                                end)

                                if not success then
                                    u791:debug("[GameSettings] updateVoiceChatVolumeVisibility ERROR:", err)
                                end
                            end)
                        end
                    else
                        default_2:subscribe(
                            "OnStateChanged",
                            function(a1, a2)
                                -- Line: 4672
                                -- upvalues: default_2 (upval), u442 (upval), u470 (upval)
                                -- upvalues: GetFFlagEnableCrossExpVoice (upval)
                                -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
                                -- upvalues: isVoiceFocused (upval), u12 (upval), VoiceVolumeControlsEligibility (upval)
                                -- upvalues: u791 (upval)
                                local success, err = pcall(function()
                                    -- Line: 4639
                                    -- upvalues: default_2 (upval), u442 (upval), a2 (val), u470 (upval)
                                    -- upvalues: GetFFlagEnableCrossExpVoice (upval)
                                    -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
                                    -- upvalues: isVoiceFocused (upval), u12 (upval)
                                    -- upvalues: VoiceVolumeControlsEligibility (upval)
                                    local VoiceChatService_2 = game:GetService("VoiceChatService")
                                    local v1 = default_2:getService()
                                    local v2 = (u442 and a2 or v1 and v1.VoiceChatState)
                                        == Enum.VoiceChatState.Joined
                                    local UseNewAudioApi = VoiceChatService_2
                                        and VoiceChatService_2.UseNewAudioApi
                                    local v3 = u470
                                        and GetFFlagEnableCrossExpVoice()
                                            and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
                                                and isVoiceFocused()
                                    local VoiceChatVolumeFrame = u12.VoiceChatVolumeFrame
                                    local v4 = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(v2, UseNewAudioApi)
                                        and not v3
                                    VoiceChatVolumeFrame.Visible = v4
                                end)

                                if not success then
                                    u791:debug("[GameSettings] updateVoiceChatVolumeVisibility ERROR:", err)
                                end
                            end
                        )
                    end
                end

                if u301 and default_2:UserVoiceEnabled() and default_2:verifyUniverseAndPlaceCanUseVoice() then
                    createVoiceChatSelector()
                end

                if not GetFFlagEnableUniveralVoiceToasts() then
                    default_2:CheckAndShowNotAudiblePrompt()

                    local v2 = u470
                        and GetFFlagEnableCrossExpVoice()
                            and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() and isVoiceFocused()

                    if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast and not v2 then
                        default_2:ShowNotAudiblePromptVoiceChatVolume()
                    end
                end

                if not u362 then
                    if u313 and u319 then
                        u119 = true
                        u12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)

                        task.defer(function() -- Line: 4716; upvalues: u119 (upval)
                            u119 = false
                        end)

                        return
                    end

                    u12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)

                    return
                end

                local VoiceConnectDisconnectSelector = u12.VoiceConnectDisconnectSelector

                if not VoiceConnectDisconnectSelector then
                    return
                end

                local VoiceToggleDisplayState = default_2:GetVoiceToggleDisplayState(nil)
                local v3 = if not VoiceToggleDisplayState then nil else u556[VoiceToggleDisplayState]

                if v3 and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= v3 then
                    VoiceConnectDisconnectSelector:SetSelectionIndex(v3)
                end
            end)):catch(function()
                -- Line: 4723
                -- upvalues: GetFFlagVoiceChatUILogging (upval), u791 (upval), GetFFlagEnableUniveralVoiceToasts (upval)
                -- upvalues: default_2 (upval)
                if GetFFlagVoiceChatUILogging() then
                    u791:warning("Failed to init VoiceChatServiceManager")
                end

                if not GetFFlagEnableUniveralVoiceToasts() then
                    default_2:CheckAndShowPermissionPrompt()
                end
            end)
        end)
    end

    if GetFFlagEnableCrossExpVoice() and (if not isInExperienceUIVREnabled then true else not isSpatial()) then
        local u156 = default_3.ExperienceJoined.Event:Connect(function()
            -- Line: 4736
            -- upvalues: u12 (val), GetFFlagEnableCrossExpVoice (upval), default_3 (upval), u534 (upval)
            local VoiceChatOptionsEnabled = u12.VoiceChatOptionsEnabled
                or GetFFlagEnableCrossExpVoice() and default_3:getIsConnected()

            if u12[u534.Input .. "DeviceFrame"] then
                u12[u534.Input .. "DeviceFrame"].Visible = VoiceChatOptionsEnabled
            end
        end)
        local u164 = (default_3.ExperienceLeft.Event:Connect(function()
            -- Line: 4739
            -- upvalues: u12 (val), GetFFlagEnableCrossExpVoice (upval), default_3 (upval), u534 (upval)
            local VoiceChatOptionsEnabled = u12.VoiceChatOptionsEnabled
                or GetFFlagEnableCrossExpVoice() and default_3:getIsConnected()

            if u12[u534.Input .. "DeviceFrame"] then
                u12[u534.Input .. "DeviceFrame"].Visible = VoiceChatOptionsEnabled
            end
        end))

        function u165() -- Line: 4742; upvalues: u156 (ref), u164 (ref)
            if u156 then
                u156:Disconnect()

                u156 = nil
            end

            if u164 then
                u164:Disconnect()

                u164 = nil
            end
        end
    end

    u12.VideoOptionsEnabled = false
    local u212 = nil

    local function v1() -- Line: 4756; upvalues: u212 (ref)
        if u212 then
            u212:disconnect()

            u212 = nil
        end
    end

    if GetFFlagSelfViewCameraSettings()
        and (if not isInExperienceUIVREnabled then true else not isSpatial())
        and isCamEnabledForUserAndPlace() then
        local v2 = {default.Permissions.CAMERA_ACCESS}
        getCamMicPermissions(
            function(a1) -- Line: 4764; upvalues: u12 (val)
                u12.VideoOptionsEnabled = a1.hasCameraPermissions
            end,
            v2,
            true
        )

        if u212 then
            u212:disconnect()
        end

        u212 = cameraDevicePermissionGrantedSignal:connect(function()
            -- Line: 4780
            -- upvalues: u12 (val), updateCameraDevices (val), VideoCaptureService (upval), u103 (ref)
            u12.VideoOptionsEnabled = true
            updateCameraDevices()

            if VideoCaptureService.DevicesChanged then
                u103 = VideoCaptureService.DevicesChanged:Connect(function()
                    -- Line: 4077
                    -- upvalues: u12 (upval), updateCameraDevices (upval)
                    if u12.PageOpen then
                        updateCameraDevices()
                    end
                end)
            end
        end)
    end

    if not isInExperienceUIVREnabled then
        createCameraModeOptions(not u731 and (UserInputService.TouchEnabled or UserInputService.MouseEnabled or UserInputService.KeyboardEnabled))
    end

    local function v3() -- Line: 4796; upvalues: GameSettings (upval), createGamepadOptions (val)
        if GameSettings.IsUsingGamepadCameraSensitivity then
            createGamepadOptions()
            return
        end

        local u4 = nil
        u4 = ((GameSettings:GetPropertyChangedSignal("IsUsingGamepadCameraSensitivity")):connect(function()
            -- Line: 4802
            -- upvalues: GameSettings (upval), u4 (ref), createGamepadOptions (upval)
            if GameSettings.IsUsingGamepadCameraSensitivity then
                if u4 then
                    u4:disconnect()
                end

                createGamepadOptions()
            end
        end))
    end

    if UserInputService.MouseEnabled then
        createMouseOptions()
    elseif not UserInputService.GamepadEnabled then
        local u273 = nil
        u273 = (UserInputService.GamepadConnected:connect(function()
            -- Line: 4820
            -- upvalues: u273 (ref), GameSettings (upval), createGamepadOptions (val)
            if u273 then
                u273:disconnect()
            end

            if GameSettings.IsUsingGamepadCameraSensitivity then
                createGamepadOptions()
                return
            end

            local u9 = nil
            u9 = ((GameSettings:GetPropertyChangedSignal("IsUsingGamepadCameraSensitivity")):connect(function()
                -- Line: 4802
                -- upvalues: GameSettings (upval), u9 (ref), createGamepadOptions (upval)
                if GameSettings.IsUsingGamepadCameraSensitivity then
                    if u9 then
                        u9:disconnect()
                    end

                    createGamepadOptions()
                end
            end))
        end))
    elseif not GameSettings.IsUsingGamepadCameraSensitivity then
        local u262 = nil
        u262 = ((GameSettings:GetPropertyChangedSignal("IsUsingGamepadCameraSensitivity")):connect(function()
            -- Line: 4802
            -- upvalues: GameSettings (upval), u262 (ref), createGamepadOptions (val)
            if GameSettings.IsUsingGamepadCameraSensitivity then
                if u262 then
                    u262:disconnect()
                end

                createGamepadOptions()
            end
        end))
    else
        createGamepadOptions()
    end

    if not isInExperienceUIVREnabled then
        if not GameSettings.IsUsingCameraYInverted then
            local u296 = nil
            u296 = (GameSettings.Changed:connect(function(a1)
                -- Line: 4834
                -- upvalues: GameSettings (upval), u296 (ref), createCameraInvertedOptions (val)
                if a1 == "IsUsingCameraYInverted" and GameSettings.IsUsingCameraYInverted then
                    u296:disconnect()
                    createCameraInvertedOptions()
                end
            end))
        else
            createCameraInvertedOptions()
        end
    end

    if isInExperienceUIVREnabled then
        if not isSpatial() then
            createCameraModeOptions(not u731 and (UserInputService.TouchEnabled or UserInputService.MouseEnabled or UserInputService.KeyboardEnabled))

            if not GameSettings.IsUsingCameraYInverted then
                local u353 = nil
                u353 = (GameSettings.Changed:connect(function(a1)
                    -- Line: 4863
                    -- upvalues: GameSettings (upval), u353 (ref), createCameraInvertedOptions (val)
                    if a1 == "IsUsingCameraYInverted" and GameSettings.IsUsingCameraYInverted then
                        u353:disconnect()
                        createCameraInvertedOptions()
                    end
                end))
            else
                createCameraInvertedOptions()
            end

            createReducedMotionOptions()
            createPreferredTransparencyOptions()
        else
            createVRComfortSettingOptions()
            createVRSafetyBubbleModeOptions()
        end
    end

    createVolumeOptions()

    if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
        createVoiceChatVolumeOptions()
    end

    if u457 and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
        local u426 = false
        u12.Displayed.Event:Connect(function() -- Line: 4886; upvalues: u426 (ref), u12 (val), default_2 (upval)
            u426 = true

            if u12.VoiceChatVolumeFrame and u12.VoiceChatVolumeFrame.Visible then
                default_2:RecordGameSettingsOpened()
            end
        end)

        u12.Hidden.Event:Connect(function() -- Line: 4893; upvalues: u426 (ref)
            u426 = false
        end)

        ;(u12.VoiceChatVolumeFrame:GetPropertyChangedSignal("Visible")):Connect(function()
            -- Line: 4897
            -- upvalues: u12 (val), u426 (ref), default_2 (upval)
            if u12.VoiceChatVolumeFrame.Visible and u426 then
                default_2:RecordGameSettingsOpened()
            end
        end)
    end

    if u497 then
        createPartyVoiceVolumeOptions()
    end

    if FFlagFriendsCallingCallVolumeSlider then
        createCallVolumeOptions()
    end

    createHapticsToggle()
    createGraphicsOptions()

    if u257 and GetFFlagEnablePlayerNamesEnabledSetting() then
        createPlayerNamesEnabledOptions()
    end

    if game:GetEngineFeature("InExperiencePlayerChoiceToggle") then
        PlayerChoiceTranslationSettingInitializer(u12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
    end

    if not isInExperienceUIVREnabled then
        createReducedMotionOptions()
        createPreferredTransparencyOptions()
    end

    createPreferredTextSizeOptions()

    if FFlagUIScaleEngineOptions then
        createUIScaleRows()
    elseif EngineFeature_3 then
        local success, err = pcall(createUIScaleOptionsImpl)

        if not success then
            warn("createUIScaleOptions failed: " .. tostring(err))
        end
    end

    createUiNavigationKeyBindOptions()

    if not CachedPolicyService:IsSubjectToChinaPolicies() then
        createPerformanceStatsOptions()
    end

    if u841 then
        createMicroProfilerOptions()
    end

    if u731 and getAppFeaturePolicies().getSupportsOverscan() then
        createOverscanOption()
    end

    if u257 and FFlagBadgeVisibilitySettingEnabled then
        spawn(function()
            -- Line: 3539
            -- upvalues: PlayerPermissionsModule (upval), LocalPlayer (upval), RobloxTranslator (upval), u952 (upval)
            -- upvalues: u12 (val), Utility (upval), SETTINGS_MENU_LAYOUT_ORDER (upval), GameSettings (upval)
            local v1 = 2

            if PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(LocalPlayer) then
                v1 = 1
            end

            local v2 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Show")
            local v3 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Hide")
            local v4 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Description.PeoplesNames")
            local v5 = {v3, v2}
            local v6, v7, v8 = Utility:AddNewRow(u12, if not u952 then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.DisplayBadges") else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MyBadges"), "Selector", v5, v1, nil, v4)
            u12.badgeVisibleRow = v6
            u12.badgeVisibleFrame = v7
            u12.badgeVisibleSelector = v8
            u12.badgeVisibleRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.BadgeVisibilityFrame

            u12.badgeVisibleSelector.IndexChanged:connect(function(a1)
                -- Line: 3553
                -- upvalues: GameSettings (upval), PlayerPermissionsModule (upval), LocalPlayer (upval)
                GameSettings.BadgeVisible = a1 == 2
                local SetPlayerInExperienceNameEnabled = PlayerPermissionsModule.SetPlayerInExperienceNameEnabled
                local v1 = a1 == 1

                SetPlayerInExperienceNameEnabled(LocalPlayer, v1)
            end)
        end)
    end

    if FFlagEnableModerateChatRemoteEvent then
        createChatModerationOptions()
    end

    if FFlagAIRephraseSettingEnabled then
        createAIRephraseSettingOptions()
    end

    if FFlagChatSummariesSettingEnabled then
        createChatSummariesSettingOptions()
    end

    if FFlagExpChatDictationVoiceTypingModeSetting then
        createVoiceTypingModeSettingOptions()
    end

    createChatNotificationsSettingOptions()
    createDeveloperConsoleOption()

    if u184 then
        u12.AccountDivider = renderSettingsDivider({layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AccountDivider, parent = u12.Page})
        u12.AccountHeader = renderSettingsHeader({
            headerText = "CoreScripts.InGameMenu.GameSettings.AccountHeader",
            layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AccountHeader,
            parent = u12.Page,
        })

        u184(u12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
    end

    ;((GetHasGuiHidingPermission(RunService:IsStudio(), LocalPlayer, PlayerPermissionsModule)):andThen(function(a1)
        -- Line: 4984
        -- upvalues: createUiToggleOptions (val)
        if a1 then
            createUiToggleOptions()
        end
    end)):catch(function(a1) -- Line: 4989
        warn(a1)
    end)

    u16 = true

    if VRService.VREnabled then
        local VREnabled_2 = VRService.VREnabled

        for k2, i in pairs(u17) do
            k2.Visible = not VREnabled_2
        end
    end

    if u166 then
        u12.MoreSettingsBanner = u166({layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MoreSettingsBanner, parent = u12.Page})
    end

    u12.AudioHeader = renderSettingsHeader({
        headerText = "CoreScripts.InGameMenu.GameSettings.AudioHeader",
        layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AudioHeader,
        parent = u12.Page,
    })
    u12.AudioDivider = renderSettingsDivider({layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AudioDivider, parent = u12.Page})
    u12.DisplayHeader = renderSettingsHeader({
        headerText = "CoreScripts.InGameMenu.GameSettings.DisplayHeader",
        layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DisplayHeader,
        parent = u12.Page,
    })
    u12.DisplayDivider = renderSettingsDivider({layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DisplayDivider, parent = u12.Page})

    if not isSpatial() then
        u12.LanguageHeader = renderSettingsHeader({
            headerText = "CoreScripts.InGameMenu.GameSettings.LanguageHeader",
            layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageHeader,
            parent = u12.Page,
        })
        u12.LanguageDivider = renderSettingsDivider({layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageDivider, parent = u12.Page})
    end

    u12.ViewAndControlsHeader = renderSettingsHeader({
        headerText = "CoreScripts.InGameMenu.GameSettings.ViewandControlsHeader",
        layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ViewAndControlsHeader,
        parent = u12.Page,
    })
    u12.TabHeader.Name = "GameSettingsTab"
    local v4 = Migration.uiblox["icons/common/settings"]
    u12.TabHeader.TabLabel.Icon.Text = v4.name
    u12.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v4.variant]
    u12.TabHeader.TabLabel.Title.Text = "Settings"
    u12.Page.ZIndex = 5

    if u12.PageListLayout then
        u12.PageListLayout.Padding = UDim.new(0, 0)
    end

    u12.PageOpen = false

    if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
        u12.FeedbackEntryPointEnabled = true
    end

    local function staticFeedbackEntryPointChecksPassed()
        -- Line: 5063
        -- upvalues: RunService (upval), u908 (upval), u731 (upval)
        if RunService:IsStudio() or game:GetEngineFeature("CaptureModeEnabled") == false then
            return false
        end

        if u908 and u731 then
            return false
        end

        return true
    end

    function u12.OpenSettingsPage()
        -- Line: 5079
        -- upvalues: u12 (val), isInExperienceUIVREnabled (upval), isSpatial (upval), FFlagUIScaleEngineOptions (upval)
        -- upvalues: refreshUIScaleRows (val), EngineFeature_3 (upval), createUIScaleOptionsImpl (val)
        -- upvalues: GetFFlagLazyInitiateExperienceLanguageSwitcher (upval)
        -- upvalues: GetFFlagEnableLocalesForExperienceLanguageSwitcher (upval)
        -- upvalues: ExperienceLanguageSwitcherInitializer (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), updateAudioOptions (val), SoundService (upval)
        -- upvalues: u102 (ref), setupUIScaleViewportChangedListener (val), GameSettings (upval)
        -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (upval)
        -- upvalues: FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (upval), GetFFlagSelfViewCameraSettings (upval)
        -- upvalues: updateCameraDevices (val), VideoCaptureService (upval), u103 (ref), updateUiToggleSelection (val)
        -- upvalues: u98 (upval), u548 (upval), Theme (upval), u544 (upval), getLastValueChangerFrame (upval)
        -- upvalues: FFlagIEMTabFocusNav (upval), getFirstValueChangerFrame (upval)
        u12.PageOpen = true

        if isInExperienceUIVREnabled and isSpatial() then
            return
        end

        if FFlagUIScaleEngineOptions then
            refreshUIScaleRows()
        elseif EngineFeature_3 then
            local success, err = pcall(createUIScaleOptionsImpl)

            if not success then
                warn("createUIScaleOptions failed: " .. tostring(err))
            end
        end

        if GetFFlagLazyInitiateExperienceLanguageSwitcher()
            and not u12.LanguageSwitcherInitialized
            and isLangaugeSelectionDropdownEnabled()
            and GetFFlagEnableLocalesForExperienceLanguageSwitcher() then
            u12.LanguageSwitcherInitialized = true
            ExperienceLanguageSwitcherInitializer(u12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
        end

        updateAudioOptions()

        if SoundService.DeviceListChanged then
            u102 = SoundService.DeviceListChanged:Connect(function()
                -- Line: 4067
                -- upvalues: u12 (upval), updateAudioOptions (upval)
                if u12.PageOpen then
                    updateAudioOptions()
                end
            end)
        end

        if EngineFeature_3 then
            setupUIScaleViewportChangedListener()
        end

        u12.startVolume = GameSettings.MasterVolume

        if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
            and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
            u12.maxVoiceChatVolumeDuringSession = GameSettings.VoiceChatVolume
        end

        if GetFFlagSelfViewCameraSettings()
            and u12.VideoOptionsEnabled
            and game:GetEngineFeature("VideoCaptureService") then
            updateCameraDevices()

            if VideoCaptureService.DevicesChanged then
                u103 = VideoCaptureService.DevicesChanged:Connect(function()
                    -- Line: 4077
                    -- upvalues: u12 (upval), updateCameraDevices (upval)
                    if u12.PageOpen then
                        updateCameraDevices()
                    end
                end)
            end
        end

        updateUiToggleSelection()

        if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
            and u12.toggleFeedbackModeButton
            and u12.toggleFeedbackModeText then
            local v1 = u12
            local v2 = false

            if u98 ~= nil then
                v2 = u98:CanEnterCaptureMode()
            end

            v1.FeedbackEntryPointEnabled = v2

            if not u12.FeedbackEntryPointEnabled then
                u12.toggleFeedbackModeButton.Active = false
                u12.toggleFeedbackModeButton.Enabled.Value = false
                u12.toggleFeedbackModeText.TextColor3 = Theme.color("ButtonNonInteractable", Color3.fromRGB(100, 100, 100))
                u12.toggleFeedbackModeText.Text = u544
            else
                u12.toggleFeedbackModeButton.Active = true
                u12.toggleFeedbackModeButton.Enabled.Value = true
                u12.toggleFeedbackModeText.Text = u548
            end
        end

        table.insert(u12.LastSelectableObjects, (getLastValueChangerFrame(u12)))

        if FFlagIEMTabFocusNav then
            table.insert(u12.FirstSelectableObjects, (getFirstValueChangerFrame(u12)))
            u12.FirstSelectableObjectsUpdated:fire()
        end
    end

    function u12.CloseSettingsPage()
        -- Line: 5155
        -- upvalues: u12 (val), isInExperienceUIVREnabled (upval), isSpatial (upval), SoundService (upval), u102 (ref)
        -- upvalues: EngineFeature_3 (upval), u109 (ref), u110 (ref), u111 (ref), u57 (ref), u58 (ref)
        -- upvalues: GetFFlagEnableCrossExpVoice (upval), u165 (ref), GetFFlagSelfViewCameraSettings (upval)
        -- upvalues: VideoCaptureService (upval), u103 (ref), u212 (ref), default_2 (upval)
        -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (upval)
        -- upvalues: FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (upval)
        u12.PageOpen = false

        if isInExperienceUIVREnabled and isSpatial() then
            return
        end

        if SoundService.DeviceListChanged and u102 then
            u102:Disconnect()
        end

        if EngineFeature_3 then
            if u109 then
                u109:Disconnect()

                u109 = nil
            end

            if u110 then
                u110:Disconnect()

                u110 = nil
            end

            if u111 then
                u111:Disconnect()

                u111 = nil
            end

            u57 = nil
            u58 = nil
        end

        if GetFFlagEnableCrossExpVoice() and u165 then
            u165()
        end

        if GetFFlagSelfViewCameraSettings() then
            if game:GetEngineFeature("VideoCaptureService")
                and VideoCaptureService.DevicesChanged
                and u103 then
                u103:Disconnect()

                u103 = nil
            end

            if u212 then
                u212:disconnect()

                u212 = nil
            end
        end

        if game:GetEngineFeature("VoiceChatSupported")
            and u12.VoiceChatOptionsEnabled
            and u12.startVolume ~= nil
            and 0 < u12.startVolume then
            default_2:CheckAndShowNotAudiblePrompt()
        end

        if game:GetEngineFeature("VoiceChatSupported")
            and u12.VoiceChatOptionsEnabled
            and FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
            and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider
            and u12.maxVoiceChatVolumeDuringSession ~= nil
            and 0 < u12.maxVoiceChatVolumeDuringSession then
            default_2:ShowNotAudiblePromptVoiceChatVolume()
        end
    end

    function isLangaugeSelectionDropdownEnabled() -- Line: 5202; upvalues: LocalPlayer (upval)
        if game:GetEngineFeature("EnableSetExperienceSettingsLocaleIdApi") ~= true then
            return false
        end

        if LocalPlayer.UserId % 1000 + 1
            <= game:GetFastInt("V1MenuLanguageSelectionFeaturePerMillageRollout") then
            return true
        end

        for i in game:GetFastString("V1MenuLanguageSelectionFeatureForcedUserIds"):gmatch("%d+") do
            if (tonumber(i)) == LocalPlayer.UserId then
                return true
            end
        end

        return false
    end

    function u12.SetHub(a1, a2)
        -- Line: 5225
        -- upvalues: u12 (val), isInExperienceUIVREnabled (upval), isSpatial (upval)
        -- upvalues: GetFFlagEnableLocalesForExperienceLanguageSwitcher (upval)
        -- upvalues: GetFFlagLazyInitiateExperienceLanguageSwitcher (upval)
        -- upvalues: ExperienceLanguageSwitcherInitializer (upval), SETTINGS_MENU_LAYOUT_ORDER (upval)
        -- upvalues: reportSettingsChangeForAnalytics (upval), createTranslationOptions (val)
        -- upvalues: GetFFlagChatTranslationSettingEnabled (upval), GetFFlagChatTranslationHoldoutEnabled (upval)
        -- upvalues: GetFStringChatTranslationLayerName (upval), getChatTranslationLayerData (val)
        -- upvalues: EngineFeature (upval), GetFFlagChatTranslationNewDefaults (upval), GameSettings (upval)
        -- upvalues: TextChatService (upval), GetFFlagChatTranslationForceSetting (upval)
        -- upvalues: ChatTranslationOptionsWithChatLanguageSwitcherInitializer (upval), RunService (upval), u908 (upval)
        -- upvalues: u731 (upval), createFeedbackModeOptions (val)
        u12.HubRef = a2

        if isInExperienceUIVREnabled and isSpatial() then
            return
        end

        if isLangaugeSelectionDropdownEnabled() then
            if not GetFFlagEnableLocalesForExperienceLanguageSwitcher() then
                createTranslationOptions()
            elseif not GetFFlagLazyInitiateExperienceLanguageSwitcher() then
                ExperienceLanguageSwitcherInitializer(u12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
            end
        end

        if game:GetEngineFeature("EnableTCSChatTranslation") and GetFFlagChatTranslationSettingEnabled() then
            if GetFFlagChatTranslationHoldoutEnabled() then
                if getChatTranslationLayerData((GetFStringChatTranslationLayerName())).ChatTranslationEnabled then
                    if GetFFlagChatTranslationForceSetting() then
                        GameSettings.ChatTranslationEnabled = true
                    end
                elseif not EngineFeature then
                    pcall(function() -- Line: 5263; upvalues: TextChatService (upval)
                        TextChatService.ChatTranslationEnabled = false
                    end)
                elseif not GetFFlagChatTranslationNewDefaults() then
                    GameSettings.ChatTranslationEnabled = false
                elseif GameSettings.ChatTranslationLocale == "" then
                    GameSettings.ChatTranslationEnabled = false
                    GameSettings.ChatTranslationLocale = "en_us"
                end
            end

            ChatTranslationOptionsWithChatLanguageSwitcherInitializer(u12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
        end

        if if not RunService:IsStudio() then
            if game:GetEngineFeature("CaptureModeEnabled") ~= false then
                if not u908 then true else not u731
            else
                false
        else
            false then
            createFeedbackModeOptions()
        end
    end

    return u12
end)())