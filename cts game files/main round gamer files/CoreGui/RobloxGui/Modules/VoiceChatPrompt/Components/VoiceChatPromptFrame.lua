-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChatPrompt.Components.VoiceChatPromptFrame
-- Decompile time: 76.59 ms

local promptSignalCallback
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local FFlagVoiceChatBanDurationUseServerTime = require(script.Parent.Parent.Parent.VoiceChat.Flags.FFlagVoiceChatBanDurationUseServerTime)
local Cryo = require(CorePackages.Packages.Cryo)
local renderWithCoreScriptsStyleProvider = require(script.Parent.Parent.Parent.Common.renderWithCoreScriptsStyleProvider)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local useLastInput = Responsive.useLastInput
local UIBlox = require(CorePackages.Packages.UIBlox)
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Toast = UIBlox.App.Dialog.Toast
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local validateStyle = UIBlox.Style.Validator.validateStyle
local PromptType = require(script.Parent.Parent.PromptType)
local InGameMenuPolicy = require(script.Parent.Parent.Parent.InGameMenu.InGameMenuPolicy)
local VoiceChatConsentModal = require(script.Parent.VoiceChatConsentModal)
local VoiceChatTooltip = require(script.Parent.VoiceChatTooltip)
local DevicePermissionsModal = require(script.Parent.DevicePermissionsModal)
local Assets = require(script.Parent.Parent.Parent.InGameMenu.Resources.Assets)
local VoiceChatCore = require(CorePackages.Workspace.Packages.VoiceChatCore)
local Flags = VoiceChatCore.Flags

if Flags then
    Flags = VoiceChatCore.Flags.GetFFlagMicConsumerRegistry
end

local Flags_2 = (require(CorePackages.Workspace.Packages.VoiceChat)).Flags
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GetFFlagEnableVoicePromptReasonText = require(RobloxGui.Modules.Flags.GetFFlagEnableVoicePromptReasonText)
local GetFFlagSupportGamepadNavInVoiceModals = Flags_2.GetFFlagSupportGamepadNavInVoiceModals
local GetFIntVoiceToxicityToastDurationSeconds = require(RobloxGui.Modules.Flags.GetFIntVoiceToxicityToastDurationSeconds)
local u178 = game:DefineFastFlag("VoiceChatOnlyReportVoiceBans", false)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagAgeCheckJoinIntentUnmutes = SharedFlags.FFlagAgeCheckJoinIntentUnmutes
local GetFFlagShowDevicePermissionsModal = SharedFlags.GetFFlagShowDevicePermissionsModal
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFIntVoiceJoinM3ToastDurationSeconds = require(RobloxGui.Modules.Flags.GetFIntVoiceJoinM3ToastDurationSeconds)
local GetFFlagEnableSeamlessVoiceDataConsentToast = require(RobloxGui.Modules.Flags.GetFFlagEnableSeamlessVoiceDataConsentToast)
local GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 = require(script.Parent.Parent.Parent.VoiceChat.Flags.GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2)
local VoiceNudgeUseNewDACopy = require(script.Parent.Parent.Parent.VoiceChat.Helpers.VoiceNudgeUseNewDACopy)
local u224 = game:DefineFastFlag("VoiceNudgeUseNewConfirmButton", false)
local FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast = require(script.Parent.Parent.Parent.VoiceChat.Flags.FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast)
local FFlagMicPrivacyToastInformative = require(RobloxGui.Modules.VoiceChat.Flags.FFlagMicPrivacyToastInformative)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local LocalizationService = game:GetService("LocalizationService")
local u260 = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId)
local u265 = Color3.fromRGB(255, 255, 255)
local u270 = Color3.fromRGB(220, 220, 220)

local function formatMicPromptText(a1, a2) -- Line: 88; upvalues: Flags (val), u260 (ref)
    if not Flags() then
        return nil
    end

    local success, err = pcall(function() -- Line: 93; upvalues: u260 (upval), a1 (val)
        return u260:Format(a1)
    end)

    if success then
        return err
    end

    return a2
end

Roact.PureComponent:extend("VoiceChatPromptFrame")

local u283 = {[PromptType.None] = ""}
u283[PromptType.NotAudible] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.NotAudible"))
local NotAudibleVoiceChatVolume = PromptType.NotAudibleVoiceChatVolume
u283[NotAudibleVoiceChatVolume] = if not FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast then
    nil
else
    u260:Format("Feature.SettingsHub.Prompt.NotAudible")
u283[PromptType.Permission] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicrophonePermission"))
u283[PromptType.Retry] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicrophonePermission"))
u283[PromptType.Place] = "Exceeds Max Players"
u283[PromptType.User] = "Not Eligible for Voice"
u283[PromptType.VoiceChatSuspendedTemporaryAvatarChat] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicAndCameraUseSuspended"))
u283[PromptType.VoiceChatSuspendedTemporary] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicUseSuspended"))
u283[PromptType.VoiceChatSuspendedTemporaryB] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.VoiceChatSuspended"))
u283[PromptType.VoiceChatSuspendedPermanent] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.VoiceChatSuspended"))
u283[PromptType.VoiceLoading] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Connecting"))
u283[PromptType.VoiceToxicityModal] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.RememberRules"))
u283[PromptType.VoiceToxicityToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.RememberRules"))
u283[PromptType.VoiceToxicityFeedbackToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.ThankYouForFeedback"))
u283[PromptType.VoiceChatSuspendedTemporaryToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicUseSuspended"))
u283[PromptType.VoiceConsentDeclinedToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.ChangeYourMind"))
u283[PromptType.VoiceConsentAcceptedToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.JoinedVoiceChat"))
u283[PromptType.VoiceConsentModalV1] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.GetVoiceChat"))
u283[PromptType.VoiceConsentModalV2] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.VoiceChatWithOthers"))
u283[PromptType.VoiceConsentModalV3] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.GetVoiceChat"))
u283[PromptType.JoinedVoiceToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.JoinedVoiceChat"))
u283[PromptType.JoinVoiceSTUX] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.JoinedVoiceChat"))
u283[PromptType.LeaveVoice] = (u260:Format("Feature.SettingsHub.Prompt.LeaveVoiceChatV2"))
u283[PromptType.JoinVoice] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.JoinedVoiceChatV2"))
u283[PromptType.DevicePermissionsModal] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.NeedMicrophoneAccess"))
local VoiceDataConsentOptOutToast = PromptType.VoiceDataConsentOptOutToast
u283[VoiceDataConsentOptOutToast] = if not GetFFlagEnableSeamlessVoiceDataConsentToast() then
    nil
else
    u260:Format("Feature.SettingsHub.Prompt.Title.ImproveVoiceChat")
u283[PromptType.UnifiedJoinVoiceToast] = (u260:Format("Feature.SettingsHub.Prompt.JoinedVoiceChatV3"))
u283[PromptType.AgeCheckForVoiceToast] = (u260:Format("Feature.SettingsHub.Prompt.Title.AgeCheckForVoiceToast"))
u283[PromptType.UpdateOnAutoJoinToast] = (u260:Format("Feature.SettingsHub.Prompt.UpdateToVoiceChat"))
local VoiceChatSuspendedTemporaryBV2 = PromptType.VoiceChatSuspendedTemporaryBV2
u283[VoiceChatSuspendedTemporaryBV2] = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.VoiceChatSuspendedV2")
local VoiceToxicityModalV2 = PromptType.VoiceToxicityModalV2
u283[VoiceToxicityModalV2] = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.RememberRulesVoiceChat")
local VoiceToxicityToastV2 = PromptType.VoiceToxicityToastV2
u283[VoiceToxicityToastV2] = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.RememberRulesVoiceChat")

u283[PromptType.MicPermissionDenied] = function() -- Line: 99; upvalues: Flags (val), u260 (ref)
    if not Flags() then
        return nil
    end

    local u3 = "Feature.SettingsHub.Prompt.MicPermissionDenied"
    local success, err = pcall(function() -- Line: 93; upvalues: u260 (upval), u3 (val)
        return u260:Format(u3)
    end)

    if success then
        return err
    end

    return "Can't access microphone"
end

u283[PromptType.MicFirstUnmutePrivacy] = function() -- Line: 103; upvalues: Flags (val), u260 (ref)
    if not Flags() then
        return nil
    end

    local u3 = "Feature.SettingsHub.Prompt.MicFirstUnmutePrivacy"
    local success, err = pcall(function() -- Line: 93; upvalues: u260 (upval), u3 (val)
        return u260:Format(u3)
    end)

    if success then
        return err
    end

    return "Microphone is active"
end

local u497 = {[PromptType.None] = ""}
u497[PromptType.NotAudible] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.NotAudible"))
local NotAudibleVoiceChatVolume_2 = PromptType.NotAudibleVoiceChatVolume
u497[NotAudibleVoiceChatVolume_2] = if not FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast then
    nil
else
    u260:Format("Feature.SettingsHub.Prompt.Subtitle.NotAudibleVoiceChatVolume")
u497[PromptType.Permission] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.MicrophonePermission"))
u497[PromptType.Retry] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Retry"))
u497[PromptType.Place] = "Spatial voice is only available for places with Max Players of 30 or less."
u497[PromptType.User] = "This account is not eligible to use Spatial Voice."
u497[PromptType.VoiceChatSuspendedTemporary] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Microphone"))
u497[PromptType.VoiceChatSuspendedTemporaryAvatarChat] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.MicAndCamera"))
u497[PromptType.VoiceChatSuspendedTemporaryB] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporaryVoiceBan1"))
u497[PromptType.VoiceChatSuspendedPermanent] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Revoked"))
u497[PromptType.VoiceLoading] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Connecting"))
u497[PromptType.VoiceToxicityModal] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.VoiceToxicityModal"))
u497[PromptType.VoiceToxicityToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.VoiceToxicityToast"))
u497[PromptType.VoiceToxicityFeedbackToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.ThanksForLettingUsKnow"))

u497[PromptType.VoiceChatSuspendedTemporaryToast] = function(a1) -- Line: 225; upvalues: RobloxTranslator (val)
    return RobloxTranslator:FormatByKey(
        "Feature.SettingsHub.Description.ChatWithVoiceDisabledUntil",
        {dateTime = a1}
    )
end

u497[PromptType.VoiceConsentDeclinedToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.JoinVoiceLater"))
u497[PromptType.VoiceConsentAcceptedToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.MuteAnyoneAnytime"))
u497[PromptType.VoiceConsentModalV1] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.InExpVoiceUpsell1"))
u497[PromptType.VoiceConsentModalV2] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.InExpVoiceUpsell2"))
u497[PromptType.VoiceConsentModalV3] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.InExpVoiceUpsell2"))
u497[PromptType.JoinedVoiceToast] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.DisconnectOrMute"))
u497[PromptType.JoinVoiceSTUX] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.DisconnectOrMuteHere"))
u497[PromptType.DevicePermissionsModal] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.AllowMicrophoneAccess"))
local VoiceDataConsentOptOutToast_2 = PromptType.VoiceDataConsentOptOutToast
u497[VoiceDataConsentOptOutToast_2] = if not GetFFlagEnableSeamlessVoiceDataConsentToast() then
    nil
else
    u260:Format("Feature.SettingsHub.Prompt.Subtitle.ThanksForVoiceData")
u497[PromptType.UnifiedJoinVoiceToast] = (RobloxTranslator:FormatByKey("Feature.Captures.Prompt.Subtitle.VoiceChatRecordingTrustedFriendsAgeGroup"))
u497[PromptType.AgeCheckForVoiceToast] = (u260:Format("Feature.SettingsHub.Prompt.Subtitle.GoToAccountInfo"))
u497[PromptType.UpdateOnAutoJoinToast] = (u260:Format("Feature.SettingsHub.Prompt.Subtitle.TalkAgeGroupTrustedFriendsUpdate"))
local VoiceChatSuspendedTemporaryBV2_2 = PromptType.VoiceChatSuspendedTemporaryBV2
u497[VoiceChatSuspendedTemporaryBV2_2] = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporaryVoiceBan1V2")
local VoiceToxicityModalV2_2 = PromptType.VoiceToxicityModalV2
u497[VoiceToxicityModalV2_2] = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.VoiceToxicityModalV2")
local VoiceToxicityToastV2_2 = PromptType.VoiceToxicityToastV2
u497[VoiceToxicityToastV2_2] = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.VoiceToxicityToastV2")

u497[PromptType.MicPermissionDenied] = function() -- Line: 107; upvalues: Flags (val), u260 (ref)
    if not Flags() then
        return nil
    end

    local u3 = "Feature.SettingsHub.Prompt.Subtitle.MicPermissionDenied"
    local success, err = pcall(function() -- Line: 93; upvalues: u260 (upval), u3 (val)
        return u260:Format(u3)
    end)

    if success then
        return err
    end

    return "To use your microphone, tap here to update your device settings."
end

u497[PromptType.MicFirstUnmutePrivacy] = function()
    -- Line: 114
    -- upvalues: FFlagMicPrivacyToastInformative (val), Flags (val), u260 (ref)
    local u2 = if not FFlagMicPrivacyToastInformative then
        "Feature.SettingsHub.Prompt.Subtitle.MicFirstUnmutePrivacy"
    else
        "Feature.SettingsHub.Prompt.Subtitle.MicActivePrivacyInfo"

    if not Flags() then
        return nil
    end

    local success, err = pcall(function() -- Line: 93; upvalues: u260 (upval), u2 (val)
        return u260:Format(u2)
    end)

    if success then
        return err
    end

    return if not FFlagMicPrivacyToastInformative then
        "We process and then delete your audio. Tap to view our privacy policy."
    else
        "We process and then delete your audio per our privacy policy."
end

if RunService:IsStudio() then
    u283[PromptType.Place] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Place"))
    u283[PromptType.User] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.User"))
    u497[PromptType.Place] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Place"))
    u497[PromptType.User] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.User"))
end

RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.Respect")

local u768 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.FutureViolations")
local u772 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.EffectiveUntil")
local u776 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Understand")
local u780 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.GotIt")
local u784 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.IncorrectNudge")
local u788 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporaryVoiceBan2")
local u797 = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.Ok")
local u806 = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporaryVoiceBan2V2")
local u815 = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
    nil
else
    RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.IncorrectNudgeV2")

local function v1(a1) -- Line: 304; upvalues: LocalizationService (val); types: a1: number
    return (DateTime.fromUnixTimestamp(a1)):FormatLocalTime("l LT", LocalizationService.RobloxLocaleId)
end

local function v2(a1)
    -- Line: 308
    -- upvalues: PromptType (val), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val)
    local v1 = true

    if a1 ~= PromptType.VoiceChatSuspendedPermanent then
        v1 = true

        if a1 ~= PromptType.VoiceChatSuspendedTemporary then
            v1 = true

            if a1 ~= PromptType.VoiceChatSuspendedTemporaryAvatarChat then
                v1 = true

                if a1 ~= PromptType.VoiceChatSuspendedTemporaryB then
                    v1 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                        and a1 == PromptType.VoiceChatSuspendedTemporaryBV2
                end
            end
        end
    end

    return v1
end

local function IsModalNudge(a1)
    -- Line: 319
    -- upvalues: PromptType (val), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val)
    local v1 = true

    if a1 ~= PromptType.VoiceToxicityModal then
        v1 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
            and a1 == PromptType.VoiceToxicityModalV2
    end

    return v1
end

local function IsVoiceConsentModal(a1) -- Line: 324; upvalues: PromptType (val)
    local v1 = true

    if a1 ~= PromptType.VoiceConsentModalV1 then
        v1 = true

        if a1 ~= PromptType.VoiceConsentModalV2 then
            v1 = a1 == PromptType.VoiceConsentModalV3
        end
    end

    return v1
end

local function IsDevicePermissionsModal(a1) -- Line: 330; upvalues: PromptType (val)
    return a1 == PromptType.DevicePermissionsModal
end

local function PromptTypeIsModal(a1)
    -- Line: 334
    -- upvalues: PromptType (val), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val)
    local v1 = true

    if a1 ~= PromptType.VoiceChatSuspendedPermanent then
        v1 = true

        if a1 ~= PromptType.VoiceChatSuspendedTemporary then
            v1 = true

            if a1 ~= PromptType.VoiceChatSuspendedTemporaryAvatarChat then
                v1 = true

                if a1 ~= PromptType.VoiceChatSuspendedTemporaryB then
                    v1 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                        and a1 == PromptType.VoiceChatSuspendedTemporaryBV2
                end
            end
        end
    end

    if not v1 then
        v1 = true

        if a1 ~= PromptType.VoiceToxicityModal then
            v1 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                and a1 == PromptType.VoiceToxicityModalV2
        end

        if not v1 then
            v1 = true

            if a1 ~= PromptType.VoiceConsentModalV1 then
                v1 = true

                if a1 ~= PromptType.VoiceConsentModalV2 then
                    v1 = a1 == PromptType.VoiceConsentModalV3
                end
            end

            if not v1 then
                v1 = a1 == PromptType.DevicePermissionsModal
            end
        end
    end

    return v1
end

local function PromptTypeIsVoiceConsent(a1) -- Line: 341; upvalues: PromptType (val)
    local v1 = true

    if a1 ~= PromptType.VoiceConsentDeclinedToast then
        v1 = a1 == PromptType.VoiceConsentAcceptedToast
    end

    return v1
end

local function PromptTypeIsVoiceDataConsent(a1) -- Line: 345; upvalues: PromptType (val)
    return a1 == PromptType.VoiceDataConsentOptOutToast
end

local function PromptTypeIsConnectDisconnectToast(a1) -- Line: 349; upvalues: PromptType (val)
    local v1 = true

    if a1 ~= PromptType.JoinVoice then
        v1 = true

        if a1 ~= PromptType.LeaveVoice then
            v1 = a1 == PromptType.UnifiedJoinVoiceToast
        end
    end

    return v1
end

local function ShouldShowBannedUntil(a1)
    -- Line: 355
    -- upvalues: PromptType (val), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val)
    local v1 = true

    if a1 ~= PromptType.VoiceChatSuspendedTemporary then
        v1 = true

        if a1 ~= PromptType.VoiceChatSuspendedTemporaryAvatarChat then
            v1 = true

            if a1 ~= PromptType.VoiceChatSuspendedTemporaryToast then
                v1 = true

                if a1 ~= PromptType.VoiceChatSuspendedTemporaryB then
                    v1 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                        and a1 == PromptType.VoiceChatSuspendedTemporaryBV2
                end
            end
        end
    end

    return v1
end

local function ShouldShowSecondaryButton(a1)
    -- Line: 366
    -- upvalues: PromptType (val), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val)
    local v1 = true

    if a1 ~= PromptType.VoiceChatSuspendedTemporaryB then
        if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
            v1 = true

            if a1 ~= PromptType.VoiceToxicityModal then
                v1 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                    and a1 == PromptType.VoiceToxicityModalV2
            end
        else
            v1 = true

            if a1 ~= PromptType.VoiceChatSuspendedTemporaryBV2 then
                v1 = true

                if a1 ~= PromptType.VoiceToxicityModal then
                    v1 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                        and a1 == PromptType.VoiceToxicityModalV2
                end
            end
        end
    end

    return v1
end

local u864 = if not FFlagAgeCheckJoinIntentUnmutes then nil else setmetatable(
    {},
    {__mode = "k"}
)

local function v3(a1)
    -- Line: 376
    -- upvalues: PromptType (val), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val)
    -- upvalues: GetFIntVoiceToxicityToastDurationSeconds (val), GetFIntVoiceJoinM3ToastDurationSeconds (val)
    -- types: a1: string
    local v1 = true

    if a1 ~= PromptType.VoiceToxicityToast then
        v1 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
            and a1 == PromptType.VoiceToxicityToastV2
    end

    if v1 then
        return GetFIntVoiceToxicityToastDurationSeconds()
    end

    if a1 == PromptType.JoinedVoiceToast then
        return GetFIntVoiceJoinM3ToastDurationSeconds()
    end

    return 3
end

function promptSignalCallback(a1, a2)
    -- Line: 389
    -- upvalues: FFlagAgeCheckJoinIntentUnmutes (val), PromptType (val), u864 (val), promptSignalCallback (val)
    -- upvalues: GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val), EngineFeature (val)
    -- upvalues: RbxAnalyticsService (val), u283 (val), u497 (val), FFlagVoiceChatBanDurationUseServerTime (val)
    -- upvalues: LocalizationService (val), Flags (val), Images (val), CorePackages (val)
    -- upvalues: FFlagMicPrivacyToastInformative (val), GetFFlagEnableSeamlessVoiceDataConsentToast (val)
    -- upvalues: GetFIntVoiceToxicityToastDurationSeconds (val), GetFIntVoiceJoinM3ToastDurationSeconds (val)
    -- upvalues: RobloxTranslator (val), u772 (val), Roact (val)
    local v1

    if FFlagAgeCheckJoinIntentUnmutes and a2 == PromptType.MicFirstUnmutePrivacy then
        v1 = (u864[a1.props.VoiceChatServiceManager or a1] or 0) - os.clock()

        if v1 > 0 then
            task.delay(
                v1,
                function() -- Line: 397; upvalues: a1 (val), promptSignalCallback (upval), a2 (val)
                    if not a1.isUnmounting then
                        promptSignalCallback(a1, a2)
                    end
                end
            )
            return
        end
    end

    local v2 = true

    if a2 ~= PromptType.VoiceChatSuspendedPermanent then
        v2 = true

        if a2 ~= PromptType.VoiceChatSuspendedTemporary then
            v2 = true

            if a2 ~= PromptType.VoiceChatSuspendedTemporaryAvatarChat then
                v2 = true

                if a2 ~= PromptType.VoiceChatSuspendedTemporaryB then
                    v2 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                        and a2 == PromptType.VoiceChatSuspendedTemporaryBV2
                end
            end
        end
    end

    if v2 then
        if a1.props.Analytics then
            a1.props.Analytics:reportBanMessageEvent("Shown")
        end

        if a1.props.VoiceChatServiceManager then
            a1.props.VoiceChatServiceManager:reportBanMessage("Shown")
        end
    end

    v2 = true

    if a2 ~= PromptType.VoiceConsentModalV1 then
        v2 = true

        if a2 ~= PromptType.VoiceConsentModalV2 then
            v2 = a2 == PromptType.VoiceConsentModalV3
        end
    end

    if v2 and a1.props.Analytics then
        v2 = ""

        if EngineFeature then
            v2 = RbxAnalyticsService:GetPlaySessionId()
        end

        a1.props.Analytics:reportInExpConsent("shown", a1.props.VoiceChatServiceManager.inExpUpsellEntrypoint, game.GameId, game.PlaceId, v2)
    end

    if a2 == PromptType.DevicePermissionsModal
        and a1.props.Analytics
        and a1.props.VoiceChatServiceManager then
        a1.props.Analytics:reportDevicePermissionsModalEvent("Shown", a1.props.VoiceChatServiceManager:GetSessionId(), (a1.props.VoiceChatServiceManager:GetInExpUpsellAnalyticsData()))
    end

    if a2 and a2 ~= PromptType.None then
        local v3, v4, v5
        v2 = u283[a2]
        v1 = u497[a2]
        local v6 = true

        if a2 ~= PromptType.JoinVoice then
            v6 = true

            if a2 ~= PromptType.LeaveVoice then
                v6 = a2 == PromptType.UnifiedJoinVoiceToast
            end
        end

        if v6
            and a1.props.VoiceChatServiceManager
            and a1.props.VoiceChatServiceManager:HasSeamlessVoiceFeature("HideJoinToastSubtitle") then
            v1 = nil
        end

        local bannedUntil = a1.props.bannedUntil

        if FFlagVoiceChatBanDurationUseServerTime then
            local bannedUntil_2 = a1.props.bannedUntil

            if bannedUntil_2 then
                local absoluteSeconds = a1.props.bannedUntil.absoluteSeconds
                bannedUntil_2 = (DateTime.fromUnixTimestamp(absoluteSeconds)):FormatLocalTime("l LT", LocalizationService.RobloxLocaleId)
            end

            bannedUntil = bannedUntil_2
        end

        if typeof(v2) == "function" then
            v2 = v2(bannedUntil)
        end

        if typeof(v1) == "function" then
            v1 = v1(bannedUntil)
        end

        local v7 = nil
        local v8 = false

        if not Flags() then
            if not Flags() then
                if a2 ~= PromptType.UpdateOnAutoJoinToast then
                    v4 = true

                    if a2 ~= PromptType.VoiceConsentDeclinedToast then
                        v4 = a2 == PromptType.VoiceConsentAcceptedToast
                    end

                    if v4 or a2 == PromptType.JoinedVoiceToast then
                        v3 = Images["icons/controls/publicAudioJoin"]
                    elseif a2 ~= PromptType.UnifiedJoinVoiceToast then
                        v4 = true

                        if a2 ~= PromptType.JoinVoice then
                            v4 = true

                            if a2 ~= PromptType.LeaveVoice then
                                v4 = a2 == PromptType.UnifiedJoinVoiceToast
                            end
                        end

                        v3 = if not v4 then
                            if not (a2 == PromptType.VoiceDataConsentOptOutToast) then
                                Images["icons/status/alert"]
                            else
                                if not GetFFlagEnableSeamlessVoiceDataConsentToast() then
                                    Images["icons/status/alert"]
                                else
                                    nil
                        else
                            Images["icons/actions/info"]
                    else
                        v3 = Images["icons/controls/publicAudioJoin"]
                    end
                else
                    v3 = Images["icons/controls/microphone"]
                end
            elseif a2 == PromptType.MicFirstUnmutePrivacy then
                v3 = Images["icons/controls/microphone"]

                function v7() -- Line: 482; upvalues: CorePackages (upval)
                    (require(CorePackages.Workspace.Packages.LinkingProtocol).LinkingProtocol.default:openURL("https://en.help.roblox.com/hc/articles/115004630823")):catch(function()
                        -- Line: 485
                    end)
                end

                if FFlagMicPrivacyToastInformative then
                    v8 = true
                end
            elseif a2 ~= PromptType.UpdateOnAutoJoinToast then
                v4 = true

                if a2 ~= PromptType.VoiceConsentDeclinedToast then
                    v4 = a2 == PromptType.VoiceConsentAcceptedToast
                end

                if v4 or a2 == PromptType.JoinedVoiceToast then
                    v3 = Images["icons/controls/publicAudioJoin"]
                elseif a2 ~= PromptType.UnifiedJoinVoiceToast then
                    v4 = true

                    if a2 ~= PromptType.JoinVoice then
                        v4 = true

                        if a2 ~= PromptType.LeaveVoice then
                            v4 = a2 == PromptType.UnifiedJoinVoiceToast
                        end
                    end

                    v3 = if not v4 then
                        if not (a2 == PromptType.VoiceDataConsentOptOutToast) then
                            Images["icons/status/alert"]
                        else
                            if not GetFFlagEnableSeamlessVoiceDataConsentToast() then
                                Images["icons/status/alert"]
                            else
                                nil
                    else
                        Images["icons/actions/info"]
                else
                    v3 = Images["icons/controls/publicAudioJoin"]
                end
            else
                v3 = Images["icons/controls/microphone"]
            end
        elseif a2 == PromptType.MicPermissionDenied then
            v3 = Images["icons/status/alert"]

            function v7() -- Line: 470; upvalues: CorePackages (upval)
                local LinkingProtocol = require(CorePackages.Workspace.Packages.LinkingProtocol)
                local default = LinkingProtocol.LinkingProtocol.default
                local SettingsRoute = LinkingProtocol.Enums.SettingsRoute
                local v1, v2 = default:supportsSwitchToSettingsApp(if not SettingsRoute then nil else SettingsRoute.Microphone):await()

                if v1 and v2 then
                    local Microphone
                    ;(default:switchToSettingsApp(Microphone)):catch(function() -- Line: 477
                    end)
                end
            end
        elseif not Flags() then
            if a2 ~= PromptType.UpdateOnAutoJoinToast then
                v4 = true

                if a2 ~= PromptType.VoiceConsentDeclinedToast then
                    v4 = a2 == PromptType.VoiceConsentAcceptedToast
                end

                if v4 or a2 == PromptType.JoinedVoiceToast then
                    v3 = Images["icons/controls/publicAudioJoin"]
                elseif a2 ~= PromptType.UnifiedJoinVoiceToast then
                    v4 = true

                    if a2 ~= PromptType.JoinVoice then
                        v4 = true

                        if a2 ~= PromptType.LeaveVoice then
                            v4 = a2 == PromptType.UnifiedJoinVoiceToast
                        end
                    end

                    v3 = if not v4 then
                        if not (a2 == PromptType.VoiceDataConsentOptOutToast) then
                            Images["icons/status/alert"]
                        else
                            if not GetFFlagEnableSeamlessVoiceDataConsentToast() then
                                Images["icons/status/alert"]
                            else
                                nil
                    else
                        Images["icons/actions/info"]
                else
                    v3 = Images["icons/controls/publicAudioJoin"]
                end
            else
                v3 = Images["icons/controls/microphone"]
            end
        elseif a2 == PromptType.MicFirstUnmutePrivacy then
            v3 = Images["icons/controls/microphone"]

            function v7() -- Line: 482; upvalues: CorePackages (upval)
                (require(CorePackages.Workspace.Packages.LinkingProtocol).LinkingProtocol.default:openURL("https://en.help.roblox.com/hc/articles/115004630823")):catch(function()
                    -- Line: 485
                end)
            end

            if FFlagMicPrivacyToastInformative then
                v8 = true
            end
        elseif a2 ~= PromptType.UpdateOnAutoJoinToast then
            v4 = true

            if a2 ~= PromptType.VoiceConsentDeclinedToast then
                v4 = a2 == PromptType.VoiceConsentAcceptedToast
            end

            if v4 or a2 == PromptType.JoinedVoiceToast then
                v3 = Images["icons/controls/publicAudioJoin"]
            elseif a2 ~= PromptType.UnifiedJoinVoiceToast then
                v4 = true

                if a2 ~= PromptType.JoinVoice then
                    v4 = true

                    if a2 ~= PromptType.LeaveVoice then
                        v4 = a2 == PromptType.UnifiedJoinVoiceToast
                    end
                end

                v3 = if not v4 then
                    if not (a2 == PromptType.VoiceDataConsentOptOutToast) then
                        Images["icons/status/alert"]
                    else
                        if not GetFFlagEnableSeamlessVoiceDataConsentToast() then
                            Images["icons/status/alert"]
                        else
                            nil
                else
                    Images["icons/actions/info"]
            else
                v3 = Images["icons/controls/publicAudioJoin"]
            end
        else
            v3 = Images["icons/controls/microphone"]
        end

        local v9 = {showPrompt = true, promptType = a2}
        local v10 = {iconImage = v3, toastTitle = v2, toastSubtitle = v1}
        local v11 = if not v8 then
            v7
                or function() -- Line: 516; upvalues: a1 (val)
                    if a1.props.onPrimaryActivated then
                        a1.props.onPrimaryActivated()
                    end
                end
        else
            nil
        v10.onActivated = v11

        function v10.onDismissed() -- Line: 521
        end

        v9.toastContent = v10

        a1:setState(v9)

        if FFlagAgeCheckJoinIntentUnmutes then
            v4 = a1.props.VoiceChatServiceManager or a1
            v10 = os.clock() + 0.5
            local v12 = true

            if a2 ~= PromptType.VoiceToxicityToast then
                v12 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                    and a2 == PromptType.VoiceToxicityToastV2
            end

            u864[v4] = v10
                + (if not v12 then
                    if a2 ~= PromptType.JoinedVoiceToast then
                        3
                    else
                        GetFIntVoiceJoinM3ToastDurationSeconds()
                else
                    GetFIntVoiceToxicityToastDurationSeconds())
        end

        v4 = true

        if a2 ~= PromptType.VoiceChatSuspendedTemporary then
            v4 = true

            if a2 ~= PromptType.VoiceChatSuspendedTemporaryAvatarChat then
                v4 = true

                if a2 ~= PromptType.VoiceChatSuspendedTemporaryToast then
                    v4 = true

                    if a2 ~= PromptType.VoiceChatSuspendedTemporaryB then
                        v4 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                            and a2 == PromptType.VoiceChatSuspendedTemporaryBV2
                    end
                end
            end
        end

        if not v4 then
            return
        end

        if not FFlagVoiceChatBanDurationUseServerTime then
            v5 = RobloxTranslator:FormatByKey(
                "Feature.SettingsHub.Prompt.XMinuteSuspension",
                {banDurationInMinutes = a1.props.bannedUntil}
            )
            v9 = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                nil
            else
                RobloxTranslator:FormatByKey(
                    "Feature.SettingsHub.Prompt.XMinuteSuspensionV2",
                    {banDurationInMinutes = a1.props.bannedUntil}
                )
            v4 = if a2 ~= PromptType.VoiceChatSuspendedTemporaryB then
                if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                    " " .. a1.props.bannedUntil .. "."
                else
                    if a2 ~= PromptType.VoiceChatSuspendedTemporaryBV2 then
                        " " .. a1.props.bannedUntil .. "."
                    else
                        v9
            else
                v5
        else
            local absoluteSeconds_2
            v5 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                and a2 == PromptType.VoiceChatSuspendedTemporaryBV2
            v9 = true

            if a2 ~= PromptType.VoiceChatSuspendedTemporaryB then
                v9 = v5
            end

            local minutes = a1.props.bannedUntil.minutes
            v11 = v9

            if v11 then
                v11 = false

                if minutes >= 1 then
                    v11 = minutes <= 60
                end
            end

            if not v11 then
                if not v11 then
                    absoluteSeconds_2 = a1.props.bannedUntil.absoluteSeconds
                    v4 = u772
                        .. " "
                            .. ((DateTime.fromUnixTimestamp(absoluteSeconds_2)):FormatLocalTime("l LT", LocalizationService.RobloxLocaleId))
                                .. "."
                else
                    v4 = RobloxTranslator:FormatByKey(
                        "Feature.SettingsHub.Prompt.XMinuteSuspension",
                        {banDurationInMinutes = minutes}
                    )
                end
            elseif v5 then
                v4 = RobloxTranslator:FormatByKey(
                    "Feature.SettingsHub.Prompt.XMinuteSuspensionV2",
                    {banDurationInMinutes = minutes}
                )
            elseif not v11 then
                absoluteSeconds_2 = a1.props.bannedUntil.absoluteSeconds
                v4 = u772
                    .. " "
                        .. ((DateTime.fromUnixTimestamp(absoluteSeconds_2)):FormatLocalTime("l LT", LocalizationService.RobloxLocaleId))
                            .. "."
            else
                v4 = RobloxTranslator:FormatByKey(
                    "Feature.SettingsHub.Prompt.XMinuteSuspension",
                    {banDurationInMinutes = minutes}
                )
            end
        end

        a1:setState({banEnd = v4})

        return
    end

    a1:setState({promptType = PromptType.None, toastContent = Roact.None})
end

local v4 = Roact.PureComponent:extend("VoiceChatPromptFrame")
v4.validateProps = t.strictInterface({
    promptSignal = t.optional(t.RBXScriptSignal),
    errorText = t.optional(t.string),
    bannedUntil = t.optional(
        if not FFlagVoiceChatBanDurationUseServerTime then
            t.string
        else
            t.interface({minutes = t.number, absoluteSeconds = t.number})
    ),
    onContinueFunc = t.optional(t.callback),
    onPrimaryActivated = t.optional(t.callback),
    onSecondaryActivated = t.optional(t.callback),
    onReadyForSignal = t.optional(t.callback),
    Analytics = t.optional(t.table),
    VoiceChatServiceManager = t.optional(t.table),
    showNewContent = t.optional(t.boolean),
    showCheckbox = t.optional(t.boolean),
    showDataConsentToast = t.optional(t.boolean),
    policyMapper = t.optional(t.callback),
    appStyle = validateStyle,
    settingsAppAvailable = t.optional(t.boolean),
    UserInputService = t.optional(t.table),
    lastInput = t.optional(t.string),
})

function v4.init(a1)
    -- Line: 617
    -- upvalues: PromptType (val), GetFFlagSupportGamepadNavInVoiceModals (val), Roact (val), RobloxTranslator (val)
    -- upvalues: u283 (val), u497 (val), promptSignalCallback (val), ContextActionService (val)
    -- upvalues: GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val), VoiceNudgeUseNewDACopy (val), u178 (val)
    a1.promptStyle = {Theme = a1.props.appStyle.Theme, Font = a1.props.appStyle.Font}
    a1.state = {
        banEnd = "",
        showPrompt = true,
        screenSize = Vector2.new(0, 0),
        promptType = PromptType.None,
    }
    a1.ref = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else Roact.createRef()

    if a1.props.showNewContent then
        local v1 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.MicUseSuspended")
        local v2 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.TemporarySuspension2")
        u283[PromptType.VoiceChatSuspendedTemporary] = v1
        u283[PromptType.VoiceChatSuspendedPermanent] = v1
        u497[PromptType.VoiceChatSuspendedTemporary] = v2
    end

    function a1.onScreenSizeChanged(a1_2) -- Line: 641; upvalues: a1 (val)
        if a1.state.screenSize ~= a1_2.AbsoluteSize then
            a1:setState({screenSize = a1_2.AbsoluteSize})
        end
    end

    function a1.promptSignalCallback(a1_2) -- Line: 649; upvalues: promptSignalCallback (upval), a1 (val)
        promptSignalCallback(a1, a1_2)
    end

    function a1.closeVoiceBanPrompt()
        -- Line: 653
        -- upvalues: a1 (val), ContextActionService (upval), PromptType (upval)
        -- upvalues: GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (upval), VoiceNudgeUseNewDACopy (upval)
        -- upvalues: u178 (upval)
        a1:setState({showPrompt = false})

        if a1.props.onContinueFunc then
            a1.props.onContinueFunc()
        end

        ContextActionService:UnbindCoreAction("CloseVoiceBanPrompt")

        local v1 = a1.state.promptType == PromptType.VoiceChatSuspendedTemporaryB
        local v2 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
            and VoiceNudgeUseNewDACopy()
                and a1.state.promptType == PromptType.VoiceChatSuspendedTemporaryBV2

        if not u178 then
            if not v1 and not v2 then
                if a1.props.Analytics then
                    a1.props.Analytics:reportBanMessageEvent("Acknowledged")
                end

                if a1.props.VoiceChatServiceManager then
                    a1.props.VoiceChatServiceManager:reportBanMessage("Acknowledged")
                end
            end

            return
        end

        local promptType = a1.state.promptType
        local v3 = true

        if promptType ~= PromptType.VoiceChatSuspendedPermanent then
            v3 = true

            if promptType ~= PromptType.VoiceChatSuspendedTemporary then
                v3 = true

                if promptType ~= PromptType.VoiceChatSuspendedTemporaryAvatarChat then
                    v3 = true

                    if promptType ~= PromptType.VoiceChatSuspendedTemporaryB then
                        v3 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                            and promptType == PromptType.VoiceChatSuspendedTemporaryBV2
                    end
                end
            end
        end

        if v3 and not v1 and not v2 then
            if a1.props.Analytics then
                a1.props.Analytics:reportBanMessageEvent("Acknowledged")
            end

            if a1.props.VoiceChatServiceManager then
                a1.props.VoiceChatServiceManager:reportBanMessage("Acknowledged")
            end
        end
    end

    function a1.checkInputStateForClosePrompt(a1_2, a2, a3) -- Line: 690; upvalues: a1 (val)
        if a2 == Enum.UserInputState.Begin then
            a1.closeVoiceBanPrompt()
        end
    end

    function a1.handlePrimayActivated() -- Line: 696; upvalues: a1 (val)
        a1.closeVoiceBanPrompt()

        if a1.props.onPrimaryActivated then
            a1.props.onPrimaryActivated()
        end
    end

    function a1.handleSecondaryActivated() -- Line: 703; upvalues: a1 (val)
        a1.closeVoiceBanPrompt()

        if a1.props.onSecondaryActivated then
            a1.props.onSecondaryActivated()
        end
    end
end

function v4.render(a1)
    -- Line: 711
    -- upvalues: GetFFlagEnableVoicePromptReasonText (val), PromptType (val)
    -- upvalues: GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val), VoiceNudgeUseNewDACopy (val)
    -- upvalues: GetFFlagShowDevicePermissionsModal (val), GetTextSize (val)
    -- upvalues: FFlagVoiceChatBanDurationUseServerTime (val), u772 (val), u788 (val), u806 (val), u768 (val)
    -- upvalues: GetFFlagSupportGamepadNavInVoiceModals (val), u224 (val), Roact (val), u797 (val), u780 (val)
    -- upvalues: u776 (val), u270 (val), u265 (val), Button (val), ButtonType (val), UIBlox (val), Assets (val)
    -- upvalues: u815 (val), u784 (val), DevicePermissionsModal (val), u283 (val), u497 (val), UserInputService (val)
    -- upvalues: VoiceChatConsentModal (val), CoreGui (val), VoiceChatTooltip (val)
    -- upvalues: GetFIntVoiceToxicityToastDurationSeconds (val), GetFIntVoiceJoinM3ToastDurationSeconds (val)
    -- upvalues: GetFFlagEnableSeamlessVoiceDataConsentToast (val), Toast (val), ExternalEventConnection (val)
    local v1, v2, v3, v4, v5
    local errorText = GetFFlagEnableVoicePromptReasonText() and a1.props.errorText or nil
    local promptType = a1.state.promptType
    local v6 = true

    if promptType ~= PromptType.VoiceToxicityModal then
        v6 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
            and promptType == PromptType.VoiceToxicityModalV2
    end

    local v7 = true

    if a1.state.promptType ~= PromptType.VoiceToxicityToast then
        v7 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
            and a1.state.promptType == PromptType.VoiceToxicityToastV2
    end

    local v8 = a1.state.promptType == PromptType.VoiceChatSuspendedTemporaryB
    local v9 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
        and VoiceNudgeUseNewDACopy()
            and a1.state.promptType == PromptType.VoiceChatSuspendedTemporaryBV2
    local v10 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()

    if v10 then
        v10 = VoiceNudgeUseNewDACopy()

        if v10 then
            v10 = true

            if a1.state.promptType ~= PromptType.VoiceToxicityModalV2 then
                v10 = a1.state.promptType == PromptType.VoiceChatSuspendedTemporaryBV2
            end
        end
    end

    local promptType_2 = a1.state.promptType
    local v11 = true

    if promptType_2 ~= PromptType.VoiceConsentModalV1 then
        v11 = true

        if promptType_2 ~= PromptType.VoiceConsentModalV2 then
            v11 = promptType_2 == PromptType.VoiceConsentModalV3
        end
    end

    local v12 = GetFFlagShowDevicePermissionsModal()
        and a1.state.promptType == PromptType.DevicePermissionsModal
    local Y = Enum.AutomaticSize.Y
    local promptType_3 = a1.state.promptType
    local v13 = true

    if promptType_3 ~= PromptType.VoiceChatSuspendedPermanent then
        v13 = true

        if promptType_3 ~= PromptType.VoiceChatSuspendedTemporary then
            v13 = true

            if promptType_3 ~= PromptType.VoiceChatSuspendedTemporaryAvatarChat then
                v13 = true

                if promptType_3 ~= PromptType.VoiceChatSuspendedTemporaryB then
                    v13 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                        and promptType_3 == PromptType.VoiceChatSuspendedTemporaryBV2
                end
            end
        end
    end

    if not v13 then
        v13 = true

        if promptType_3 ~= PromptType.VoiceToxicityModal then
            v13 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                and promptType_3 == PromptType.VoiceToxicityModalV2
        end

        if not v13 then
            v13 = true

            if promptType_3 ~= PromptType.VoiceConsentModalV1 then
                v13 = true

                if promptType_3 ~= PromptType.VoiceConsentModalV2 then
                    v13 = promptType_3 == PromptType.VoiceConsentModalV3
                end
            end

            if not v13 then
                v13 = promptType_3 == PromptType.DevicePermissionsModal
            end
        end
    end

    if not v13 then
        if a1.state.promptType == PromptType.JoinVoiceSTUX then
            return (Roact.createElement(
                VoiceChatTooltip,
                {
                    titleText = u283[a1.state.promptType],
                    subtitleText = u497[a1.state.promptType],
                    promptStyle = a1.promptStyle,
                    showPrompt = a1.state.showPrompt,
                    onClose = function() -- Line: 1052; upvalues: a1 (val)
                        a1:setState({showPrompt = false})
                    end,
                    onMenuOpen = a1.hideOnMenuOpen,
                }
            ))
        end

        v13 = if not v7 then
            if a1.state.promptType ~= PromptType.JoinedVoiceToast then
                3
            else
                GetFIntVoiceJoinM3ToastDurationSeconds()
        else
            GetFIntVoiceToxicityToastDurationSeconds()
        local showPrompt = a1.state.showPrompt

        if a1.state.promptType == PromptType.VoiceDataConsentOptOutToast
            and GetFFlagEnableSeamlessVoiceDataConsentToast() then
            showPrompt = if not a1.props.showDataConsentToast then
                false
            else
                a1.props.showDataConsentToast
        end

        local createElement_27 = Roact.createElement
        v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
        v1[Roact.Change.AbsoluteSize] = a1.onScreenSizeChanged
        local v14 = {}
        v2 = false

        if a1.state.promptType ~= PromptType.None then
            v2 = Roact.createElement(
                Toast,
                {
                    duration = if not v7 then v13 else GetFIntVoiceToxicityToastDurationSeconds(),
                    toastContent = a1.state.toastContent,
                    show = showPrompt,
                }
            )
        end

        v14.Toast = v2
        local promptSignal = a1.props.promptSignal
            and Roact.createElement(
                ExternalEventConnection,
                {event = a1.props.promptSignal, callback = a1.promptSignalCallback}
            )
        v14.EventConnection = promptSignal

        return (createElement_27("Frame", v1, v14))
    end

    local toastTitle = a1.state.toastContent.toastTitle
    local Font_2 = a1.promptStyle.Font.Header1.Font
    v1 = 20
        + GetTextSize(
            toastTitle,
            a1.promptStyle.Font.Header1.RelativeSize * a1.promptStyle.Font.BaseSize,
            Font_2,
            Vector2.new(325, (1 / 0)),
            {addTemporaryPadding = false}
        ).Y
    local banEnd = if FFlagVoiceChatBanDurationUseServerTime then
        a1.state.banEnd
    else
        if v8 then
            a1.state.banEnd
        else
            if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                u772 .. a1.state.banEnd
            else
                if not v9 then u772 .. a1.state.banEnd else a1.state.banEnd
    v2 = if a1.state.banEnd == "" then
        a1.state.toastContent.toastSubtitle .. a1.state.banEnd
    else
        "<b>" .. banEnd .. "</b><br />" .. a1.state.toastContent.toastSubtitle
    local v15 = errorText or v2
    local Font_3 = a1.promptStyle.Font.Body.Font
    local v16 = a1.promptStyle.Font.Body.RelativeSize
        * a1.promptStyle.Font.BaseSize
    local v17 = 20
        + GetTextSize(
            v15,
            v16,
            Font_3,
            Vector2.new(325, (1 / 0)),
            {addTemporaryPadding = false}
        ).Y

    if v8 or v9 then
        v17 = v17 + 20
    end

    local v18 = 20
        + GetTextSize(
            if not v8 then if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then u768 else if not v9 then u768 else u806 else u788,
            v16,
            Font_3,
            Vector2.new(325, (1 / 0)),
            {addTemporaryPadding = false}
        ).Y
    local promptType_4 = a1.state.promptType
    local v19 = true

    if promptType_4 ~= PromptType.VoiceChatSuspendedTemporaryB then
        if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
            v19 = true

            if promptType_4 ~= PromptType.VoiceToxicityModal then
                v19 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                    and promptType_4 == PromptType.VoiceToxicityModalV2
            end
        else
            v19 = true

            if promptType_4 ~= PromptType.VoiceChatSuspendedTemporaryBV2 then
                v19 = true

                if promptType_4 ~= PromptType.VoiceToxicityModal then
                    v19 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                        and promptType_4 == PromptType.VoiceToxicityModalV2
                end
            end
        end
    end

    local Stop = if not GetFFlagSupportGamepadNavInVoiceModals() then
        nil
    else
        Enum.SelectionBehavior.Stop
    local v20 = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else true

    if not u224 then
        local createElement_3 = Roact.createElement
        v5 = {
            layoutOrder = 1,
            buttonType = ButtonType.PrimarySystem,
            size = UDim2.new(1, -5, 0, 48),
        }
        v5.text = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
            if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                if not v6 then u776 else u780
            else
                if not v6 then
                    if not v6 then u776 else u780
                else
                    if not VoiceNudgeUseNewDACopy() then
                        if not v6 then u776 else u780
                    else
                        if a1.state.promptType ~= PromptType.VoiceToxicityModalV2 then
                            if not v6 then u776 else u780
                        else
                            u797
        else
            if not VoiceNudgeUseNewDACopy() then
                if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                    if not v6 then u776 else u780
                else
                    if not v6 then
                        if not v6 then u776 else u780
                    else
                        if not VoiceNudgeUseNewDACopy() then
                            if not v6 then u776 else u780
                        else
                            if a1.state.promptType ~= PromptType.VoiceToxicityModalV2 then
                                if not v6 then u776 else u780
                            else
                                u797
            else
                if not v9 then
                    if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                        if not v6 then u776 else u780
                    else
                        if not v6 then
                            if not v6 then u776 else u780
                        else
                            if not VoiceNudgeUseNewDACopy() then
                                if not v6 then u776 else u780
                            else
                                if a1.state.promptType ~= PromptType.VoiceToxicityModalV2 then
                                    if not v6 then u776 else u780
                                else
                                    u797
                else
                    u797
        v5.onActivated = a1.handlePrimayActivated
        v5.Selectable = v20
        v4 = createElement_3(Button, v5)
    else
        local createElement = Roact.createElement
        v5 = {Size = UDim2.new(1, -5, 0, 48), LayoutOrder = 1}
        v5.Text = if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
            if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                if not v6 then u776 else u780
            else
                if not v6 then
                    if not v6 then u776 else u780
                else
                    if not VoiceNudgeUseNewDACopy() then
                        if not v6 then u776 else u780
                    else
                        if a1.state.promptType ~= PromptType.VoiceToxicityModalV2 then
                            if not v6 then u776 else u780
                        else
                            u797
        else
            if not VoiceNudgeUseNewDACopy() then
                if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                    if not v6 then u776 else u780
                else
                    if not v6 then
                        if not v6 then u776 else u780
                    else
                        if not VoiceNudgeUseNewDACopy() then
                            if not v6 then u776 else u780
                        else
                            if a1.state.promptType ~= PromptType.VoiceToxicityModalV2 then
                                if not v6 then u776 else u780
                            else
                                u797
            else
                if not v9 then
                    if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                        if not v6 then u776 else u780
                    else
                        if not v6 then
                            if not v6 then u776 else u780
                        else
                            if not VoiceNudgeUseNewDACopy() then
                                if not v6 then u776 else u780
                            else
                                if a1.state.promptType ~= PromptType.VoiceToxicityModalV2 then
                                    if not v6 then u776 else u780
                                else
                                    u797
                else
                    u797
        v5[Roact.Event.Activated] = a1.handlePrimayActivated

        v5[Roact.Event.MouseEnter] = function(a1) -- Line: 810; upvalues: u270 (upval)
            a1.BackgroundColor3 = u270
        end

        v5[Roact.Event.MouseLeave] = function(a1) -- Line: 813; upvalues: u265 (upval)
            a1.BackgroundColor3 = u265
        end

        v5.Selectable = v20
        v5.BackgroundColor3 = u265
        v5.BackgroundTransparency = 0
        v5.TextColor3 = Color3.fromRGB(0, 0, 0)
        v5.BorderSizePixel = 0
        v5.AutoButtonColor = false
        v5.Font = Enum.Font.BuilderSansBold
        v5.TextSize = 20
        v4 = createElement(
            "TextButton",
            v5,
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 8)}
                ),
            }
        )
    end

    local createElement_4 = Roact.createElement
    v5 = {DisplayOrder = 8, IgnoreGuiInset = true, OnTopOfCoreBlur = true}
    v5.Enabled = a1.state.showPrompt
    v5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local v21 = {
        Overlay = Roact.createElement(
            "TextButton",
            {
                AutoButtonColor = false,
                BorderSizePixel = 0,
                Text = "",
                BackgroundColor3 = a1.promptStyle.Theme.Overlay.Color,
                BackgroundTransparency = a1.promptStyle.Theme.Overlay.Transparency,
                Size = UDim2.new(1, 0, 1, 0),
            }
        ),
    }
    local createElement_6 = Roact.createElement
    local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
    local v22 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = Assets.Images.RoundedRect.Image,
        ImageColor3 = a1.promptStyle.Theme.BackgroundUIDefault.Color,
        ImageTransparency = a1.promptStyle.Theme.BackgroundUIDefault.Transparency,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        ScaleType = Assets.Images.RoundedRect.ScaleType,
        Size = UDim2.new(0, 365, 0, 55 + v1 + 1 + v17 + 14 + v18 + 36 + 40),
        AutomaticSize = Y,
        SliceCenter = Assets.Images.RoundedRect.SliceCenter,
        SelectionBehaviorDown = Stop,
        SelectionBehaviorLeft = Stop,
        SelectionBehaviorRight = Stop,
        SelectionBehaviorUp = Stop,
        SelectionGroup = v20,
    }
    v22.ref = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else a1.ref
    local v23 = {
        Padding = Roact.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 20),
                PaddingBottom = UDim.new(0, 20),
                PaddingLeft = UDim.new(0, 20),
                PaddingRight = UDim.new(0, 20),
            }
        ),
    }
    v23.Layout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    v23.Icon = Roact.createElement(
        UIBlox.Core.ImageSet.ImageSetLabel,
        {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = a1.state.toastContent.iconImage,
            Size = UDim2.new(0, 55, 0, 55),
        }
    )
    v23.TitleTextContainer = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, v1),
            AutomaticSize = Y,
        },
        {
            TitleText = Roact.createElement(
                UIBlox.App.Text.StyledTextLabel,
                {
                    fontStyle = a1.promptStyle.Font.Header1,
                    colorStyle = a1.promptStyle.Theme.SystemPrimaryDefault,
                    textXAlignment = Enum.TextXAlignment.Center,
                    size = UDim2.new(1, 0, 1, 0),
                    text = toastTitle,
                }
            ),
        }
    )
    v23.Divider = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = 3,
            BackgroundColor3 = a1.promptStyle.Theme.Divider.Color,
            BackgroundTransparency = a1.promptStyle.Theme.Divider.Transparency,
            Size = UDim2.new(0.8, 0, 0, 1),
        }
    )
    v23.DividerSpaceContainer = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 7)}
    )
    v23.BodyTextContainer = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 5, Size = UDim2.new(1, 0, 0, v17)},
        {
            BodyText = Roact.createElement(
                UIBlox.App.Text.StyledTextLabel,
                {
                    fontStyle = a1.promptStyle.Font.Body,
                    colorStyle = a1.promptStyle.Theme.TextDefault,
                    textXAlignment = Enum.TextXAlignment.Center,
                    size = UDim2.new(1, 0, 1, 0),
                    text = v15,
                }
            ),
        }
    )
    v23.TextSpaceContainer = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 6, Size = UDim2.new(1, 0, 0, 7)}
    )
    v23.SubBodyTextContainer = not v6
        and Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 7,
                Size = UDim2.new(1, 0, 0, v18),
                AutomaticSize = Y,
            },
            {
                BodyText = Roact.createElement(
                    UIBlox.App.Text.StyledTextLabel,
                    {
                        fontStyle = a1.promptStyle.Font.Body,
                        colorStyle = a1.promptStyle.Theme.TextDefault,
                        textXAlignment = Enum.TextXAlignment.Center,
                        size = UDim2.new(1, 0, 1, 0),
                        text = v3,
                    }
                ),
            }
        )
    v23.SpaceContainer2 = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 8, Size = UDim2.new(1, 0, 0, 10)}
    )
    local createElement_20 = Roact.createElement
    local v24 = {
        BackgroundTransparency = 1,
        LayoutOrder = 9,
        Size = UDim2.new(1, 0, 0, 36),
        AutomaticSize = Y,
    }
    local v25 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 20),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
        ConfirmButton = v4,
    }
    v25.SecondaryButton = v19
        and Roact.createElement(
            UIBlox.App.Button.LinkButton,
            {
                colorStyleDefault = "TextMuted",
                colorStyleHover = "TextMuted",
                layoutOrder = if not u224 then 1 else 2,
                size = UDim2.new(1, -5, 0, 36),
                text = if not v10 then u784 else u815,
                onActivated = a1.handleSecondaryActivated,
            }
        )
    v23.ButtonContainer = createElement_20("Frame", v24, v25)
    v21.DialogMainFrame = createElement_6(ImageSetLabel, v22, v23)
    local v26 = createElement_4("ScreenGui", v5, v21)

    if v12 then
        v26 = Roact.createElement(
            DevicePermissionsModal,
            {
                titleText = u283[a1.state.promptType],
                bodyText = u497[a1.state.promptType],
                handlePrimaryActivated = a1.handlePrimayActivated,
                handleSecondaryActivated = a1.handleSecondaryActivated,
                Analytics = a1.props.Analytics,
                promptStyle = a1.promptStyle,
                showPrompt = a1.state.showPrompt,
                settingsAppAvailable = a1.props.settingsAppAvailable,
                UserInputService = if a1.props.UserInputService == nil then
                    UserInputService
                else
                    a1.props.UserInputService,
                ref = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else a1.ref,
            }
        )
    end

    if v11 then
        v26 = Roact.createElement(
            VoiceChatConsentModal,
            {
                titleText = u283[a1.state.promptType],
                bodyText = u497[a1.state.promptType],
                handlePrimaryActivated = a1.handlePrimayActivated,
                handleSecondaryActivated = a1.handleSecondaryActivated,
                Analytics = a1.props.Analytics,
                showCheckbox = a1.props.showCheckbox,
                promptStyle = a1.promptStyle,
                showPrompt = a1.state.showPrompt,
                ref = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else a1.ref,
            }
        )
    end

    return (Roact.createElement(
        Roact.Portal,
        {target = CoreGui},
        {InGameMenuInformationalDialog = v26}
    ))
end

function v4.didUpdate(a1)
    -- Line: 1096
    -- upvalues: GetFFlagSupportGamepadNavInVoiceModals (val), Responsive (val), GuiService (val)
    if GetFFlagSupportGamepadNavInVoiceModals() then
        if a1.props.lastInput == Responsive.Input.Directional then
            local v1 = a1.ref:getValue()

            if a1.state.showPrompt and v1 then
                GuiService:Select(v1)
            end

            if not a1.state.showPrompt and v1 then
                GuiService.SelectedCoreObject = nil
            end
        elseif GuiService.SelectedCoreObject then
            GuiService.SelectedCoreObject = nil
        end
    end
end

function v4.willUnmount(a1) -- Line: 1128; upvalues: FFlagAgeCheckJoinIntentUnmutes (val)
    if FFlagAgeCheckJoinIntentUnmutes then
        a1.isUnmounting = true
    end
end

function v4.didMount(a1) -- Line: 1134; upvalues: ContextActionService (val)
    if a1.props.onReadyForSignal then
        a1.props.onReadyForSignal()
    end

    ContextActionService:BindCoreAction("CloseVoiceBanPrompt", a1.checkInputStateForClosePrompt, false, Enum.KeyCode.ButtonA)
    ContextActionService:BindCoreAction("CloseVoiceBanPrompt", a1.checkInputStateForClosePrompt, false, Enum.KeyCode.ButtonB)
end

local u1609 = InGameMenuPolicy.connect(function(a1, a2) -- Line: 1152
    return {
        showNewContent = a1.getGameInfoShowChatFeatures(),
        showCheckbox = a1.getDisplayCheckboxInVoiceConsent(),
        showDataConsentToast = if a1.getDisplayCheckboxInVoiceConsent() ~= nil then
            a1.getDisplayCheckboxInVoiceConsent()
        else
            false,
    }
end)(v4)

local function WrappedVoiceChatPromptFrame(a1)
    -- Line: 1162
    -- upvalues: useStyle (val), GetFFlagSupportGamepadNavInVoiceModals (val), useLastInput (val), Roact (val)
    -- upvalues: u1609 (ref), Cryo (val)
    return Roact.createElement(
        u1609,
        Cryo.Dictionary.join(
            a1,
            {
                appStyle = useStyle(),
                lastInput = if not GetFFlagSupportGamepadNavInVoiceModals() then
                    nil
                else
                    if not GetFFlagSupportGamepadNavInVoiceModals() then nil else useLastInput(),
            }
        )
    )
end

return function(a1)
    -- Line: 1173
    -- upvalues: renderWithCoreScriptsStyleProvider (val), Roact (val), WrappedVoiceChatPromptFrame (val)
    return renderWithCoreScriptsStyleProvider({Roact.createElement(WrappedVoiceChatPromptFrame, a1)})
end