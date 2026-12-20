-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.VoiceChatServiceManager
-- Decompile time: 170.70 ms

local v1 = game:GetService("CorePackages")
local Players = game:GetService("Players")
local VoiceChatService = game:GetService("VoiceChatService")
local Workspace = game:GetService("Workspace")
local LocalizationService = game:GetService("LocalizationService")
local Promise = require(v1.Packages.Promise)
local Roact = require(v1.Packages.Roact)
local v2 = require(v1.Packages.LuauPolyfill)
local PermissionsProtocol = require(v1.Workspace.Packages.PermissionsProtocol).PermissionsProtocol
local CoreGui = game:GetService("CoreGui")
local v3 = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local v4 = CoreGui:WaitForChild("RobloxGui")
local v5 = game:GetService("NotificationService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local AppStorageService = game:GetService("AppStorageService")
local v6 = require(v1.Workspace.Packages.SocialUpsell)
local default = require(v1.Workspace.Packages.LoggingProtocol).default
local u98 = (require(v1.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local AppUserLayers = require(v1.Workspace.Packages.ExperimentLayers).AppUserLayers
local IXPServiceWrapper = require(v1.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local VoiceChatCore = require(v1.Workspace.Packages.VoiceChatCore)
local default_2 = require(v1.Workspace.Packages.VoiceChat).GlobalVoiceManager.default
local createVoiceRestrictionController = require(v1.Workspace.Packages.VoiceChat.createVoiceRestrictionController)
local createVoiceRestrictionController_DEPRECATED = require(v1.Workspace.Packages.VoiceChat.createVoiceRestrictionController_DEPRECATED)
local showLegacyVoiceRestriction = require(script.Parent.Helpers.showLegacyVoiceRestriction)
local showUFRVoiceRestriction = require(script.Parent.Helpers.showUFRVoiceRestriction)
local getActiveInterventionTimeoutEnd = require(script.Parent.Helpers.getActiveInterventionTimeoutEnd)
local getServerNow = require(script.Parent.Helpers.getServerNow)
local voiceInterventionReceivedSignal = require(v1.Workspace.Packages.InterventionShared).Signals.voiceInterventionReceivedSignal
local Constants = require(v1.Workspace.Packages.InterventionShared).Utils.Constants
local FFlagVoiceChatBanDurationUseServerTime = require(script.Parent.Flags.FFlagVoiceChatBanDurationUseServerTime)
local FFlagProactiveVoiceRestrictionsUFR = require(v1.Workspace.Packages.SharedFlags).FFlagProactiveVoiceRestrictionsUFR
local FFlagReactiveVoiceRestrictionsUFR = require(v1.Workspace.Packages.SharedFlags).FFlagReactiveVoiceRestrictionsUFR
local FFlagProactiveVoiceRestrictionsUFRIXPExposure = require(script.Parent.Flags.FFlagProactiveVoiceRestrictionsUFRIXPExposure)
local GetFFlagDisableConsentModalForExistingUsers = require(script.Parent.Flags.GetFFlagDisableConsentModalForExistingUsers)

require(script.Parent.Flags.GetFFlagOnlyEnableJoinVoiceInVoiceEnabledUniverses)

local GetFFlagEnableUniveralVoiceToasts = require(v4.Modules.Flags.GetFFlagEnableUniveralVoiceToasts)
local GetFFlagEnableVoicePromptReasonText = require(v4.Modules.Flags.GetFFlagEnableVoicePromptReasonText)
local GetFFlagAvatarChatServiceEnabled = require(v1.Workspace.Packages.SharedFlags).GetFFlagAvatarChatServiceEnabled
local GetFFlagVoiceChatServiceManagerUseAvatarChat = VoiceChatCore.Flags.GetFFlagVoiceChatServiceManagerUseAvatarChat
local GetFFlagNonVoiceFTUX = require(v1.Workspace.Packages.SharedFlags).GetFFlagNonVoiceFTUX
local FFlagAgeCheckJoinIntentUnmutes = require(v1.Workspace.Packages.SharedFlags).FFlagAgeCheckJoinIntentUnmutes
local GetFFlagJoinWithoutMicPermissions = require(v1.Workspace.Packages.SharedFlags).GetFFlagJoinWithoutMicPermissions
local GetFIntVoiceReverseNudgeUXDisplayTimeSeconds = require(v4.Modules.Flags.GetFIntVoiceReverseNudgeUXDisplayTimeSeconds)
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFFlagEnableSeamlessVoiceDataConsentToast = require(v4.Modules.Flags.GetFFlagEnableSeamlessVoiceDataConsentToast)
local GetFFlagSeamlessVoiceConsentToastPolicy = require(v1.Workspace.Packages.SharedFlags).GetFFlagSeamlessVoiceConsentToastPolicy
local GetFFlagEnableFtuxExitOnMuteToggle = VoiceChatCore.Flags.GetFFlagEnableFtuxExitOnMuteToggle
local GetFFlagMicConsumerRegistry = VoiceChatCore.Flags.GetFFlagMicConsumerRegistry
local GetFFlagEnableVoiceChatMuteForVideoCaptures = require(v1.Workspace.Packages.SharedFlags).GetFFlagEnableVoiceChatMuteForVideoCaptures
local GetFFlagEnableCrossExperienceVoiceCaptureMute = require(v1.Workspace.Packages.SharedFlags).GetFFlagEnableCrossExperienceVoiceCaptureMute
local GetFFlagExpChatUseVoiceParticipantsStore = require(v1.Workspace.Packages.SharedFlags).GetFFlagExpChatUseVoiceParticipantsStore
local u294 = require(v1.Workspace.Packages.SharedFlags).GetFFlagDebugShowAudioDeviceInputDebugger()
local GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 = require(script.Parent.Flags.GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2)
local VoiceNudgeUseNewDACopy = require(script.Parent.Helpers.VoiceNudgeUseNewDACopy)
local u312 = game:DefineFastFlag("DebugSkipVoicePermissionCheck", false)
local u318 = game:DefineFastFlag("DebugSimulateConnectDisconnect", false)
local u324 = game:DefineFastFlag("DebugSkipSeamlessVoiceAPICheck", false)
local u330 = game:DefineFastFlag("FixSTUXShowingIncorrectly", false)
local u336 = game:DefineFastInt("DebugConnectDisconnectInterval", 15)
local u342 = game:DefineFastFlag("DisablePermissionPromptDeeplink", false)
local u348 = game:DefineFastFlag("VoiceEndedCheckDisregardIdleState", false)
local u354 = game:DefineFastFlag("DisableLeaveToastInStudio", false)
local u360 = game:DefineFastFlag("EnableVerifiedCheckViaOverlay", false)
local GetFIntThrottleParticipantsUpdateMs = VoiceChatCore.Flags.GetFIntThrottleParticipantsUpdateMs
local u368 = game:DefineFastString("VoiceUIImprovementsIXPLayerName", "Voice.Exposure")
local u374 = game:DefineFastString("ThrottleParticipantsUpdateIXPLayerValue", "ThrottleParticipantsUpdate")
local u380 = game:DefineFastFlag("VoiceVolumeControlsGlobalVoiceVolumeSliderIxpExposure", false)
local u386 = game:DefineFastString("VoiceVolumeControlsGlobalVoiceVolumeSliderIxpLayer", "Voice.VolumeControls")
local u392 = game:DefineFastInt("SeamlessVoiceSTUXDisplayCount", 3)
local GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints = require(v1.Workspace.Packages.SharedFlags).GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints
local GetFFlagShowDevicePermissionsModal = require(v1.Workspace.Packages.SharedFlags).GetFFlagShowDevicePermissionsModal
local FFlagEnableRetryForLinkingProtocolFetch = require(v1.Workspace.Packages.SharedFlags).FFlagEnableRetryForLinkingProtocolFetch
local u416 = game:DefineFastFlag("ShowJoinVoiceWhenDisconnectedV3", false)
local u422 = game:DefineFastFlag("EnableVoiceRewarmReArmV2", false)
local FFlagVoiceRewarmGrafanaMetrics = require(script.Parent.Flags.FFlagVoiceRewarmGrafanaMetrics)
local u434 = game:DefineFastFlag("VoiceConnectDisconnectGrafanaMetrics", false)
local FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider = require(v4.Modules.Settings.Flags.FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider)
local FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast = require(script.Parent.Flags.FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast)
local FFlagVoiceRewarmTelemetry = require(v1.Workspace.Packages.SharedFlags).FFlagVoiceRewarmTelemetry
local u458 = game:DefineFastFlag("GuardVoiceInExpUpsellVariant", false)
local u464 = game:DefineFastFlag("AlwaysSetJoinVoiceButtonContext", false)
local GetFFlagIntegratePhoneUpsellJoinVoice = require(v1.Workspace.Packages.SharedFlags).GetFFlagIntegratePhoneUpsellJoinVoice
local GetFFlagInExperiencePhoneUpsellNewCopy = require(v1.Workspace.Packages.SharedFlags).GetFFlagInExperiencePhoneUpsellNewCopy
local GetFFlagCheckUniversePlaceBeforeSuspending = require(v1.Workspace.Packages.SharedFlags).GetFFlagCheckUniversePlaceBeforeSuspending
local FIntLinkingProtocolFetchRetries = require(v1.Workspace.Packages.SharedFlags).FIntLinkingProtocolFetchRetries
local FIntLinkingProtocolFetchTimeoutMS = require(v1.Workspace.Packages.SharedFlags).FIntLinkingProtocolFetchTimeoutMS
local v7 = require(v1.Workspace.Packages.VoiceChat)
local v8 = v7.Constants
local PostRecordUserSeenGeneralModal = v7.AgeVerificationOverlay.PostRecordUserSeenGeneralModal
local Constants_2 = require(v4.Modules.VoiceChat.Constants)
local VoiceChatPrompt = require(v4.Modules.VoiceChatPrompt.Components.VoiceChatPrompt)
local AudioDeviceInputDebugger = require(v4.Modules.VoiceChat.Components.AudioDeviceInputDebugger)
local PromptType = require(v4.Modules.VoiceChatPrompt.PromptType)
local GetUserSettings = v7.GetUserSettings
local GetInformedOfBan = v7.GetInformedOfBan
local PostInformedOfBan = v7.PostInformedOfBan
local getCamMicPermissions = require(v4.Modules.Settings.getCamMicPermissions)
local BAN_REASON = Constants_2.BAN_REASON
local SeamlessVoiceStatus = require(v4.Modules.Settings.Enum.SeamlessVoiceStatus)
local UniversalAppPolicy = require(v1.Workspace.Packages.UniversalAppPolicy)
local GetFFlagVoiceChatClientRewriteMasterLua = require(v1.Workspace.Packages.SharedFlags).GetFFlagVoiceChatClientRewriteMasterLua
local Analytics = VoiceChatCore.Analytics
local HttpService = game:GetService("HttpService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local v9 = require(v1.Workspace.Packages.BlockingUtility)
local MicrophoneDevicePermissionsLogging = require(v4.Modules.Settings.Resources.MicrophoneDevicePermissionsLogging)
local v10 = if not GetFFlagAvatarChatServiceEnabled() then nil else game:GetService("AvatarChatService")
local v11 = if not GetFFlagEnableVoiceChatMuteForVideoCaptures() then
    nil
else
    game:GetService("CaptureService")
local ExpChat = require(v1.Workspace.Packages.ExpChat)
local default_3 = require(v1.Workspace.Packages.LinkingProtocol).LinkingProtocol.default
local SettingsRoute = require(v1.Workspace.Packages.LinkingProtocol).Enums.SettingsRoute
local PhoneUpsellController = if not GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints() then
    nil
else
    require(v1.Workspace.Packages.PhoneUpsell).PhoneUpsellController
local PostPhoneUpsellDisplayed = if not GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints() then
    nil
else
    require(v1.Workspace.Packages.PhoneUpsell).Http.Requests.PostPhoneUpsellDisplayed
local v12 = VoiceChatCore.CoreVoiceManager
local Constants_3 = VoiceChatCore.Constants
local getOverlayStore = v6.Overlay.getOverlayStore
local OverlayTypes = v6.Overlay.OverlayTypes
local SocialUpsellType = v6.Enum.SocialUpsellType
local Enum_2 = v6.Analytics.Enum
local v13 = require(v1.Workspace.Packages.SocialExperiments)
local FFlagTestDeviceForFAEUpsell = v13.FFlagTestDeviceForFAEUpsell
local deviceMeetsRequirementsForFAE = v13.deviceMeetsRequirementsForFAE
local EngineFeature_2 = game:GetEngineFeature("EnableMutedByLocalUser")
local FFlagEnablePartyVoiceChangersInLua = require(v1.Workspace.Packages.SharedFlags).FFlagEnablePartyVoiceChangersInLua
local VoiceVolumeControlsEligibility = VoiceChatCore.VoiceVolumeControlsEligibility
local VOICE_STATE = v8.VOICE_STATE
local VOICE_CHAT_DEVICE_TYPE = v8.VOICE_CHAT_DEVICE_TYPE
local VOICE_CHAT_AVAILABILITY = v8.VOICE_CHAT_AVAILABILITY
local MIN_VOICE_CHAT_API_VERSION = v8.MIN_VOICE_CHAT_API_VERSION
local WATCHED_MESSAGE_TYPES = v8.WATCHED_MESSAGE_TYPES
local PERMISSION_STATE = v8.PERMISSION_STATE
local VOICE_JOIN_PROGRESS = Constants_3.VOICE_JOIN_PROGRESS
local u686 = {
    available = nil,
    version = nil,
    participants = nil,
    recentUsersInteractionData = nil,
    permissionPromise = nil,
    canUseServicePromise = nil,
    localMuted = nil,
    isTalking = false,
    previousGroupId = nil,
    previousMutedState = nil,
    pendingDisconnectReason = nil,
    userEligible = false,
    HttpRbxApiService = HttpRbxApiService,
    NotificationService = v5,
    runService = v3,
    PermissionsService = PermissionsProtocol.default,
    communicationPermissionsResult = nil,
    VoiceJoinProgress = VOICE_JOIN_PROGRESS.Idle,
}
u686.VoiceJoinProgressChanged = Instance.new("BindableEvent")
u686.participantJoined = Instance.new("BindableEvent")
u686.participantLeft = Instance.new("BindableEvent")
u686.participantsUpdate = Instance.new("BindableEvent")
u686.muteChanged = Instance.new("BindableEvent")
u686.muteAllChanged = Instance.new("BindableEvent")
u686.attemptVoiceRejoin = Instance.new("BindableEvent")
u686.showVoiceUI = Instance.new("BindableEvent")
u686.hideVoiceUI = Instance.new("BindableEvent")
u686.ageCheckEndedWithoutVoice = if not FFlagAgeCheckJoinIntentUnmutes then
    nil
else
    Instance.new("BindableEvent")
u686.voiceUIVisible = false
u686.mutedNonFriends = Instance.new("BindableEvent")
u686.userAgencySelected = Instance.new("BindableEvent")
u686.sendMuteEvent = nil
u686.muteAll = false
u686.mutedPlayers = {}
u686.talkingChanged = Instance.new("BindableEvent")
u686.SignalREventTable = {}
u686.audioDevices = {}
u686.service = nil
u686.previousSessionId = nil
u686.voiceEnabled = false
u686.VOICE_STATE = VOICE_STATE
u686.permissionState = if not GetFFlagJoinWithoutMicPermissions() then nil else PERMISSION_STATE.IDLE
u686.isBanned = false
u686.bannedUntil = nil
u686.errorText = nil
u686.BlockStatusChanged = nil
u686.isInCall = false
u686.callMutedState = false
u686.banReason = nil
u686._mutedAnyone = false
u686.VOICE_CHAT_DEVICE_TYPE = VOICE_CHAT_DEVICE_TYPE
u686.getPermissionsFunction = getCamMicPermissions
u686.AvatarChatService = v10
u686.inExpUpsellEntrypoint = nil
u686.seamlessVoiceStatus = nil
u686.isShowingFTUX = false
u686.hideFTUXSignal = Instance.new("BindableEvent")
u686.settingsAppAvailable = nil
u686.hasLeftFTUX = false
u686.deniedMicPermissions = nil
u686.isInitialJoin = false
u686.joinVoiceButtonContext = nil
u686.hasReportedRewarmShown = false
u686.pendingConnectionSource = nil
u686.joinVoiceButtonConsequence = nil
u686.CaptureService = v11
local u866 = v2.Set.new({
    "available",
    "participants",
    "recentUsersInteractionData",
    "permissionPromise",
    "canUseServicePromise",
    "localMuted",
    "isTalking",
    "previousGroupId",
    "previousMutedState",
    "userEligible",
    "sendMuteEvent",
    "mutedPlayers",
    "SignalREventTable",
    "audioDevices",
    "service",
    "previousSessionId",
    "voiceEnabled",
    "permissionState",
    "BlockStatusChanged",
    "isInCall",
    "callMutedState",
    "attemptVoiceRejoin",
    "VoiceJoinProgressChanged",
    "participantJoined",
    "participantLeft",
    "participantsUpdate",
    "muteChanged",
    "audioDeviceInputAdded",
    "talkingChanged",
    "canUseServiceResult",
})

u866:add("_mutedAnyone")
u866:add("muteAllChanged")

local u875 = {}
local u876 = {}
u876[Constants_2.IN_EXP_UPSELL_VARIANT.VARIANT1] = PromptType.VoiceConsentModalV1
u876[Constants_2.IN_EXP_UPSELL_VARIANT.VARIANT2] = PromptType.VoiceConsentModalV2
u876[Constants_2.IN_EXP_UPSELL_VARIANT.VARIANT3] = PromptType.VoiceConsentModalV3

function getIconSrc(a1, a2) -- Line: 375
    return "rbxasset://textures/ui/VoiceChat/" .. (a2 and a2 .. "/" or "") .. a1 .. ".png"
end

function getIcon(a1, a2, a3) -- Line: 380; upvalues: VOICE_STATE (val)
    if a1 == VOICE_STATE.MUTED then
        return getIconSrc("Muted", a3)
    end

    if a1 == VOICE_STATE.CONNECTING then
        return getIconSrc("Connecting", a3)
    end

    if a1 == VOICE_STATE.INACTIVE then
        return getIconSrc("Blank", a3)
    end

    if a1 ~= VOICE_STATE.TALKING then
        return getIconSrc("Error", a3)
    end

    local v1 = math.floor(0.5 + 5 * (a2 or math.random())) * 20

    return a2 and getIconSrc("Unmuted" .. tostring(v1), a3) or getIconSrc("Blank", a3)
end

u686.__index = u686

function u686.__index(a1, a2) -- Line: 398; upvalues: u866 (val), u686 (val)
    if u866:has(a2) then
        return a1.coreVoiceManager[a2]
    end

    return (rawget(u686, a2))
end

function u686.__newindex(a1, a2, a3) -- Line: 405; upvalues: u866 (val), u686 (val)
    if u866:has(a2) then
        a1.coreVoiceManager[a2] = a3
        return
    end

    rawset(u686, a2, a3)
end

local function v14(a1, a2) -- Line: 413
    return function(...) -- Line: 414; upvalues: a1 (val), a2 (val)
        return a1[a2](a1, ...)
    end
end

local function v15(a1, a2) -- Line: 419; types: a1: table, a2: number?
    for i, j in a1 do
        if j == a2 then
            return i
        end
    end

    return nil
end

function u686.new(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 428
    -- upvalues: Analytics (val), getCamMicPermissions (val), u686 (val), FFlagProactiveVoiceRestrictionsUFR (val)
    -- upvalues: FFlagReactiveVoiceRestrictionsUFR (val), createVoiceRestrictionController (val)
    -- upvalues: createVoiceRestrictionController_DEPRECATED (val), GetUserSettings (val), GetInformedOfBan (val)
    -- upvalues: showLegacyVoiceRestriction (val), showUFRVoiceRestriction (val), getServerNow (val)
    -- upvalues: voiceInterventionReceivedSignal (val), WATCHED_MESSAGE_TYPES (val)
    -- upvalues: GetFIntThrottleParticipantsUpdateMs (val), IXPServiceWrapper (val), u368 (val), u374 (val)
    -- upvalues: GetFFlagExpChatUseVoiceParticipantsStore (val), ExpChat (val), GetFFlagEnableUniveralVoiceToasts (val)
    -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (val)
    -- upvalues: FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (val), u312 (val)
    -- upvalues: GetFFlagMicConsumerRegistry (val), FFlagAgeCheckJoinIntentUnmutes (val), u294 (val)
    -- upvalues: FFlagEnablePartyVoiceChangersInLua (val), MicrophoneDevicePermissionsLogging (val), u380 (val)
    -- upvalues: VoiceVolumeControlsEligibility (val), u386 (val), u416 (val), u422 (val), VOICE_JOIN_PROGRESS (val)
    -- upvalues: Constants_2 (val), u434 (val), u354 (val), PromptType (val), u318 (val), u98 (val)
    -- upvalues: AppStorageService (val), FFlagProactiveVoiceRestrictionsUFRIXPExposure (val), AppUserLayers (val)
    -- upvalues: GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val), VoiceNudgeUseNewDACopy (val)
    -- upvalues: GetFFlagShowDevicePermissionsModal (val), GetFFlagEnableSeamlessVoiceDataConsentToast (val)
    -- upvalues: GetFFlagNonVoiceFTUX (val), GetFFlagEnableVoiceChatMuteForVideoCaptures (val)
    -- upvalues: GetFFlagEnableCrossExperienceVoiceCaptureMute (val), default_2 (val)
    local v1 = {
        _mutedAnyone = false,
        voiceConnectEventReportedForActiveSession = false,
        service = a2,
        HttpRbxApiService = a3,
        NotificationService = a7,
        PermissionsService = a4,
        BlockStatusChanged = a5,
        Analytics = Analytics.new(a6),
        getPermissionsFunction = if not a8 then getCamMicPermissions else a8,
        AvatarChatService = a9,
        SequenceNumbers = {},
        SignalREventTable = {},
        coreVoiceManager = a1,
        CaptureService = a10,
    }
    local u26 = setmetatable(v1, u686)

    if FFlagProactiveVoiceRestrictionsUFR then
        local v2 = (if not FFlagReactiveVoiceRestrictionsUFR then createVoiceRestrictionController_DEPRECATED else createVoiceRestrictionController)({
            getSettings = function() -- Line: 464; upvalues: GetUserSettings (upval), u26 (val)
                local v1 = GetUserSettings
                local u1 = u26
                local u2 = "GetRequest"

                return v1(function(...) -- Line: 414; upvalues: u1 (val), u2 (val)
                    return u1[u2](u1, ...)
                end)
                    or nil
            end,
            getInformedOfBan = function() -- Line: 467; upvalues: GetInformedOfBan (upval), u26 (val)
                local v1 = GetInformedOfBan
                local u1 = u26
                local u2 = "GetRequest"
                v1 = v1(function(...) -- Line: 414; upvalues: u1 (val), u2 (val)
                    return u1[u2](u1, ...)
                end)

                if v1 then
                    return v1.informedOfBan
                end

                return nil
            end,
            showLegacyRestriction = function(a1, a2, a3) -- Line: 471; upvalues: u26 (val), showLegacyVoiceRestriction (upval)
                u26.bannedUntil = a1.bannedUntil
                u26.banReason = a1.banReason

                showLegacyVoiceRestriction({manager = u26, settings = a1, trigger = a2, isCurrent = a3})
            end,
            onError = function(a1) -- Line: 481; upvalues: u26 (val), Analytics (upval)
                u26:_reportJoinFailed(a1, Analytics.ERROR)
            end,
            showUFRRestriction = function(a1, a2, a3) -- Line: 484; upvalues: showUFRVoiceRestriction (upval), u26 (val)
                showUFRVoiceRestriction({manager = u26, settings = a1, onAcknowledgementSuccess = a3})
            end,
            getNow = if not FFlagReactiveVoiceRestrictionsUFR then nil else getServerNow,
        })
        rawset(u26, "voiceRestrictionController", v2)
    end

    if FFlagProactiveVoiceRestrictionsUFR and FFlagReactiveVoiceRestrictionsUFR then
        local v3 = voiceInterventionReceivedSignal:connect(function(a1) -- Line: 499; upvalues: u26 (val)
            u26:_onUFRInterventionReceived(a1)
        end)
        rawset(u26, "voiceInterventionConnection", v3)
    end

    for i, j in WATCHED_MESSAGE_TYPES do
        u26.SignalREventTable[j] = (Instance.new("BindableEvent"))
    end

    u26.shouldThrottleParticipantUpdate = false
    u26.participantsStateThrottleTime = 0
    u26.lastParticipantsStateUpdate = 0
    u26.lastStateUpdateCounter = 0
    u26.reverseNudgeToxicUserRemovalCallbacks = {}

    if 0 < GetFIntThrottleParticipantsUpdateMs() then
        u26.participantsStateThrottleTime = GetFIntThrottleParticipantsUpdateMs() / 1000
        local success, err = pcall(function() -- Line: 517; upvalues: IXPServiceWrapper (upval), u368 (upval)
            return IXPServiceWrapper:GetLayerData(u368)
        end)

        if success and err and err[u374] then
            u26.shouldThrottleParticipantUpdate = true
        end
    end

    u26.MuteStatusIcons = {
        MicOn = u26:GetIcon("Unmuted0", "SpeakerLight"),
        MicOff = u26:GetIcon("Muted", "SpeakerLight"),
        MicDisabled = u26:GetIcon("Muted", "SpeakerLight"),
        Loading = u26:GetIcon("Connecting", "SpeakerLight"),
        Error = u26:GetIcon("Error", "SpeakerLight"),
    }
    u26.PlayerMuteStatusIcons = {
        MicOn = u26:GetIcon("Unmuted0", "MicLight"),
        MicOff = u26:GetIcon("Muted", "MicLight"),
        MicDisabled = u26:GetIcon("Muted", "MicLight"),
        Loading = u26:GetIcon("Connecting", "MicLight"),
        Error = u26:GetIcon("Error", "MicLight"),
    }
    local u148 = false
    local u154 = u26.attemptVoiceRejoin.Event:Connect(function() -- Line: 543; upvalues: u148 (ref)
        u148 = true
    end)
    local u162 = if not GetFFlagExpChatUseVoiceParticipantsStore() then
        nil
    else
        ExpChat.Stores.GetVoiceStore(false)

    u26.coreVoiceManager:subscribe(
        "GetPermissions",
        function(a1, a2, a3, a4) -- Line: 550; upvalues: u26 (val)
            local inExpUpsellEntrypoint = "VoiceChatServiceManager.requestMicPermission"

            if u26.inExpUpsellEntrypoint ~= nil then
                inExpUpsellEntrypoint = u26.inExpUpsellEntrypoint
            end

            u26.getPermissionsFunction(a1, a2, a3, inExpUpsellEntrypoint, a4)
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnVoiceParticipantRemoved",
        function(a1)
            -- Line: 557
            -- upvalues: GetFFlagExpChatUseVoiceParticipantsStore (upval), u162 (val), ExpChat (upval)
            if GetFFlagExpChatUseVoiceParticipantsStore() then
                u162.handleVoiceParticipantRemoved(a1)
                return
            end

            if ExpChat.Events.VoiceParticipantRemoved then
                ExpChat.Events.VoiceParticipantRemoved((tostring(a1)))
            end
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnVoiceParticipantAdded",
        function(a1)
            -- Line: 564
            -- upvalues: GetFFlagExpChatUseVoiceParticipantsStore (upval), u162 (val), ExpChat (upval)
            if GetFFlagExpChatUseVoiceParticipantsStore() then
                u162.handleVoiceParticipantAdded(a1)
                return
            end

            if ExpChat.Events.VoiceParticipantAdded then
                ExpChat.Events.VoiceParticipantAdded((tostring(a1)))
            end
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnVoiceParticipantToggleMuted",
        function(a1, a2) -- Line: 571; upvalues: ExpChat (upval)
            if ExpChat.Events.VoiceParticipantToggleMuted then
                ExpChat.Events.VoiceParticipantToggleMuted(tostring(a1), a2)
            end
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnUserAndPlaceCanUseVoiceResolved",
        function(a1, a2) -- Line: 576; upvalues: u26 (val)
            u26:_onUserAndPlaceCanUseVoiceResolved(a1, a2)
        end
    )

    if FFlagReactiveVoiceRestrictionsUFR then
        u26.coreVoiceManager:subscribe(
            "OnJoinAgeVerificationOverlayFetched",
            function(a1) -- Line: 580; upvalues: u26 (val)
                u26:_onJoinAgeVerificationOverlayFetched(a1)
            end
        )
    end

    u26.coreVoiceManager:subscribe(
        "OnRequestMicPermissionResolved",
        function()
            -- Line: 584
            -- upvalues: GetFFlagEnableUniveralVoiceToasts (upval)
            -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (upval)
            -- upvalues: FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (upval), u26 (val)
            if not GetFFlagEnableUniveralVoiceToasts() then
                return
            end

            if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
                and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
                return (u26:CheckAndShowNotAudiblePrompt()):andThen(function() -- Line: 587; upvalues: u26 (upval)
                    return u26:ShowNotAudiblePromptVoiceChatVolume()
                end)
            end

            return u26:CheckAndShowNotAudiblePrompt()
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnRequestMicPermissionRejected",
        function() -- Line: 595; upvalues: u26 (val), GetFFlagEnableUniveralVoiceToasts (upval), u312 (upval)
            if u26:IsSeamlessVoice() then
                u26.deniedMicPermissions = true
            end

            if GetFFlagEnableUniveralVoiceToasts() and not u312 then
                return u26:CheckAndShowPermissionPrompt()
            end
        end
    )

    if GetFFlagMicConsumerRegistry() then
        u26.coreVoiceManager:subscribe(
            "OnMicPermissionDeniedToast",
            function() -- Line: 606; upvalues: u26 (val)
                u26:showPrompt("MicPermissionDenied")
            end
        )

        u26.coreVoiceManager:subscribe(
            "OnMicFirstUnmutePrivacy",
            function() -- Line: 610; upvalues: u26 (val)
                u26:showPrompt("MicFirstUnmutePrivacy")
            end
        )
    end

    if FFlagAgeCheckJoinIntentUnmutes then
        u26.coreVoiceManager:subscribe(
            "OnAgeCheckCompletedWithoutVoice",
            function() -- Line: 616; upvalues: u26 (val)
                u26:_applyJoinIntentWithoutVoice()
            end
        )
    end

    if u294 then
        u26.coreVoiceManager:subscribe(
            "OnDevicePlayerChanged",
            function() -- Line: 622; upvalues: u26 (val)
                u26:UpdateAudioDeviceInputDebugger()
            end
        )

        u26.coreVoiceManager:subscribe(
            "OnDeviceActiveChanged",
            function() -- Line: 625; upvalues: u26 (val)
                u26:UpdateAudioDeviceInputDebugger()
            end
        )

        u26.coreVoiceManager:subscribe(
            "OnDeviceMuteChanged",
            function() -- Line: 628; upvalues: u26 (val)
                u26:UpdateAudioDeviceInputDebugger()
            end
        )

        if FFlagEnablePartyVoiceChangersInLua then
            u26.coreVoiceManager:subscribe(
                "OnVoiceChangerChanged",
                function() -- Line: 632; upvalues: u26 (val)
                    u26:UpdateAudioDeviceInputDebugger()
                end
            )
        end

        u26.coreVoiceManager:subscribe(
            "OnPlayerMuted",
            function() -- Line: 636; upvalues: u26 (val)
                u26:UpdateAudioDeviceInputDebugger()
            end
        )

        u26.coreVoiceManager:subscribe(
            "OnAudioDeviceInputAdded",
            function() -- Line: 639; upvalues: u26 (val)
                u26:UpdateAudioDeviceInputDebugger()
            end
        )

        u26.coreVoiceManager:subscribe(
            "OnAudioDeviceInputRemoved",
            function() -- Line: 642; upvalues: u26 (val)
                u26:UpdateAudioDeviceInputDebugger()
            end
        )

        u26.coreVoiceManager:subscribe(
            "OnDeviceMutedByLocalUserChanged",
            function() -- Line: 645; upvalues: u26 (val)
                u26:UpdateAudioDeviceInputDebugger()
            end
        )
    end

    u26.coreVoiceManager:subscribe(
        "OnStateChanged",
        function(a1, a2)
            -- Line: 649
            -- upvalues: MicrophoneDevicePermissionsLogging (upval), u26 (val), u380 (upval)
            -- upvalues: VoiceVolumeControlsEligibility (upval), IXPServiceWrapper (upval), u386 (upval), u416 (upval)
            -- upvalues: u422 (upval), VOICE_JOIN_PROGRESS (upval), Constants_2 (upval), u434 (upval), u148 (ref)
            -- upvalues: u154 (val), FFlagProactiveVoiceRestrictionsUFR (upval), u354 (upval), PromptType (upval)
            local Analytics_2, ConnectDisconnectAnalyticsData_2, pendingDisconnectReason, v1
            MicrophoneDevicePermissionsLogging:setClientSessionId((u26.coreVoiceManager:GetSessionId()))

            if a2 == Enum.VoiceChatState.Ended or a2 == Enum.VoiceChatState.Failed then
                u26.voiceConnectEventReportedForActiveSession = false
            end

            if a2 == Enum.VoiceChatState.Joined
                and u380
                and VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, game:GetService("VoiceChatService").UseNewAudioApi) then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u386)
            end

            if u416 and u422 and a2 == Enum.VoiceChatState.Joined and u26:ShouldRewarmUser() then
                u26:ConsumeVoiceRewarm()
            end

            if a2 == Enum.VoiceChatState.Joined
                and (u26:GetVoiceJoinProgress()) == VOICE_JOIN_PROGRESS.Idle
                and not u26.voiceConnectEventReportedForActiveSession then
                local ConnectDisconnectAnalyticsData = u26:GetConnectDisconnectAnalyticsData()
                ConnectDisconnectAnalyticsData.connectionSource = Constants_2.VOICE_CONNECTION_SOURCE.AUTO_CONNECT
                u26.pendingConnectionSource = nil

                u26.Analytics:reportConnectDisconnectEvents("voiceConnectEvent", ConnectDisconnectAnalyticsData)

                if u434 then
                    local Analytics

                    for i, j in Constants_2.VOICE_CONNECTION_SOURCE do
                        if j == ConnectDisconnectAnalyticsData.connectionSource then
                            u26.Analytics:reportVoiceConnected(i)

                            u26.voiceConnectEventReportedForActiveSession = true
                            u148 = false

                            u154:Disconnect()

                            v1 = a2 == Enum.VoiceChatState.Ended

                            if v1 then
                                ConnectDisconnectAnalyticsData_2 = u26:GetConnectDisconnectAnalyticsData()
                                pendingDisconnectReason = u26.pendingDisconnectReason
                                    or Constants_2.VOICE_DISCONNECT_REASON.SYSTEM
                                ConnectDisconnectAnalyticsData_2.disconnectReason = pendingDisconnectReason

                                u26.Analytics:reportConnectDisconnectEvents("voiceDisconnectReasonEvent", ConnectDisconnectAnalyticsData_2)

                                if u434 then
                                    for k, n in Constants_2.VOICE_DISCONNECT_REASON do
                                        if n == ConnectDisconnectAnalyticsData_2.disconnectReason then
                                            u26.Analytics:reportVoiceDisconnected(k)

                                            u26.pendingDisconnectReason = nil

                                            if v1 and u26.bannedUntil == nil then
                                                if FFlagProactiveVoiceRestrictionsUFR
                                                    and u26:GetVoiceRestrictionState(false) ~= "normal" then
                                                    return
                                                end

                                                if u354 and u26.runService:IsStudio() then
                                                    return
                                                end

                                                u26:showPrompt(PromptType.LeaveVoice)
                                            end

                                            return
                                        end
                                    end

                                    Analytics_2:reportVoiceDisconnected(nil)
                                end

                                u26.pendingDisconnectReason = nil
                            end

                            if v1 and u26.bannedUntil == nil then
                                if FFlagProactiveVoiceRestrictionsUFR
                                    and u26:GetVoiceRestrictionState(false) ~= "normal" then
                                    return
                                end

                                if u354 and u26.runService:IsStudio() then
                                    return
                                end

                                u26:showPrompt(PromptType.LeaveVoice)
                            end

                            return
                        end
                    end

                    Analytics:reportVoiceConnected(nil)
                end

                u26.voiceConnectEventReportedForActiveSession = true
                u148 = false

                u154:Disconnect()
            end

            v1 = a2 == Enum.VoiceChatState.Ended

            if v1 then
                ConnectDisconnectAnalyticsData_2 = u26:GetConnectDisconnectAnalyticsData()
                pendingDisconnectReason = u26.pendingDisconnectReason
                    or Constants_2.VOICE_DISCONNECT_REASON.SYSTEM
                ConnectDisconnectAnalyticsData_2.disconnectReason = pendingDisconnectReason

                u26.Analytics:reportConnectDisconnectEvents("voiceDisconnectReasonEvent", ConnectDisconnectAnalyticsData_2)

                if u434 then
                    for m, i5 in Constants_2.VOICE_DISCONNECT_REASON do
                        if i5 == ConnectDisconnectAnalyticsData_2.disconnectReason then
                            u26.Analytics:reportVoiceDisconnected(m)

                            u26.pendingDisconnectReason = nil

                            if v1 and u26.bannedUntil == nil then
                                if FFlagProactiveVoiceRestrictionsUFR
                                    and u26:GetVoiceRestrictionState(false) ~= "normal" then
                                    return
                                end

                                if u354 and u26.runService:IsStudio() then
                                    return
                                end

                                u26:showPrompt(PromptType.LeaveVoice)
                            end

                            return
                        end
                    end

                    Analytics_2:reportVoiceDisconnected(nil)
                end

                u26.pendingDisconnectReason = nil
            end

            if v1 and u26.bannedUntil == nil then
                if FFlagProactiveVoiceRestrictionsUFR and u26:GetVoiceRestrictionState(false) ~= "normal" then
                    return
                end

                if u354 and u26.runService:IsStudio() then
                    return
                end

                u26:showPrompt(PromptType.LeaveVoice)
            end
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnVoiceChatServiceInitialized",
        function()
            -- Line: 722
            -- upvalues: u26 (val), u318 (upval), u98 (upval), AppStorageService (upval), Constants_2 (upval)
            -- upvalues: PromptType (upval)
            u26:ShowVoiceUI()

            if u318 then
                u98:debug("Simulating join voice")
                u26:simulateVoiceConnectDisconnect()
            end

            if not u26.coreVoiceManager.initializedPostSuspension then
                local success, err = pcall(function()
                    -- Line: 730
                    -- upvalues: AppStorageService (upval), Constants_2 (upval)
                    return AppStorageService:GetItem(Constants_2.VOICE_WITH_TC_TOAST_KEY) == "true"
                end)

                if not (if not success then true else err) then
                    u26:showPrompt(PromptType.UpdateOnAutoJoinToast)

                    pcall(function() -- Line: 737; upvalues: AppStorageService (upval), Constants_2 (upval)
                        AppStorageService:SetItem(Constants_2.VOICE_WITH_TC_TOAST_KEY, "true")
                        AppStorageService:Flush()
                    end)
                end
            end
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnInitialJoinFailed",
        function() -- Line: 745; upvalues: u26 (val)
            u26:InitialJoinFailedPrompt()
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnPlayerModerated",
        function() -- Line: 748; upvalues: u26 (val), Constants_2 (upval)
            u26.pendingDisconnectReason = Constants_2.VOICE_DISCONNECT_REASON.MODERATED
            u26:ShowPlayerModeratedMessage()
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnRetryRequested",
        function() -- Line: 753; upvalues: u26 (val), PromptType (upval)
            u26:showPrompt(PromptType.Retry)
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnVoiceToxicityModal",
        function()
            -- Line: 756
            -- upvalues: u98 (upval), FFlagProactiveVoiceRestrictionsUFRIXPExposure (upval), IXPServiceWrapper (upval)
            -- upvalues: AppUserLayers (upval), FFlagProactiveVoiceRestrictionsUFR (upval)
            -- upvalues: showLegacyVoiceRestriction (upval), u26 (val)
            -- upvalues: GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (upval), VoiceNudgeUseNewDACopy (upval)
            -- upvalues: PromptType (upval)
            u98:debug("Showing Voice Toxicity Modal")

            if FFlagProactiveVoiceRestrictionsUFRIXPExposure then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.VoiceUserIDLayer)
            end

            if FFlagProactiveVoiceRestrictionsUFR then
                showLegacyVoiceRestriction({
                    trigger = "toxicityModal",
                    manager = u26,
                    isCurrent = function() -- Line: 767
                        return true
                    end,
                })
                return
            end

            if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and VoiceNudgeUseNewDACopy() then
                u26:showPrompt(PromptType.VoiceToxicityModalV2)
                return
            end

            u26:showPrompt(PromptType.VoiceToxicityModal)
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnVoiceToxicityToast",
        function()
            -- Line: 780
            -- upvalues: u98 (upval), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (upval)
            -- upvalues: VoiceNudgeUseNewDACopy (upval), u26 (val), PromptType (upval)
            u98:debug("Showing Voice Toxicity Toast")

            if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and VoiceNudgeUseNewDACopy() then
                u26:showPrompt(PromptType.VoiceToxicityToastV2)
                return
            end

            u26:showPrompt(PromptType.VoiceToxicityToast)
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnPermissionRequested",
        function() -- Line: 788; upvalues: GetFFlagShowDevicePermissionsModal (upval), u26 (val), PromptType (upval)
            if GetFFlagShowDevicePermissionsModal() then
                u26:showPrompt(PromptType.DevicePermissionsModal)
                return
            end

            u26:showPrompt(PromptType.Permission)
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnShowDataConsentToast",
        function() -- Line: 795; upvalues: GetFFlagEnableSeamlessVoiceDataConsentToast (upval), u26 (val)
            if GetFFlagEnableSeamlessVoiceDataConsentToast() then
                u26:showDataConsentToast()
            end
        end
    )

    u26.coreVoiceManager:subscribe(
        "OnVoiceReverseNudgeIconColorChange",
        function(a1) -- Line: 800; upvalues: u98 (upval), ExpChat (upval), u26 (val)
            u98:debug("Showing Reverse Nudge Icon Color Change")

            if ExpChat.Events.AddReverseNudgeToxicUser
                and ExpChat.Events.RemoveReverseNudgeToxicUser then
                u26:AddReverseNudgeToxicUser(a1.toxicUserId, ExpChat.Events.AddReverseNudgeToxicUser, ExpChat.Events.RemoveReverseNudgeToxicUser)
            end
        end
    )

    u26.coreVoiceManager.setVoiceUIVisibility.Event:Connect(function(a1)
        -- Line: 810
        -- upvalues: u26 (val)
        -- types: a1: boolean
        if a1 then
            u26:ShowVoiceUI()
            return
        end

        u26:HideVoiceUI()
    end)

    u26.coreVoiceManager:subscribe(
        "OnVoiceJoin",
        function()
            -- Line: 817
            -- upvalues: GetFFlagNonVoiceFTUX (upval), u26 (val), PromptType (upval)
            -- upvalues: FFlagAgeCheckJoinIntentUnmutes (upval), Constants_2 (upval)
            -- upvalues: GetFFlagEnableVoiceChatMuteForVideoCaptures (upval)
            -- upvalues: GetFFlagEnableCrossExperienceVoiceCaptureMute (upval), default_2 (upval), u148 (ref)
            -- upvalues: u434 (upval), u154 (val)
            if not GetFFlagNonVoiceFTUX() then
                if not u26:IsSeamlessVoice() then
                    u26:showPrompt(PromptType.VoiceConsentAcceptedToast)
                else
                    u26:showJoinVoicePrompt()
                    u26:SetVoiceConnectCookieValue(true)
                end
            elseif u26.hasLeftFTUX then
                u26.hasLeftFTUX = false
                u26:showJoinVoicePrompt()
                u26.Analytics:reportConnectDisconnectEvents("voiceConnectFtuxLeaveEvent", (u26:GetConnectDisconnectAnalyticsData()))
            elseif not u26:IsSeamlessVoice() then
                u26:showPrompt(PromptType.VoiceConsentAcceptedToast)
            else
                u26:showJoinVoicePrompt()
                u26:SetVoiceConnectCookieValue(true)
            end

            if FFlagAgeCheckJoinIntentUnmutes
                and u26.coreVoiceManager:ConsumeAgeCheckJoinIntent()
                and u26.inExpUpsellEntrypoint ~= Constants_2.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                local MicManager = u26:GetMicManager()

                if MicManager then
                    MicManager:SetMicActive(true)
                elseif u26.localMuted == true then
                    u26:ToggleMic()
                end
            end

            if GetFFlagEnableVoiceChatMuteForVideoCaptures() and u26.CaptureService:IsCapturingVideo() then
                if not GetFFlagEnableCrossExperienceVoiceCaptureMute() then
                    u26:MuteAll(true, "Capture")
                else
                    default_2:MuteAll("Capture")
                end

                u26:HideVoiceUI()
            end

            if u148 then
                local ConnectDisconnectAnalyticsData_2 = u26:GetConnectDisconnectAnalyticsData()
                ConnectDisconnectAnalyticsData_2.connectionSource = u26.pendingConnectionSource
                u26.pendingConnectionSource = nil

                u26.Analytics:reportConnectDisconnectEvents("voiceConnectEvent", ConnectDisconnectAnalyticsData_2)

                if u434 then
                    local Analytics_2

                    for i, j in Constants_2.VOICE_CONNECTION_SOURCE do
                        if j == ConnectDisconnectAnalyticsData_2.connectionSource then
                            u26.Analytics:reportVoiceConnected(i)

                            u26.voiceConnectEventReportedForActiveSession = true
                            u148 = false

                            u154:Disconnect()

                            return
                        end
                    end

                    Analytics_2:reportVoiceConnected(nil)
                end

                u26.voiceConnectEventReportedForActiveSession = true
                u148 = false

                u154:Disconnect()
            end
        end
    )

    return u26
end

local function v16(a1) -- Line: 875
    return "..." .. string.sub(tostring(a1), -4)
end

function u686:subscribe(a2, a3) -- Line: 879
    return self.coreVoiceManager:subscribe(a2, a3)
end

function u686:unsubscribe(a2, a3) -- Line: 883
    self.coreVoiceManager:unsubscribe(a2, a3)
end

function u686:_reportJoinFailed(a2, a3) -- Line: 887
    return self.coreVoiceManager:_reportJoinFailed(a2, a3)
end

function u686:_asyncInit() -- Line: 891
    return self.coreVoiceManager:_asyncInit()
end

function u686:asyncInit() -- Line: 895
    return self.coreVoiceManager:asyncInit()
end

function u686:CheckAudioInputExists() -- Line: 899
    return self.coreVoiceManager:CheckAudioInputExists()
end

function u686:getService() -- Line: 903
    return self.service
end

function u686:GetMicManager() -- Line: 907
    return self.coreVoiceManager and self.coreVoiceManager.micManager or nil
end

function u686:HasLocalVoiceDevice() -- Line: 911
    return self.coreVoiceManager:HasLocalVoiceDevice()
end

function u686.SubscribeToLocalAudioDeviceChanges(a1, a2) -- Line: 915; types: a1: table, a2: function
    a1.coreVoiceManager:subscribe("OnLocalAudioDeviceChanged", a2)
end

function u686:GetMutedAnyone() -- Line: 919
    return self.coreVoiceManager:GetMutedAnyone()
end

function u686:RecordGameSettingsOpened() -- Line: 923
    self.coreVoiceManager:RecordGameSettingsOpened()
end

function u686:ReportVoiceVolumeImpressionsIfNeeded() -- Line: 927
    self.coreVoiceManager:ReportVoiceVolumeImpressionsIfNeeded()
end

function u686:GetRequest(a2, a3) -- Line: 931
    return self.coreVoiceManager:GetRequest(a2, a3)
end

function u686.PostRequest(a1, a2, a3, a4) -- Line: 935; upvalues: HttpService (val)
    local success, err = pcall(function() -- Line: 936; upvalues: a1 (val), a2 (val), a4 (val), HttpService (upval)
        local v1 = a1.HttpRbxApiService:PostAsyncFullUrl(a2, a4, Enum.ThrottlingPriority.Default, Enum.HttpContentType.ApplicationJson, Enum.HttpRequestType.Players)
        return HttpService:JSONDecode(v1)
    end)
    return success and err
end

function u686:_GetShowAgeVerificationOverlay(a2) -- Line: 957
    return self.coreVoiceManager:_GetShowAgeVerificationOverlay(a2)
end

function u686.simulateVoiceConnectDisconnect(a1) -- Line: 961; upvalues: u336 (val), u98 (val)
    task.spawn(function() -- Line: 962; upvalues: u336 (upval), a1 (val), u98 (upval)
        while true do
            task.wait(u336)

            if not a1.voiceUIVisible then
                u98:debug("Showing Voice")
                a1:ShowVoiceUI()
            else
                u98:debug("Hiding Voice")
                a1:HideVoiceUI()
            end
        end
    end)
end

function u686:FetchAgeVerificationOverlay(a2) -- Line: 976
    return self.coreVoiceManager:FetchAgeVerificationOverlay(a2)
end

function u686:FetchPhoneVerificationUpsell(a2, a3, a4)
    -- Line: 980
    -- types: self: table, a2: string, a3: number?, a4: boolean?
    return self.coreVoiceManager:FetchPhoneVerificationUpsell(a2, a3, a4)
end

function u686.RecordUserSeenModal(a1, a2)
    -- Line: 988
    -- upvalues: PostRecordUserSeenGeneralModal (val)
    -- types: a1: table, a2: string
    local u3 = "PostRequest"
    return PostRecordUserSeenGeneralModal(
        function(...) -- Line: 414; upvalues: a1 (val), u3 (val)
            return a1[u3](a1, ...)
        end,
        a2
    )
end

function u686:checkAndUpdateSequence(a2, a3) -- Line: 992; types: self: table, a2: string, a3: number
    return self.coreVoiceManager:checkAndUpdateSequence(a2, a3)
end

function u686:onMissedSequence(a2) -- Line: 996
    return self.coreVoiceManager:onMissedSequence(a2)
end

function u686:watchSignalR() -- Line: 1000
    return self.coreVoiceManager:watchSignalR()
end

function u686:voicePermissionGranted(a2) -- Line: 1008
    return self.coreVoiceManager:voicePermissionGranted(a2)
end

function u686:GetSignalREvent(a2) -- Line: 1012
    return self.coreVoiceManager:GetSignalREvent(a2)
end

function u686:avatarChatUserAndPlaceSettingsValueOfClientFeatures(a2) -- Line: 1017
    return self.coreVoiceManager:avatarChatUserAndPlaceSettingsValueOfClientFeatures(a2)
end

function u686:resolveAvatarChatUserAndPlaceSettings() -- Line: 1021
    return self.coreVoiceManager:resolveAvatarChatUserAndPlaceSettings()
end

function u686:EnableVoice() -- Line: 1025
    return self.coreVoiceManager:EnableVoice()
end

function u686:_VoiceChatFirstTimeUX(a2)
    -- Line: 1029
    -- upvalues: Constants_2 (val), u98 (val), GetFFlagNonVoiceFTUX (val), ExpChat (val)
    -- upvalues: GetFFlagEnableFtuxExitOnMuteToggle (val), u392 (val), u330 (val), PromptType (val)
    -- types: self: table, a2: userdata
    local u2 = nil
    local u3 = nil

    if not pcall(function() -- Line: 1031; upvalues: a2 (val), Constants_2 (upval), u2 (ref), u3 (ref)
        local v1
        local Item = a2:GetItem(Constants_2.SEAMLESS_VOICE_FTUX_KEY)
        local Item_2 = a2:GetItem(Constants_2.SEAMLESS_VOICE_STUX_KEY)

        if Item == "true" then
            v1 = true
        else
            v1 = false
        end

        u2 = v1

        if Item_2 ~= nil then
            v1 = tonumber(Item_2)
        else
            v1 = 0
        end

        u3 = v1
    end) then
        u98:warning("Failed to read FTUX/STUX from AppStorage")
        return
    end

    u98:trace("hasShownFTUX: {}. STUXCount: {}", u2, u3)

    if not u2 then
        u98:debug("Showing FTUX")

        self.isShowingFTUX = true
        self.Analytics:reportConnectDisconnectEvents("voiceConnectFtuxJoinEvent", (self:GetConnectDisconnectAnalyticsData()))

        if not GetFFlagNonVoiceFTUX() then
            self:MuteAll(true, "FTUX")

            self.muteAllChanged.Event:Once(function() -- Line: 1057; upvalues: self (val), a2 (val)
                self:HideFTUX(a2)
                self.Analytics:reportConnectDisconnectEvents("voiceConnectFtuxLeaveEvent", (self:GetConnectDisconnectAnalyticsData()))
            end)

            self.talkingChanged.Event:Once(function() -- Line: 1064; upvalues: self (val), a2 (val)
                self:HideFTUX(a2)
            end)

            if GetFFlagEnableFtuxExitOnMuteToggle() then
                self.coreVoiceManager.onPlayerMuteToggled.Event:Once(function()
                    -- Line: 1068
                    -- upvalues: self (val), a2 (val)
                    self:HideFTUX(a2)
                end)
            end
        else
            ExpChat.Events.VoiceUIVisibilityChanged(true)
        end
    elseif u3 < u392 then
        if not u330 or self:GetVoiceConnectCookieValue() then
            u98:debug("Showing STUX")
            self:showPrompt(PromptType.JoinVoiceSTUX)

            pcall(function() -- Line: 1079; upvalues: a2 (val), Constants_2 (upval), u3 (ref)
                a2:SetItem(Constants_2.SEAMLESS_VOICE_STUX_KEY, (tostring(u3 + 1)))
                a2:Flush()
            end)
        end
    end
end

function u686.VoiceChatFirstTimeUX(a1, a2)
    -- Line: 1086
    -- upvalues: u330 (val), u98 (val), u324 (val), Constants_2 (val), GetFFlagNonVoiceFTUX (val)
    -- types: a1: table, a2: userdata
    if u330 and not a1:verifyUniverseAndPlaceCanUseVoice() then
        u98:debug("Universe/place is not voice enabled, do not run FTUX/STUX")
        return
    end

    if not u324 then
        local v1 = a1:FetchAgeVerificationOverlay()

        if type(v1) == "table"
            and v1.voiceSettings
            and v1.voiceSettings.seamlessVoiceStatus
                ~= Constants_2.SEAMLESS_VOICE_STATUS_ENABLED_NEW_USER then
            u98:debug("User not eligible for FTUX/STUX")
            return
        end
    end

    local function startFTUX() -- Line: 1106; upvalues: u98 (upval), a1 (val), a2 (val)
        u98:debug("Starting FTUX")
        a1:_VoiceChatFirstTimeUX(a2)
    end

    if not GetFFlagNonVoiceFTUX() then
        ((a1:asyncInit()):andThen(function() -- Line: 1114; upvalues: a1 (val), u98 (upval), a2 (val)
            local u0 = nil

            if a1.service.VoiceChatState
                and a1.service.VoiceChatState == Enum.VoiceChatState.Joined then
                u98:debug("Starting FTUX")
                a1:_VoiceChatFirstTimeUX(a2)
            end

            u0 = (a1.service.StateChanged:Connect(function(a1_2, a2_2)
                -- Line: 1122
                -- upvalues: u98 (upval), a1 (upval), a2 (upval), u0 (ref)
                if a2_2 == Enum.VoiceChatState.Joined then
                    u98:debug("Starting FTUX")
                    a1:_VoiceChatFirstTimeUX(a2)
                    u0:Disconnect()
                end
            end))
        end)):catch(function(a1) -- Line: 1129; upvalues: u98 (upval)
            u98:trace("Failed to start FTUX: {}", a1)
        end)
        return
    end

    u98:debug("Starting FTUX")
    a1:_VoiceChatFirstTimeUX(a2)
end

function u686:HideFTUX(a2)
    -- Line: 1135
    -- upvalues: Constants_2 (val), GetFFlagNonVoiceFTUX (val), PromptType (val)
    -- types: self: table, a2: userdata
    self.isShowingFTUX = false
    self.hideFTUXSignal:Fire()

    pcall(function() -- Line: 1138; upvalues: a2 (val), Constants_2 (upval)
        a2:SetItem(Constants_2.SEAMLESS_VOICE_FTUX_KEY, "true")
        a2:Flush()
    end)

    if GetFFlagNonVoiceFTUX() then
        self.hasLeftFTUX = true
        self.attemptVoiceRejoin:Fire()
    end

    if not GetFFlagNonVoiceFTUX() then
        self:MuteAll(false, "FTUX")
        self:showPrompt(PromptType.JoinedVoiceToast)
    end
end

function u686:_onUserAndPlaceCanUseVoiceResolved(a2, a3)
    -- Line: 1152
    -- upvalues: FFlagProactiveVoiceRestrictionsUFRIXPExposure (val), IXPServiceWrapper (val), AppUserLayers (val)
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), GetInformedOfBan (val)
    -- upvalues: GetFFlagAvatarChatServiceEnabled (val), GetFFlagVoiceChatServiceManagerUseAvatarChat (val)
    -- upvalues: PromptType (val), BAN_REASON (val), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val)
    -- upvalues: VoiceNudgeUseNewDACopy (val), GetFFlagEnableVoicePromptReasonText (val)
    self.bannedUntil = nil

    if a2 and a2.isBanned then
        if FFlagProactiveVoiceRestrictionsUFRIXPExposure then
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.VoiceUserIDLayer)
        end

        if FFlagProactiveVoiceRestrictionsUFR then
            self.voiceRestrictionController.check("gameJoin", a2)
            return
        end

        local u21 = "GetRequest"
        local v1 = GetInformedOfBan(function(...) -- Line: 414; upvalues: self (val), u21 (val)
            return self[u21](self, ...)
        end)

        if v1 and not v1.informedOfBan then
            if not GetFFlagAvatarChatServiceEnabled() or not GetFFlagVoiceChatServiceManagerUseAvatarChat() then
                if a2.bannedUntil ~= nil then
                    self.bannedUntil = a2.bannedUntil

                    if a2.banReason ~= BAN_REASON.NUDGE_V3 then
                        self:showPrompt(PromptType.VoiceChatSuspendedTemporary)
                    elseif not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()
                        or not VoiceNudgeUseNewDACopy() then
                        self:showPrompt(PromptType.VoiceChatSuspendedTemporaryB)
                    else
                        self:showPrompt(PromptType.VoiceChatSuspendedTemporaryBV2)
                    end
                else
                    self:showPrompt(PromptType.VoiceChatSuspendedPermanent)
                end
            elseif a2.bannedUntil == nil then
                self:ShowPlayerModeratedMessage()
            elseif a2.bannedUntil ~= nil then
                self.bannedUntil = a2.bannedUntil

                if a2.banReason ~= BAN_REASON.NUDGE_V3 then
                    self:showPrompt(PromptType.VoiceChatSuspendedTemporary)
                elseif not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() or not VoiceNudgeUseNewDACopy() then
                    self:showPrompt(PromptType.VoiceChatSuspendedTemporaryB)
                else
                    self:showPrompt(PromptType.VoiceChatSuspendedTemporaryBV2)
                end
            else
                self:showPrompt(PromptType.VoiceChatSuspendedPermanent)
            end
        end

        if v1 and v1.informedOfBan then
            self:ShowPlayerModeratedMessage(true)
            return
        end

        return
    end

    if self.runService:IsStudio() and a2 and not a2.isVoiceEnabled then
        self:showPrompt(PromptType.User)
        return
    end

    if self.runService:IsStudio() and a3 and not a3.isPlaceEnabledForVoice then
        local v2
        local Place = PromptType.Place

        if not GetFFlagEnableVoicePromptReasonText() then
            v2 = nil
        else
            local concat = table.concat
            local reasons = a3.reasons or {}
            v2 = concat(reasons, "") or nil
        end

        self:showPrompt(Place, v2)
    end
end

function u686:_onJoinAgeVerificationOverlayFetched(a2)
    -- Line: 1209
    -- upvalues: BAN_REASON (val), FFlagProactiveVoiceRestrictionsUFRIXPExposure (val), IXPServiceWrapper (val)
    -- upvalues: AppUserLayers (val), FFlagProactiveVoiceRestrictionsUFR (val)
    local voiceSettings = if type(a2) ~= "table" then nil else a2.voiceSettings

    if voiceSettings
        and not voiceSettings.isBanned
        and voiceSettings.banReason == BAN_REASON.UFR_UNACKNOWLEDGED_EXPIRED then
        if FFlagProactiveVoiceRestrictionsUFRIXPExposure then
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.VoiceUserIDLayer)
        end

        if FFlagProactiveVoiceRestrictionsUFR then
            self.voiceRestrictionController.showPendingAcknowledgement(voiceSettings)
        end
    end
end

function u686:ChangeVoiceJoinProgress(a2) -- Line: 1223
    return self.coreVoiceManager:ChangeVoiceJoinProgress(a2)
end

function u686:GetVoiceJoinProgress() -- Line: 1227
    return self.coreVoiceManager.VoiceJoinProgress
end

function u686:UserOnlyEligibleForVoice() -- Line: 1231
    return self.coreVoiceManager:UserOnlyEligibleForVoice()
end

function u686:UserOnlyEligibleForVoiceViaOverlay() -- Line: 1235
    return self.coreVoiceManager:UserOnlyEligibleForVoiceViaOverlay()
end

function u686:UserVoiceEnabled() -- Line: 1239
    return self.coreVoiceManager:UserVoiceEnabled()
end

function u686:UserInInExperienceUpsellTreatment() -- Line: 1243
    return self.coreVoiceManager:UserInInExperienceUpsellTreatment()
end

function u686:UserEligibleForInExperienceUpsell() -- Line: 1247
    return self.coreVoiceManager:UserEligibleForInExperienceUpsell()
end

function u686.ShowInExperienceVoiceUpsell(a1, a2) -- Line: 1252; upvalues: u458 (val); types: a1: table, a2: string
    local v1 = a1:FetchAgeVerificationOverlay()

    if u458 and type(v1) ~= "table" then
        return
    end

    local showVoiceInExperienceUpsellVariant = v1.showVoiceInExperienceUpsellVariant
    a1:SetInExpUpsellEntrypoint(a2)
    a1:showPrompt((a1:GetInExpUpsellPromptFromEnum(showVoiceInExperienceUpsellVariant)))
end

function u686:ShowInExperiencePhoneVoiceUpsell(a2, a3)
    -- Line: 1266
    -- upvalues: PhoneUpsellController (val), GetFFlagInExperiencePhoneUpsellNewCopy (val)
    -- upvalues: PostPhoneUpsellDisplayed (val), Constants_2 (val), PromptType (val)
    -- types: self: table, a2: string, a3: string
    self:SetInExpUpsellEntrypoint(a2)

    PhoneUpsellController.openPhoneUpsell({
        origin = "inExperience",
        eventContext = "verificationUpsell",
        entryConfig = {
            titleKey = "Feature.VerificationUpsell.Heading.UnlockVoiceChat",
            descriptionKey = "Feature.VerificationUpsell.Description.UnlockVoiceChatBody",
            legalTextKey = "Feature.VerificationUpsell.Description.VoiceLegalDisclaimer2",
            buttonKey = if not GetFFlagInExperiencePhoneUpsellNewCopy() then
                "Feature.VerificationUpsell.Action.AddPhoneNumber"
            else
                "Feature.AccountSettings.Action.Verify",
            extraButtonConfig = {extraButtonKey = "Feature.VerificationUpsell.Action.NotNow"},
        },
        onSuccessBeforeToast = function() -- Line: 1283; upvalues: self (val), PostPhoneUpsellDisplayed (upval), a3 (val)
            self.coreVoiceManager:DisablePhoneVerificationUpsell()

            local v1 = PostPhoneUpsellDisplayed
            local u6 = self
            local u7 = "PostRequest"

            v1(
                function(...) -- Line: 414; upvalues: u6 (val), u7 (val)
                    return u6[u7](u6, ...)
                end,
                a3,
                os.time(),
                false
            )
        end,
        onSuccess = function() -- Line: 1287; upvalues: self (val), Constants_2 (upval)
            if self.pendingConnectionSource == nil then
                self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
            end

            self:EnableVoice()
        end,
        closeUpsell = function()
            -- Line: 1293
            -- upvalues: a2 (val), Constants_2 (upval), self (val), PromptType (upval), PostPhoneUpsellDisplayed (upval)
            -- upvalues: a3 (val)
            if a2 ~= Constants_2.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                self:showPrompt(PromptType.VoiceConsentDeclinedToast)
            end

            local v1 = PostPhoneUpsellDisplayed
            local u11 = self
            local u12 = "PostRequest"

            v1(
                function(...) -- Line: 414; upvalues: u11 (val), u12 (val)
                    return u11[u12](u11, ...)
                end,
                a3,
                os.time(),
                true
            )
        end,
    })
end

function u686:DisablePhoneVerificationUpsell() -- Line: 1302
    self.coreVoiceManager:DisablePhoneVerificationUpsell()
end

function u686:SetInExpUpsellEntrypoint(a2) -- Line: 1306; types: self: table, a2: string
    self.inExpUpsellEntrypoint = a2
end

function u686:userAndPlaceCanUseVoice() -- Line: 1310
    return self.coreVoiceManager:userAndPlaceCanUseVoice()
end

function u686:verifyUniverseAndPlaceCanUseVoice() -- Line: 1314
    return self.coreVoiceManager:verifyUniverseAndPlaceCanUseVoice()
end

function u686:GetVoiceConnectCookieValue() -- Line: 1318
    return self.coreVoiceManager:GetVoiceConnectCookieValue()
end

function u686:GetVoiceConnectCookie() -- Line: 1322
    return self.coreVoiceManager:GetVoiceConnectCookie()
end

function u686:SetVoiceConnectCookieValue(a2) -- Line: 1326; types: self: table, a2: boolean
    return self.coreVoiceManager:SetVoiceConnectCookieValue(a2)
end

function u686:GetVoiceRewarmCookie() -- Line: 1330
    return self.coreVoiceManager:GetVoiceRewarmCookie()
end

function u686:SetVoiceRewarmCookie(a2) -- Line: 1334; types: self: table, a2: string
    self.coreVoiceManager:SetVoiceRewarmCookie(a2)
end

function u686:ShouldRewarmUser() -- Line: 1338
    return self.coreVoiceManager:ShouldRewarmUser()
end

function u686:ConsumeVoiceRewarm() -- Line: 1342
    self.coreVoiceManager:ConsumeVoiceRewarm()
end

function u686:SetNewUserFTUXCookieValue(a2) -- Line: 1346; types: self: table, a2: boolean
    return self.coreVoiceManager:SetNewUserFTUXCookieValue(a2)
end

function u686:ShowPlayerModeratedMessage(a2)
    -- Line: 1350
    -- upvalues: FFlagProactiveVoiceRestrictionsUFRIXPExposure (val), IXPServiceWrapper (val), AppUserLayers (val)
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), GetUserSettings (val), Analytics (val), PromptType (val)
    -- upvalues: BAN_REASON (val), GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val)
    -- upvalues: VoiceNudgeUseNewDACopy (val)
    -- types: self: table, a2: boolean?
    if FFlagProactiveVoiceRestrictionsUFRIXPExposure then
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.VoiceUserIDLayer)
    end

    if FFlagProactiveVoiceRestrictionsUFR then
        self.voiceRestrictionController.check("removedFromVoice")
        return
    end

    local u16 = "GetRequest"
    local v1 = GetUserSettings(function(...) -- Line: 414; upvalues: self (val), u16 (val)
        return self[u16](self, ...)
    end)

    if v1 and v1.isBanned then
        self.banReason = v1.banReason

        if v1.bannedUntil == nil then
            self:showPrompt(PromptType.VoiceChatSuspendedPermanent)
            return
        end

        self.bannedUntil = v1.bannedUntil

        if a2 then
            self:showPrompt(PromptType.VoiceChatSuspendedTemporaryToast)
            return
        end

        if self.banReason ~= BAN_REASON.NUDGE_V3 then
            self:showPrompt(PromptType.VoiceChatSuspendedTemporary)
            return
        end

        if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() and VoiceNudgeUseNewDACopy() then
            self:showPrompt(PromptType.VoiceChatSuspendedTemporaryBV2)
            return
        end

        self:showPrompt(PromptType.VoiceChatSuspendedTemporaryB)

        return
    end

    self:_reportJoinFailed("PlayerModeratedBadState", Analytics.ERROR)
end

function u686:GetVoiceRestrictionState(a2) -- Line: 1387
    return self.voiceRestrictionController.getPresentationState(a2)
end

function u686.ShowVoiceRestriction(a1) -- Line: 1391
    a1.voiceRestrictionController.check("micTap")
end

function u686:_onUFRInterventionReceived(a2)
    -- Line: 1396
    -- upvalues: Constants (val), getActiveInterventionTimeoutEnd (val), getServerNow (val), Constants_2 (val)
    if a2.type ~= Constants.NotificationDialogType.Timeout then
        return
    end

    local v1, v2 = getActiveInterventionTimeoutEnd(a2, getServerNow())

    if not v1 then
        return
    end

    self.pendingDisconnectReason = Constants_2.VOICE_DISCONNECT_REASON.MODERATED
    self.voiceRestrictionController.applyUFRTimeout(v2)
    self.coreVoiceManager:LeaveVoiceForRestriction()
end

function u686:CheckCallState() -- Line: 1412
    return self.coreVoiceManager:CheckCallState()
end

function u686.ShowVoiceChatLoadingMessage(a1) -- Line: 1416; upvalues: PromptType (val)
    a1:showPrompt(PromptType.VoiceLoading)
end

function u686:requestMicPermission() -- Line: 1420
    return self.coreVoiceManager:requestMicPermission()
end

function u686:canUseServiceAsync() -- Line: 1424
    return self.coreVoiceManager:canUseServiceAsync()
end

function u686.canUseService(a1)
    -- Line: 1429
    -- upvalues: HttpRbxApiService (val), HttpService (val), VOICE_CHAT_AVAILABILITY (val)
    if a1.available == nil and game:GetEngineFeature("VoiceChatSupported") then
        local success, err = pcall(function() -- Line: 1433; upvalues: HttpRbxApiService (upval), HttpService (upval)
            local AsyncFullUrl = HttpRbxApiService:GetAsyncFullUrl("https://voice.roblox.com/v1/settings", Enum.ThrottlingPriority.Default, Enum.HttpRequestType.Players)
            return HttpService:JSONDecode(AsyncFullUrl)
        end)
        local isVoiceEnabled = success and err.isVoiceEnabled

        if not isVoiceEnabled then
            a1.available = VOICE_CHAT_AVAILABILITY.UserNotAvailable
        end

        return isVoiceEnabled
    end

    return false
end

function u686:ensureInitialized(a2) -- Line: 1449
    return self.coreVoiceManager:ensureInitialized(a2)
end

function u686:GetSessionId() -- Line: 1454
    return self.coreVoiceManager:GetSessionId()
end

function u686:GetChannelId() -- Line: 1458
    return self.coreVoiceManager:GetChannelId()
end

function u686:JoinWithVoiceMuteData(a2) -- Line: 1462
    return self.coreVoiceManager:JoinWithVoiceMuteData(a2)
end

function u686.calculateBanDuration(a1, a2, a3) -- Line: 1466; types: a1: table, a2: number, a3: number
    return (math.ceil((a3 - a2) / 60))
end

function u686:getBanEnd(a2, a3) -- Line: 1472; types: self: table, a2: number, a3: number
    return {minutes = self:calculateBanDuration(a2, a3), absoluteSeconds = a3}
end

function u686:ShowVoiceUI() -- Line: 1479; upvalues: ExpChat (val)
    self.voiceUIVisible = true
    self.showVoiceUI:Fire()

    if ExpChat.Events.VoiceUIVisibilityChanged then
        ExpChat.Events.VoiceUIVisibilityChanged(true)
    end
end

function u686:HideVoiceUI() -- Line: 1488; upvalues: ExpChat (val)
    self.voiceUIVisible = false
    self.hideVoiceUI:Fire()

    if ExpChat.Events.VoiceUIVisibilityChanged then
        ExpChat.Events.VoiceUIVisibilityChanged(false)
    end
end

function u686:createPromptInstance(a2, a3)
    -- Line: 1497
    -- upvalues: GetFFlagEnableVoicePromptReasonText (val), PromptType (val)
    -- upvalues: GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2 (val), FFlagVoiceChatBanDurationUseServerTime (val)
    -- upvalues: Workspace (val), LocalizationService (val), GetFFlagShowDevicePermissionsModal (val)
    -- upvalues: FFlagEnableRetryForLinkingProtocolFetch (val), FIntLinkingProtocolFetchRetries (val), default_3 (val)
    -- upvalues: SettingsRoute (val), FIntLinkingProtocolFetchTimeoutMS (val), Roact (val), VoiceChatPrompt (val)
    -- upvalues: Analytics (val), PostInformedOfBan (val), Constants_2 (val), u342 (val)
    -- upvalues: GetFFlagJoinWithoutMicPermissions (val), u98 (val), CoreGui (val)
    local createElement, mount, v1

    if self.promptSignal then
        self.promptSignal:Destroy()

        self.promptSignal = nil
    end

    self.promptSignal = Instance.new("BindableEvent")
    local errorText = nil

    if GetFFlagEnableVoicePromptReasonText() then
        errorText = self.errorText
    end

    local v2 = a3 == PromptType.VoiceChatSuspendedTemporaryB

    if GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
        v2 = v2 or a3 == PromptType.VoiceChatSuspendedTemporaryBV2
    end

    local v3 = if not FFlagVoiceChatBanDurationUseServerTime then "" else nil

    if self.bannedUntil ~= nil then
        v3 = if FFlagVoiceChatBanDurationUseServerTime then
            self:getBanEnd(Workspace:GetServerTimeNow(), self.bannedUntil.Seconds)
        else
            if not v2 then
                (DateTime.fromUnixTimestamp(self.bannedUntil.Seconds)):FormatLocalTime("l LT", LocalizationService.RobloxLocaleId)
            else
                tostring((self:calculateBanDuration(DateTime.now().UnixTimestamp, self.bannedUntil.Seconds)))
    end

    local v4 = true

    if a3 ~= PromptType.VoiceToxicityModal then
        v4 = true

        if a3 ~= PromptType.VoiceToxicityToast then
            v4 = GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2()

            if v4 then
                v4 = true

                if a3 ~= PromptType.VoiceToxicityModalV2 then
                    v4 = a3 == PromptType.VoiceToxicityToastV2
                end
            end
        end
    end

    local v5 = true

    if a3 ~= PromptType.VoiceConsentModalV1 then
        v5 = true

        if a3 ~= PromptType.VoiceConsentModalV2 then
            v5 = a3 == PromptType.VoiceConsentModalV3
        end
    end

    local u153 = false
    local u154 = nil

    if GetFFlagShowDevicePermissionsModal()
        and a3 == PromptType.DevicePermissionsModal
        and self.settingsAppAvailable == nil then
        if not FFlagEnableRetryForLinkingProtocolFetch then
            local v6, v7 = default_3:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
            u153 = v6
            u154 = v7
        else
            for i = 0, FIntLinkingProtocolFetchRetries do
                v1 = task.spawn(function()
                    -- Line: 1546
                    -- upvalues: u153 (ref), u154 (ref), default_3 (upval), SettingsRoute (upval)
                    local v1, v2 = default_3:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
                    u153 = v1
                    u154 = v2
                end)
                task.wait(FIntLinkingProtocolFetchTimeoutMS / 1000)
                task.cancel(v1)

                if u154 ~= nil then
                    self.settingsAppAvailable = u153 and u154
                    mount = Roact.mount
                    createElement = Roact.createElement
                    v1 = {
                        Analytics = Analytics.new(),
                        promptSignal = self.promptSignal.Event,
                        bannedUntil = v3,
                        policyMapper = self.policyMapper,
                        errorText = errorText,
                        onReadyForSignal = a2,
                        VoiceChatServiceManager = self,
                    }
                    v1.settingsAppAvailable = if self.settingsAppAvailable ~= nil then
                        self.settingsAppAvailable
                    else
                        false
                    v1.onContinueFunc = if a3 == PromptType.VoiceChatSuspendedTemporary then
                        function() -- Line: 1579; upvalues: PostInformedOfBan (upval), self (val)
                            local v1 = PostInformedOfBan
                            local u1 = self
                            local u2 = "PostRequest"

                            v1(
                                function(...) -- Line: 414; upvalues: u1 (val), u2 (val)
                                    return u1[u2](u1, ...)
                                end,
                                true
                            )
                        end
                    else
                        if not v2 then
                            if not v4 then
                                if not v5 then
                                    nil
                                else
                                    function() -- Line: 1585; upvalues: self (val), Constants_2 (upval)
                                        self:RecordUserSeenModal(Constants_2.MODAL_IDS.IN_EXP_UPSELL)
                                    end
                            else
                                function() -- Line: 1582; upvalues: self (val)
                                    self.Analytics:reportClosedNudge((self:GetNudgeAnalyticsData()))
                                end
                        else
                            function() -- Line: 1579; upvalues: PostInformedOfBan (upval), self (val)
                                local v1 = PostInformedOfBan
                                local u1 = self
                                local u2 = "PostRequest"

                                v1(
                                    function(...) -- Line: 414; upvalues: u1 (val), u2 (val)
                                        return u1[u2](u1, ...)
                                    end,
                                    true
                                )
                            end
                    v1.onPrimaryActivated = if not v4 then
                        if u342 then
                            if not GetFFlagJoinWithoutMicPermissions() then
                                if not v2 then
                                    if not v5 then
                                        nil
                                    else
                                        function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                            self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                            if self.pendingConnectionSource == nil then
                                                self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                            end

                                            self:EnableVoice()
                                        end
                                else
                                    function() -- Line: 1640; upvalues: self (val)
                                        self:reportBanMessage("Understood")
                                        self.Analytics:reportBanMessageEvent("Understood")
                                    end
                            else
                                if not GetFFlagShowDevicePermissionsModal() then
                                    if not v2 then
                                        if not v5 then
                                            nil
                                        else
                                            function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                                self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                if self.pendingConnectionSource == nil then
                                                    self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                                end

                                                self:EnableVoice()
                                            end
                                    else
                                        function() -- Line: 1640; upvalues: self (val)
                                            self:reportBanMessage("Understood")
                                            self.Analytics:reportBanMessageEvent("Understood")
                                        end
                                else
                                    if a3 ~= PromptType.DevicePermissionsModal then
                                        if not v2 then
                                            if not v5 then
                                                nil
                                            else
                                                function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                                    self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                    if self.pendingConnectionSource == nil then
                                                        self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                                    end

                                                    self:EnableVoice()
                                                end
                                        else
                                            function() -- Line: 1640; upvalues: self (val)
                                                self:reportBanMessage("Understood")
                                                self.Analytics:reportBanMessageEvent("Understood")
                                            end
                                    else
                                        function()
                                            -- Line: 1619
                                            -- upvalues: u98 (upval), self (val), default_3 (upval)
                                            -- upvalues: SettingsRoute (upval)
                                            u98:debug("Settings app available: {}", self.settingsAppAvailable)
                                            self.Analytics:reportDevicePermissionsModalEvent(if not self.settingsAppAvailable then "Acknowledged" else "OpenedSettings", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))

                                            if not self.settingsAppAvailable then
                                                u98:debug("Current platform does not support switching to settings app")
                                                return
                                            end

                                            u98:debug("Switching to settings app")

                                            ;((default_3:switchToSettingsApp(SettingsRoute.Microphone)):andThen(function()
                                                -- Line: 1630
                                                -- upvalues: u98 (upval)
                                                u98:debug("Successfully switched to settings app")
                                            end)):catch(function() -- Line: 1633; upvalues: u98 (upval)
                                                u98:error("Error switching to settings app")
                                            end)
                                        end
                        else
                            if not GetFFlagJoinWithoutMicPermissions() then
                                if not GetFFlagJoinWithoutMicPermissions() then
                                    if not v2 then
                                        if not v5 then
                                            nil
                                        else
                                            function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                                self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                if self.pendingConnectionSource == nil then
                                                    self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                                end

                                                self:EnableVoice()
                                            end
                                    else
                                        function() -- Line: 1640; upvalues: self (val)
                                            self:reportBanMessage("Understood")
                                            self.Analytics:reportBanMessageEvent("Understood")
                                        end
                                else
                                    if not GetFFlagShowDevicePermissionsModal() then
                                        if not v2 then
                                            if not v5 then
                                                nil
                                            else
                                                function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                                    self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                    if self.pendingConnectionSource == nil then
                                                        self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                                    end

                                                    self:EnableVoice()
                                                end
                                        else
                                            function() -- Line: 1640; upvalues: self (val)
                                                self:reportBanMessage("Understood")
                                                self.Analytics:reportBanMessageEvent("Understood")
                                            end
                                    else
                                        if a3 ~= PromptType.DevicePermissionsModal then
                                            if not v2 then
                                                if not v5 then
                                                    nil
                                                else
                                                    function()
                                                        -- Line: 1644
                                                        -- upvalues: self (val), Constants_2 (upval)
                                                        self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                        if self.pendingConnectionSource == nil then
                                                            self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                                        end

                                                        self:EnableVoice()
                                                    end
                                            else
                                                function() -- Line: 1640; upvalues: self (val)
                                                    self:reportBanMessage("Understood")
                                                    self.Analytics:reportBanMessageEvent("Understood")
                                                end
                                        else
                                            function()
                                                -- Line: 1619
                                                -- upvalues: u98 (upval), self (val), default_3 (upval)
                                                -- upvalues: SettingsRoute (upval)
                                                u98:debug("Settings app available: {}", self.settingsAppAvailable)
                                                self.Analytics:reportDevicePermissionsModalEvent(if not self.settingsAppAvailable then "Acknowledged" else "OpenedSettings", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))

                                                if not self.settingsAppAvailable then
                                                    u98:debug("Current platform does not support switching to settings app")
                                                    return
                                                end

                                                u98:debug("Switching to settings app")

                                                ;((default_3:switchToSettingsApp(SettingsRoute.Microphone)):andThen(function()
                                                    -- Line: 1630
                                                    -- upvalues: u98 (upval)
                                                    u98:debug("Successfully switched to settings app")
                                                end)):catch(function() -- Line: 1633; upvalues: u98 (upval)
                                                    u98:error("Error switching to settings app")
                                                end)
                                            end
                            else
                                if a3 ~= PromptType.Permission then
                                    if not GetFFlagJoinWithoutMicPermissions() then
                                        if not v2 then
                                            if not v5 then
                                                nil
                                            else
                                                function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                                    self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                    if self.pendingConnectionSource == nil then
                                                        self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                                    end

                                                    self:EnableVoice()
                                                end
                                        else
                                            function() -- Line: 1640; upvalues: self (val)
                                                self:reportBanMessage("Understood")
                                                self.Analytics:reportBanMessageEvent("Understood")
                                            end
                                    else
                                        if not GetFFlagShowDevicePermissionsModal() then
                                            if not v2 then
                                                if not v5 then
                                                    nil
                                                else
                                                    function()
                                                        -- Line: 1644
                                                        -- upvalues: self (val), Constants_2 (upval)
                                                        self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                        if self.pendingConnectionSource == nil then
                                                            self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                                        end

                                                        self:EnableVoice()
                                                    end
                                            else
                                                function() -- Line: 1640; upvalues: self (val)
                                                    self:reportBanMessage("Understood")
                                                    self.Analytics:reportBanMessageEvent("Understood")
                                                end
                                        else
                                            if a3 ~= PromptType.DevicePermissionsModal then
                                                if not v2 then
                                                    if not v5 then
                                                        nil
                                                    else
                                                        function()
                                                            -- Line: 1644
                                                            -- upvalues: self (val), Constants_2 (upval)
                                                            self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                            if self.pendingConnectionSource == nil then
                                                                self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                                            end

                                                            self:EnableVoice()
                                                        end
                                                else
                                                    function() -- Line: 1640; upvalues: self (val)
                                                        self:reportBanMessage("Understood")
                                                        self.Analytics:reportBanMessageEvent("Understood")
                                                    end
                                            else
                                                function()
                                                    -- Line: 1619
                                                    -- upvalues: u98 (upval), self (val), default_3 (upval)
                                                    -- upvalues: SettingsRoute (upval)
                                                    u98:debug("Settings app available: {}", self.settingsAppAvailable)
                                                    self.Analytics:reportDevicePermissionsModalEvent(if not self.settingsAppAvailable then "Acknowledged" else "OpenedSettings", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))

                                                    if not self.settingsAppAvailable then
                                                        u98:debug("Current platform does not support switching to settings app")
                                                        return
                                                    end

                                                    u98:debug("Switching to settings app")

                                                    ;((default_3:switchToSettingsApp(SettingsRoute.Microphone)):andThen(function()
                                                        -- Line: 1630
                                                        -- upvalues: u98 (upval)
                                                        u98:debug("Successfully switched to settings app")
                                                    end)):catch(function() -- Line: 1633; upvalues: u98 (upval)
                                                        u98:error("Error switching to settings app")
                                                    end)
                                                end
                                else
                                    function()
                                        -- Line: 1597
                                        -- upvalues: SettingsRoute (upval), default_3 (upval), u98 (upval)
                                        local Microphone = SettingsRoute.Microphone
                                        local v1 = default_3:supportsSwitchToSettingsApp(Microphone):await()

                                        u98:debug("Settings app available: {}", v1)

                                        if not v1 then
                                            u98:debug("Current platform does not support switching to settings app")
                                            return
                                        end

                                        u98:debug("Switching to settings app")

                                        ;((default_3:switchToSettingsApp(Microphone)):andThen(function()
                                            -- Line: 1605
                                            -- upvalues: u98 (upval)
                                            u98:debug("Successfully switched to settings app")
                                        end)):catch(function() -- Line: 1608; upvalues: u98 (upval)
                                            u98:error("Error switching to settings app")
                                        end)
                                    end
                    else
                        function() -- Line: 1590; upvalues: self (val)
                            self.Analytics:reportAcknowledgedNudge((self:GetNudgeAnalyticsData()))
                        end
                    v1.onSecondaryActivated = if a3 == PromptType.VoiceToxicityModal then
                        function() -- Line: 1657; upvalues: self (val)
                            self:ShowVoiceToxicityFeedbackToast()
                            self.Analytics:reportDeniedNudge((self:GetNudgeAnalyticsData()))
                        end
                    else
                        if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
                            if not v4 then
                                if not v2 then
                                    if not v5 then
                                        if a3 ~= PromptType.DevicePermissionsModal then
                                            nil
                                        else
                                            function() -- Line: 1679; upvalues: self (val)
                                                self.Analytics:reportDevicePermissionsModalEvent("Denied", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))
                                            end
                                    else
                                        function()
                                            -- Line: 1669
                                            -- upvalues: self (val), Constants_2 (upval), PromptType (upval)
                                            self.Analytics:reportInExpConsent("denied", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                            if self.inExpUpsellEntrypoint
                                                ~= Constants_2.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                                                self:showPrompt(PromptType.VoiceConsentDeclinedToast)
                                            end
                                        end
                                else
                                    function() -- Line: 1664; upvalues: self (val)
                                        self:ShowVoiceToxicityFeedbackToast()
                                        self:reportBanMessage("Denied")
                                        self.Analytics:reportBanMessageEvent("Denied")
                                    end
                            else
                                function() -- Line: 1661; upvalues: self (val)
                                    self.Analytics:reportDeniedNudge((self:GetNudgeAnalyticsData()))
                                end
                        else
                            if a3 ~= PromptType.VoiceToxicityModalV2 then
                                if not v4 then
                                    if not v2 then
                                        if not v5 then
                                            if a3 ~= PromptType.DevicePermissionsModal then
                                                nil
                                            else
                                                function() -- Line: 1679; upvalues: self (val)
                                                    self.Analytics:reportDevicePermissionsModalEvent("Denied", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))
                                                end
                                        else
                                            function()
                                                -- Line: 1669
                                                -- upvalues: self (val), Constants_2 (upval), PromptType (upval)
                                                self.Analytics:reportInExpConsent("denied", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                                if self.inExpUpsellEntrypoint
                                                    ~= Constants_2.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                                                    self:showPrompt(PromptType.VoiceConsentDeclinedToast)
                                                end
                                            end
                                    else
                                        function() -- Line: 1664; upvalues: self (val)
                                            self:ShowVoiceToxicityFeedbackToast()
                                            self:reportBanMessage("Denied")
                                            self.Analytics:reportBanMessageEvent("Denied")
                                        end
                                else
                                    function() -- Line: 1661; upvalues: self (val)
                                        self.Analytics:reportDeniedNudge((self:GetNudgeAnalyticsData()))
                                    end
                            else
                                function() -- Line: 1657; upvalues: self (val)
                                    self:ShowVoiceToxicityFeedbackToast()
                                    self.Analytics:reportDeniedNudge((self:GetNudgeAnalyticsData()))
                                end
                    self.voiceChatPromptInstance = mount(createElement(VoiceChatPrompt, v1), CoreGui, "RobloxVoiceChatPromptGui")

                    return
                end
            end
        end

        self.settingsAppAvailable = u153 and u154
    end

    mount = Roact.mount
    createElement = Roact.createElement
    v1 = {}
    v1.Analytics = Analytics.new()
    v1.promptSignal = self.promptSignal.Event
    v1.bannedUntil = v3
    v1.policyMapper = self.policyMapper
    v1.errorText = errorText
    v1.onReadyForSignal = a2
    v1.VoiceChatServiceManager = self
    v1.settingsAppAvailable = if self.settingsAppAvailable ~= nil then
        self.settingsAppAvailable
    else
        false
    v1.onContinueFunc = if a3 == PromptType.VoiceChatSuspendedTemporary then
        function() -- Line: 1579; upvalues: PostInformedOfBan (upval), self (val)
            local v1 = PostInformedOfBan
            local u1 = self
            local u2 = "PostRequest"

            v1(
                function(...) -- Line: 414; upvalues: u1 (val), u2 (val)
                    return u1[u2](u1, ...)
                end,
                true
            )
        end
    else
        if not v2 then
            if not v4 then
                if not v5 then
                    nil
                else
                    function() -- Line: 1585; upvalues: self (val), Constants_2 (upval)
                        self:RecordUserSeenModal(Constants_2.MODAL_IDS.IN_EXP_UPSELL)
                    end
            else
                function() -- Line: 1582; upvalues: self (val)
                    self.Analytics:reportClosedNudge((self:GetNudgeAnalyticsData()))
                end
        else
            function() -- Line: 1579; upvalues: PostInformedOfBan (upval), self (val)
                local v1 = PostInformedOfBan
                local u1 = self
                local u2 = "PostRequest"

                v1(
                    function(...) -- Line: 414; upvalues: u1 (val), u2 (val)
                        return u1[u2](u1, ...)
                    end,
                    true
                )
            end
    v1.onPrimaryActivated = if not v4 then
        if u342 then
            if not GetFFlagJoinWithoutMicPermissions() then
                if not v2 then
                    if not v5 then
                        nil
                    else
                        function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                            self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                            if self.pendingConnectionSource == nil then
                                self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                            end

                            self:EnableVoice()
                        end
                else
                    function() -- Line: 1640; upvalues: self (val)
                        self:reportBanMessage("Understood")
                        self.Analytics:reportBanMessageEvent("Understood")
                    end
            else
                if not GetFFlagShowDevicePermissionsModal() then
                    if not v2 then
                        if not v5 then
                            nil
                        else
                            function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                if self.pendingConnectionSource == nil then
                                    self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                end

                                self:EnableVoice()
                            end
                    else
                        function() -- Line: 1640; upvalues: self (val)
                            self:reportBanMessage("Understood")
                            self.Analytics:reportBanMessageEvent("Understood")
                        end
                else
                    if a3 ~= PromptType.DevicePermissionsModal then
                        if not v2 then
                            if not v5 then
                                nil
                            else
                                function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                    self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                    if self.pendingConnectionSource == nil then
                                        self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                    end

                                    self:EnableVoice()
                                end
                        else
                            function() -- Line: 1640; upvalues: self (val)
                                self:reportBanMessage("Understood")
                                self.Analytics:reportBanMessageEvent("Understood")
                            end
                    else
                        function()
                            -- Line: 1619
                            -- upvalues: u98 (upval), self (val), default_3 (upval), SettingsRoute (upval)
                            u98:debug("Settings app available: {}", self.settingsAppAvailable)
                            self.Analytics:reportDevicePermissionsModalEvent(if not self.settingsAppAvailable then "Acknowledged" else "OpenedSettings", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))

                            if not self.settingsAppAvailable then
                                u98:debug("Current platform does not support switching to settings app")
                                return
                            end

                            u98:debug("Switching to settings app")

                            ;((default_3:switchToSettingsApp(SettingsRoute.Microphone)):andThen(function()
                                -- Line: 1630
                                -- upvalues: u98 (upval)
                                u98:debug("Successfully switched to settings app")
                            end)):catch(function() -- Line: 1633; upvalues: u98 (upval)
                                u98:error("Error switching to settings app")
                            end)
                        end
        else
            if not GetFFlagJoinWithoutMicPermissions() then
                if not GetFFlagJoinWithoutMicPermissions() then
                    if not v2 then
                        if not v5 then
                            nil
                        else
                            function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                if self.pendingConnectionSource == nil then
                                    self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                end

                                self:EnableVoice()
                            end
                    else
                        function() -- Line: 1640; upvalues: self (val)
                            self:reportBanMessage("Understood")
                            self.Analytics:reportBanMessageEvent("Understood")
                        end
                else
                    if not GetFFlagShowDevicePermissionsModal() then
                        if not v2 then
                            if not v5 then
                                nil
                            else
                                function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                    self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                    if self.pendingConnectionSource == nil then
                                        self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                    end

                                    self:EnableVoice()
                                end
                        else
                            function() -- Line: 1640; upvalues: self (val)
                                self:reportBanMessage("Understood")
                                self.Analytics:reportBanMessageEvent("Understood")
                            end
                    else
                        if a3 ~= PromptType.DevicePermissionsModal then
                            if not v2 then
                                if not v5 then
                                    nil
                                else
                                    function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                        self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                        if self.pendingConnectionSource == nil then
                                            self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                        end

                                        self:EnableVoice()
                                    end
                            else
                                function() -- Line: 1640; upvalues: self (val)
                                    self:reportBanMessage("Understood")
                                    self.Analytics:reportBanMessageEvent("Understood")
                                end
                        else
                            function()
                                -- Line: 1619
                                -- upvalues: u98 (upval), self (val), default_3 (upval), SettingsRoute (upval)
                                u98:debug("Settings app available: {}", self.settingsAppAvailable)
                                self.Analytics:reportDevicePermissionsModalEvent(if not self.settingsAppAvailable then "Acknowledged" else "OpenedSettings", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))

                                if not self.settingsAppAvailable then
                                    u98:debug("Current platform does not support switching to settings app")
                                    return
                                end

                                u98:debug("Switching to settings app")

                                ;((default_3:switchToSettingsApp(SettingsRoute.Microphone)):andThen(function()
                                    -- Line: 1630
                                    -- upvalues: u98 (upval)
                                    u98:debug("Successfully switched to settings app")
                                end)):catch(function() -- Line: 1633; upvalues: u98 (upval)
                                    u98:error("Error switching to settings app")
                                end)
                            end
            else
                if a3 ~= PromptType.Permission then
                    if not GetFFlagJoinWithoutMicPermissions() then
                        if not v2 then
                            if not v5 then
                                nil
                            else
                                function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                    self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                    if self.pendingConnectionSource == nil then
                                        self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                    end

                                    self:EnableVoice()
                                end
                        else
                            function() -- Line: 1640; upvalues: self (val)
                                self:reportBanMessage("Understood")
                                self.Analytics:reportBanMessageEvent("Understood")
                            end
                    else
                        if not GetFFlagShowDevicePermissionsModal() then
                            if not v2 then
                                if not v5 then
                                    nil
                                else
                                    function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                        self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                        if self.pendingConnectionSource == nil then
                                            self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                        end

                                        self:EnableVoice()
                                    end
                            else
                                function() -- Line: 1640; upvalues: self (val)
                                    self:reportBanMessage("Understood")
                                    self.Analytics:reportBanMessageEvent("Understood")
                                end
                        else
                            if a3 ~= PromptType.DevicePermissionsModal then
                                if not v2 then
                                    if not v5 then
                                        nil
                                    else
                                        function() -- Line: 1644; upvalues: self (val), Constants_2 (upval)
                                            self.Analytics:reportInExpConsent("accepted", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                            if self.pendingConnectionSource == nil then
                                                self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                                            end

                                            self:EnableVoice()
                                        end
                                else
                                    function() -- Line: 1640; upvalues: self (val)
                                        self:reportBanMessage("Understood")
                                        self.Analytics:reportBanMessageEvent("Understood")
                                    end
                            else
                                function()
                                    -- Line: 1619
                                    -- upvalues: u98 (upval), self (val), default_3 (upval), SettingsRoute (upval)
                                    u98:debug("Settings app available: {}", self.settingsAppAvailable)
                                    self.Analytics:reportDevicePermissionsModalEvent(if not self.settingsAppAvailable then "Acknowledged" else "OpenedSettings", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))

                                    if not self.settingsAppAvailable then
                                        u98:debug("Current platform does not support switching to settings app")
                                        return
                                    end

                                    u98:debug("Switching to settings app")

                                    ;((default_3:switchToSettingsApp(SettingsRoute.Microphone)):andThen(function()
                                        -- Line: 1630
                                        -- upvalues: u98 (upval)
                                        u98:debug("Successfully switched to settings app")
                                    end)):catch(function() -- Line: 1633; upvalues: u98 (upval)
                                        u98:error("Error switching to settings app")
                                    end)
                                end
                else
                    function() -- Line: 1597; upvalues: SettingsRoute (upval), default_3 (upval), u98 (upval)
                        local Microphone = SettingsRoute.Microphone
                        local v1 = default_3:supportsSwitchToSettingsApp(Microphone):await()

                        u98:debug("Settings app available: {}", v1)

                        if not v1 then
                            u98:debug("Current platform does not support switching to settings app")
                            return
                        end

                        u98:debug("Switching to settings app")

                        ;((default_3:switchToSettingsApp(Microphone)):andThen(function()
                            -- Line: 1605
                            -- upvalues: u98 (upval)
                            u98:debug("Successfully switched to settings app")
                        end)):catch(function() -- Line: 1608; upvalues: u98 (upval)
                            u98:error("Error switching to settings app")
                        end)
                    end
    else
        function() -- Line: 1590; upvalues: self (val)
            self.Analytics:reportAcknowledgedNudge((self:GetNudgeAnalyticsData()))
        end
    v1.onSecondaryActivated = if a3 == PromptType.VoiceToxicityModal then
        function() -- Line: 1657; upvalues: self (val)
            self:ShowVoiceToxicityFeedbackToast()
            self.Analytics:reportDeniedNudge((self:GetNudgeAnalyticsData()))
        end
    else
        if not GetFFlagVoiceChatDisruptiveVoiceNudgeEnableVariant2() then
            if not v4 then
                if not v2 then
                    if not v5 then
                        if a3 ~= PromptType.DevicePermissionsModal then
                            nil
                        else
                            function() -- Line: 1679; upvalues: self (val)
                                self.Analytics:reportDevicePermissionsModalEvent("Denied", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))
                            end
                    else
                        function() -- Line: 1669; upvalues: self (val), Constants_2 (upval), PromptType (upval)
                            self.Analytics:reportInExpConsent("denied", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                            if self.inExpUpsellEntrypoint
                                ~= Constants_2.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                                self:showPrompt(PromptType.VoiceConsentDeclinedToast)
                            end
                        end
                else
                    function() -- Line: 1664; upvalues: self (val)
                        self:ShowVoiceToxicityFeedbackToast()
                        self:reportBanMessage("Denied")
                        self.Analytics:reportBanMessageEvent("Denied")
                    end
            else
                function() -- Line: 1661; upvalues: self (val)
                    self.Analytics:reportDeniedNudge((self:GetNudgeAnalyticsData()))
                end
        else
            if a3 ~= PromptType.VoiceToxicityModalV2 then
                if not v4 then
                    if not v2 then
                        if not v5 then
                            if a3 ~= PromptType.DevicePermissionsModal then
                                nil
                            else
                                function() -- Line: 1679; upvalues: self (val)
                                    self.Analytics:reportDevicePermissionsModalEvent("Denied", self:GetSessionId(), (self:GetInExpUpsellAnalyticsData()))
                                end
                        else
                            function() -- Line: 1669; upvalues: self (val), Constants_2 (upval), PromptType (upval)
                                self.Analytics:reportInExpConsent("denied", self.inExpUpsellEntrypoint, (self:GetInExpUpsellAnalyticsData()))

                                if self.inExpUpsellEntrypoint
                                    ~= Constants_2.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
                                    self:showPrompt(PromptType.VoiceConsentDeclinedToast)
                                end
                            end
                    else
                        function() -- Line: 1664; upvalues: self (val)
                            self:ShowVoiceToxicityFeedbackToast()
                            self:reportBanMessage("Denied")
                            self.Analytics:reportBanMessageEvent("Denied")
                        end
                else
                    function() -- Line: 1661; upvalues: self (val)
                        self.Analytics:reportDeniedNudge((self:GetNudgeAnalyticsData()))
                    end
            else
                function() -- Line: 1657; upvalues: self (val)
                    self:ShowVoiceToxicityFeedbackToast()
                    self.Analytics:reportDeniedNudge((self:GetNudgeAnalyticsData()))
                end
    self.voiceChatPromptInstance = mount(createElement(VoiceChatPrompt, v1), CoreGui, "RobloxVoiceChatPromptGui")
end

function u686:showPrompt(a2, a3) -- Line: 1693; upvalues: GetFFlagEnableVoicePromptReasonText (val), u98 (val)
    if GetFFlagEnableVoicePromptReasonText() then
        self.errorText = a3 or nil
    end

    self:createPromptInstance(
        function() -- Line: 1697; upvalues: u98 (upval), a2 (val), self (val)
            u98:debug("Show Prompt: {}", a2)
            self.promptSignal:fire(a2)
        end,
        a2
    )
end

function u686:showJoinVoicePrompt()
    -- Line: 1703
    -- upvalues: PromptType (val), AppStorageService (val), Constants_2 (val)
    self:showPrompt(PromptType.UnifiedJoinVoiceToast)

    pcall(function() -- Line: 1705; upvalues: AppStorageService (upval), Constants_2 (upval)
        AppStorageService:SetItem(Constants_2.VOICE_WITH_TC_TOAST_KEY, "true")
        AppStorageService:Flush()
    end)
end

function u686:CheckAndShowPermissionPrompt()
    -- Line: 1711
    -- upvalues: PermissionsProtocol (val), PromptType (val), Promise (val), GetFFlagEnableUniveralVoiceToasts (val)
    local function showPrompt()
        -- Line: 1712
        -- upvalues: self (val), PermissionsProtocol (upval), PromptType (upval), Promise (upval)
        local userEligible = self.userEligible

        if not self.voiceEnabled and not userEligible then
            return Promise.resolve()
        end

        return (self.PermissionsService:hasPermissions({PermissionsProtocol.Permissions.MICROPHONE_ACCESS})):andThen(function(a1)
            -- Line: 1719
            -- upvalues: PermissionsProtocol (upval), self (upval), PromptType (upval)
            if a1 and a1.status == PermissionsProtocol.Status.DENIED then
                self:showPrompt(PromptType.Permission)
            end
        end)
    end

    if GetFFlagEnableUniveralVoiceToasts() then
        return showPrompt()
    end

    return (self:asyncInit():andThen(function() -- Line: 1731
    end)):catch(function() -- Line: 1731; upvalues: showPrompt (val)
        return showPrompt()
    end)
end

function u686:showDataConsentToast()
    -- Line: 1737
    -- upvalues: GetFFlagSeamlessVoiceConsentToastPolicy (val), UniversalAppPolicy (val), SeamlessVoiceStatus (val)
    -- upvalues: Constants_2 (val), PromptType (val)
    local seamlessVoiceStatus, showDataConsentToast
    local v1 = self:FetchAgeVerificationOverlay()
    local v2 = false

    if GetFFlagSeamlessVoiceConsentToastPolicy() then
        v2 = UniversalAppPolicy.getAppFeaturePolicies().getDisplayCheckboxInVoiceConsent() or false
    end

    if type(v1) ~= "table" then
        showDataConsentToast = false
        seamlessVoiceStatus = SeamlessVoiceStatus.Invalid
    else
        seamlessVoiceStatus = if not v1.voiceSettings then
            SeamlessVoiceStatus.Invalid
        else
            v1.voiceSettings.seamlessVoiceStatus
        showDataConsentToast = v1.showDataConsentToast
    end

    if showDataConsentToast and v2 then
        showDataConsentToast = if type((self:_GetShowAgeVerificationOverlay())) ~= "table" then
            false
        else
            self:_GetShowAgeVerificationOverlay().showDataConsentToast
    end

    if seamlessVoiceStatus == SeamlessVoiceStatus.EnabledExistingUser and showDataConsentToast and v2 then
        self:RecordUserSeenModal(Constants_2.MODAL_IDS.DATA_CONSENT_TOAST)
        return self:showPrompt(PromptType.VoiceDataConsentOptOutToast)
    end
end

function u686:CheckAndShowNotAudiblePrompt() -- Line: 1771; upvalues: PromptType (val), Promise (val)
    if game:GetEngineFeature("VoiceChatSupported") then
        return ((self:asyncInit()):andThen(function() -- Line: 1774; upvalues: self (val), PromptType (upval)
            if UserSettings().GameSettings.MasterVolume == 0 then
                self:showPrompt(PromptType.NotAudible)
            end
        end)):catch(function() -- Line: 1780
        end)
    end

    return Promise.resolve()
end

function u686:ShowNotAudiblePromptVoiceChatVolume()
    -- Line: 1786
    -- upvalues: FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast (val)
    -- upvalues: FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider (val), Promise (val)
    -- upvalues: VoiceVolumeControlsEligibility (val), VoiceChatService (val), PromptType (val)
    if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
        and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
        if game:GetEngineFeature("VoiceChatSupported") then
            return ((self:asyncInit()):andThen(function()
                -- Line: 1796
                -- upvalues: VoiceVolumeControlsEligibility (upval), VoiceChatService (upval), self (val)
                -- upvalues: PromptType (upval)
                if 0 < UserSettings().GameSettings.MasterVolume
                    and VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
                    and UserSettings().GameSettings.VoiceChatVolume == 0 then
                    self:showPrompt(PromptType.NotAudibleVoiceChatVolume)
                end
            end)):catch(function() -- Line: 1804
            end)
        end

        return Promise.resolve()
    end

    return Promise.resolve()
end

function u686:InitialJoinFailedPrompt()
    -- Line: 1809
    -- upvalues: u98 (val), GetFFlagVoiceChatClientRewriteMasterLua (val), PromptType (val)
    u98:debug("JoinByGroupIdToken returns false")

    if not GetFFlagVoiceChatClientRewriteMasterLua then
        self:showPrompt(PromptType.Retry)
    end
end

function u686:ShowVoiceToxicityFeedbackToast() -- Line: 1816; upvalues: u98 (val), PromptType (val)
    u98:debug("Sending feedback toast")
    self:showPrompt(PromptType.VoiceToxicityFeedbackToast)
end

function u686:GetNudgeAnalyticsData() -- Line: 1821; upvalues: Players (val)
    return Players.LocalPlayer.UserId, self:GetSessionId()
end

function u686.GetInExpUpsellAnalyticsData(a1) -- Line: 1825; upvalues: EngineFeature (val), RbxAnalyticsService (val)
    local v1 = ""

    if EngineFeature then
        v1 = RbxAnalyticsService:GetPlaySessionId()
    end

    return game.GameId, game.PlaceId, v1
end

function u686:reportBanMessage(a2) -- Line: 1833; upvalues: Players (val); types: self: table, a2: string
    self.Analytics:reportBanMessageEventV2(a2, self.banReason, Players.LocalPlayer.UserId, if not self.service then "" else self.previousSessionId)
end

function u686:reportJoinVoiceUpsellEvent(a2, a3, a4)
    -- Line: 1842
    -- upvalues: RbxAnalyticsService (val), FFlagVoiceRewarmTelemetry (val)
    -- types: self: table, a2: string, a3: string?, a4: string?
    local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()

    if FFlagVoiceRewarmTelemetry then
        self.Analytics:reportJoinVoiceUpsellEvent(a2, PlaySessionId, self:UserVoiceEnabled(), a3, a4)
        return
    end

    self.Analytics:reportJoinVoiceUpsellEvent(a2, PlaySessionId, (self:UserVoiceEnabled()))
end

function u686:reportVoiceRewarmShown() -- Line: 1862
    if self.joinVoiceButtonContext == "Rewarm" and not self.hasReportedRewarmShown then
        self.hasReportedRewarmShown = true
        self.Analytics:reportVoiceRewarmShown(self:GetVoiceRewarmCookie() ~= "")
    end
end

function u686:SetAndSyncActive(a2, a3) -- Line: 1870; types: self: table, a2: userdata, a3: boolean
    self.coreVoiceManager:SetAndSyncActive(a2, a3)
end

function u686:CreateAudioDeviceData(a2) -- Line: 1874; types: self: table, a2: userdata
    return self.coreVoiceManager:CreateAudioDeviceData(a2)
end

function u686:onInstanceAdded(a2) -- Line: 1878; types: self: table, a2: userdata
    return self.coreVoiceManager:onInstanceAdded(a2)
end

function u686:UpdateAudioDeviceInputDebugger()
    -- Line: 1882
    -- upvalues: u294 (val), u98 (val), Roact (val), AudioDeviceInputDebugger (val), CoreGui (val)
    if u294 then
        if not self.voiceDebuggerInstance then
            u98:debug("Mounting AudioDeviceInput Debugger")

            self.voiceDebuggerInstance = Roact.mount(
                Roact.createElement(
                    AudioDeviceInputDebugger,
                    {instances = self.audioDevices, mutedPlayers = self.mutedPlayers}
                ),
                CoreGui,
                "RobloxVoiceChatPromptGui"
            )

            return
        end

        Roact.update(
            self.voiceDebuggerInstance,
            Roact.createElement(
                AudioDeviceInputDebugger,
                {instances = self.audioDevices, mutedPlayers = self.mutedPlayers}
            )
        )
    end
end

function u686:AddReverseNudgeToxicUser(a2, a3, a4)
    -- Line: 1906
    -- upvalues: GetFIntVoiceReverseNudgeUXDisplayTimeSeconds (val)
    -- types: self: table, a2: string
    a3(a2, "iconColorChange")

    local v1 = self.reverseNudgeToxicUserRemovalCallbacks[a2]

    if v1 ~= nil then
        task.cancel(v1)
    end

    local v2 = task.delay(
        GetFIntVoiceReverseNudgeUXDisplayTimeSeconds(),
        function() -- Line: 1920; upvalues: a4 (val), a2 (val), self (val)
            a4(a2)

            self.reverseNudgeToxicUserRemovalCallbacks[a2] = nil
        end
    )
    self.reverseNudgeToxicUserRemovalCallbacks[a2] = v2
end

function u686:onInstanceRemove(a2) -- Line: 1927; types: self: table, a2: userdata
    return self.coreVoiceManager:onInstanceRemove(a2)
end

function u686:hookupAudioDeviceInputListener() -- Line: 1931
    return self.coreVoiceManager:hookupAudioDeviceInputListener()
end

function u686:ToggleMutePlayer(a2, a3) -- Line: 1935; types: self: table, a2: number, a3: string
    return self.coreVoiceManager:ToggleMutePlayer(a2, a3)
end

function u686:MuteAll(a2, a3) -- Line: 1939; types: self: table, a2: boolean, a3: string
    return self.coreVoiceManager:MuteAll(a2, a3)
end

function u686:ToggleMuteSome(a2, a3, a4, a5)
    -- Line: 1943
    -- types: self: table, a2: table, a3: boolean, a4: string, a5: string
    return self.coreVoiceManager:ToggleMuteSome(a2, a3, a4, a5)
end

function u686.FireMuteNonFriendsEvent(a1) -- Line: 1952
    a1.mutedNonFriends:Fire()
end

function u686.EnsureCorrectMuteState(a1, a2, a3)
    -- Line: 1956
    -- upvalues: VoiceChatService (val), EngineFeature_2 (val), Players (val)
    -- types: a1: table, a2: table, a3: boolean
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5, v6 = a1, a3

    for i, j in a2, v3, v4 do
        v1 = v5.participants[tostring(j)]

        if v1 and v1.isMutedLocally ~= v6 then
            if not VoiceChatService.UseNewAudioApi then
                v5.service:SubscribePause(j, v6)
            else
                v2[j] = true
                v5.mutedPlayers[j] = v6
            end

            v1.isMutedLocally = v6
            v5.participantsUpdate:Fire(v5.participants)
        end
    end

    if VoiceChatService.UseNewAudioApi then
        v3 = nil
        v4 = nil

        for k in v5.audioDevices, v3, v4 do
            if k.Player and v2[k.Player.UserId] then
                if not EngineFeature_2 or k.Player == Players.LocalPlayer then
                    k.Active = not v6
                else
                    k.MutedByLocalUser = v6
                end
            end
        end
    end
end

function u686.FireUserAgencySelectedEvent(a1, a2) -- Line: 1988; types: a1: table, a2: boolean
    a1.userAgencySelected:Fire(a2)
end

function u686.ParticipantStateToIcon(a1, a2, a3) -- Line: 1992; upvalues: VOICE_STATE (val)
    local INACTIVE = VOICE_STATE.INACTIVE

    if not a2.subscriptionCompleted then
        INACTIVE = VOICE_STATE.CONNECTING
    elseif a2.isMutedLocally then
        INACTIVE = VOICE_STATE.LOCAL_MUTED
    elseif a2.isMuted then
        INACTIVE = VOICE_STATE.MUTED
    elseif a2.isSignalActive then
        INACTIVE = VOICE_STATE.TALKING
    end

    return getIcon(INACTIVE, a3)
end

function u686.VoiceStateToIcon(a1, a2, a3, a4) -- Line: 2007
    return getIcon(a2, a3, a4)
end

function u686.GetIcon(a1, a2, a3) -- Line: 2011
    return getIconSrc(a2, a3)
end

function u686:JoinVoice(a2)
    -- Line: 2015
    -- upvalues: FFlagVoiceRewarmTelemetry (val), FFlagVoiceRewarmGrafanaMetrics (val), u416 (val), u422 (val)
    -- upvalues: u98 (val), u458 (val), Constants_2 (val), GetFFlagNonVoiceFTUX (val), AppStorageService (val)
    -- upvalues: u360 (val), GetFFlagDisableConsentModalForExistingUsers (val), PromptType (val)
    -- upvalues: GetFFlagIntegratePhoneUpsellJoinVoice (val), GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints (val)
    -- upvalues: getOverlayStore (val), OverlayTypes (val), SocialUpsellType (val), Enum_2 (val)
    local InExpUpsellAnalyticsData_2, InExpUpsellAnalyticsData_3, InExpUpsellAnalyticsData_4, VARIANT3,
        joinVoiceButtonContext, showVoiceInExperienceUpsellVariant, v1, v2, v3, v4, v5
    local dispatch = 0

    while true do
        if dispatch < 37 then
            if dispatch < 18 then
                if dispatch < 9 then
                    if dispatch < 4 then
                        if dispatch < 2 then
                            if dispatch < 1 then
                                joinVoiceButtonContext = nil
                                v1 = nil
                                dispatch = if not FFlagVoiceRewarmTelemetry then 2 else 1
                            else
                                joinVoiceButtonContext = self.joinVoiceButtonContext
                                self.joinVoiceButtonContext = nil
                                dispatch = 2
                            end
                        elseif dispatch < 3 then
                            v2 = nil
                            dispatch = if not FFlagVoiceRewarmGrafanaMetrics then 7 else 3
                        else
                            dispatch = if joinVoiceButtonContext ~= "Rewarm" then 7 else 4
                        end
                    elseif dispatch < 6 then
                        if dispatch < 5 then
                            dispatch = if self:GetVoiceRewarmCookie() ~= "" then 6 else 5
                        else
                            v2 = false
                            dispatch = 7
                        end
                    elseif dispatch < 7 then
                        v2 = true
                        dispatch = 7
                    else
                        dispatch = if dispatch < 8 then
                            if not u416 then 10 else 8
                        else
                            if u422 then 10 else 9
                    end
                elseif dispatch < 13 then
                    if dispatch < 11 then
                        if dispatch < 10 then
                            u98:debug("Consuming voice re-warm cookie on JoinVoice")
                            self:SetVoiceRewarmCookie("true")

                            dispatch = 10
                        else
                            v3 = self:FetchAgeVerificationOverlay()
                            dispatch = if not u458 then 14 else 11
                        end
                    elseif dispatch < 12 then
                        dispatch = if type(v3) ~= "table" then 13 else 12
                    else
                        showVoiceInExperienceUpsellVariant = v3.showVoiceInExperienceUpsellVariant
                        dispatch = 15
                    end
                elseif dispatch < 15 then
                    showVoiceInExperienceUpsellVariant = if dispatch < 14 then
                        nil
                    else
                        v3.showVoiceInExperienceUpsellVariant
                    dispatch = 15
                elseif dispatch < 16 then
                    VARIANT3 = showVoiceInExperienceUpsellVariant
                    dispatch = if VARIANT3 then 17 else 16
                elseif dispatch < 17 then
                    VARIANT3 = Constants_2.IN_EXP_UPSELL_VARIANT.VARIANT3
                    dispatch = 17
                else
                    v4 = VARIANT3
                    dispatch = if FFlagVoiceRewarmTelemetry then 19 else 18
                end
            elseif dispatch < 27 then
                if dispatch < 22 then
                    if dispatch < 20 then
                        if dispatch < 19 then
                            self.Analytics:reportJoinVoiceButtonEvent("clicked", (self:GetInExpUpsellAnalyticsData()))

                            dispatch = 19
                        else
                            dispatch = if not self.previousGroupId then 23 else 20
                        end
                    elseif dispatch < 21 then
                        dispatch = if not FFlagVoiceRewarmTelemetry then 22 else 21
                    else
                        v1 = "RejoinPreviousChannel"
                        dispatch = 22
                    end
                elseif dispatch < 24 then
                    if dispatch < 23 then
                        self:RejoinPreviousChannel()
                        self:showJoinVoicePrompt()
                        self:ShowVoiceUI()
                        self:SetVoiceConnectCookieValue(true)

                        dispatch = 67
                    else
                        dispatch = if not GetFFlagNonVoiceFTUX() then 28 else 24
                    end
                elseif dispatch < 25 then
                    dispatch = if not self.isShowingFTUX then 28 else 25
                elseif dispatch < 26 then
                    dispatch = if not FFlagVoiceRewarmTelemetry then 27 else 26
                else
                    v1 = "ExitFtux"
                    dispatch = 27
                end
            elseif dispatch < 32 then
                if dispatch < 29 then
                    if dispatch < 28 then
                        self:HideFTUX(AppStorageService)

                        dispatch = 67
                    else
                        dispatch = if not self.deniedMicPermissions then 32 else 29
                    end
                elseif dispatch < 30 then
                    dispatch = if not FFlagVoiceRewarmTelemetry then 31 else 30
                elseif dispatch < 31 then
                    v1 = "MicPermissionPrompt"
                    dispatch = 31
                else
                    self:CheckAndShowPermissionPrompt()

                    dispatch = 67
                end
            elseif dispatch < 34 then
                dispatch = if dispatch < 33 then
                    if not self:UserVoiceEnabled() then 37 else 33
                else
                    if not FFlagVoiceRewarmTelemetry then 35 else 34
            elseif dispatch < 35 then
                v1 = "FirstJoinSession"
                dispatch = 35
            elseif dispatch < 36 then
                self.isInitialJoin = true
                self.attemptVoiceRejoin:Fire()

                dispatch = if not self:IsNewSeamlessVoiceUserDisconnect() then 67 else 36
            else
                self:SetVoiceConnectCookieValue(true)
                self:SetNewUserFTUXCookieValue(true)

                dispatch = 67
            end
        elseif dispatch < 56 then
            if dispatch < 46 then
                if dispatch < 41 then
                    dispatch = if dispatch < 39 then
                        if dispatch < 38 then
                            if not u360 then 39 else 38
                        else
                            if self:UserOnlyEligibleForVoiceViaOverlay() then 40 else 39
                    else
                        if dispatch < 40 then
                            if not self:UserOnlyEligibleForVoice() then 46 else 40
                        else
                            if not FFlagVoiceRewarmTelemetry then 42 else 41
                elseif dispatch < 43 then
                    if dispatch < 42 then
                        v1 = "ConsentModal"
                        dispatch = 42
                    else
                        dispatch = if not GetFFlagDisableConsentModalForExistingUsers() then 45 else 43
                    end
                elseif dispatch < 44 then
                    dispatch = if not self:IsSeamlessVoice() then 45 else 44
                else
                    if dispatch < 45 then
                        self:EnableVoice()
                    else
                        self:SetInExpUpsellEntrypoint(Constants_2.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE)
                        self:showPrompt((self:GetInExpUpsellPromptFromEnum(v4)))
                    end

                    dispatch = 67
                end
            elseif dispatch < 51 then
                if dispatch < 48 then
                    dispatch = if dispatch < 47 then
                        if not self:EligibleForAgeCheckToast() then 50 else 47
                    else
                        if not FFlagVoiceRewarmTelemetry then 49 else 48
                elseif dispatch < 49 then
                    v1 = "AgeCheckToast"
                    dispatch = 49
                elseif dispatch < 50 then
                    self:showPrompt(PromptType.AgeCheckForVoiceToast)

                    dispatch = 67
                else
                    dispatch = if not GetFFlagIntegratePhoneUpsellJoinVoice() then 59 else 51
                end
            elseif dispatch < 53 then
                dispatch = if dispatch < 52 then
                    if not GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints() then 59 else 52
                else
                    if self:UserVoiceEnabled() then 59 else 53
            elseif dispatch < 54 then
                dispatch = if (self:FetchPhoneVerificationUpsell(Constants_2.IN_EXP_PHONE_UPSELL_IXP_LAYER))
                    ~= Constants_2.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                    59
                else
                    54
            elseif dispatch < 55 then
                dispatch = if not FFlagVoiceRewarmTelemetry then 56 else 55
            else
                v1 = "PhoneUpsell"
                dispatch = 56
            end
        elseif dispatch < 65 then
            if dispatch < 60 then
                if dispatch < 58 then
                    if dispatch < 57 then
                        dispatch = if not a2 then 58 else 57
                    else
                        a2:SetVisibility(false, true)

                        dispatch = 58
                    end
                elseif dispatch < 59 then
                    self:ShowInExperiencePhoneVoiceUpsell(Constants_2.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE, Constants_2.IN_EXP_PHONE_UPSELL_IXP_LAYER)

                    dispatch = 67
                else
                    dispatch = if not self:EligibleForFaeUpsell() then 67 else 60
                end
            elseif dispatch < 62 then
                if dispatch < 61 then
                    dispatch = if not FFlagVoiceRewarmTelemetry then 62 else 61
                else
                    v1 = "FaeUpsell"
                    dispatch = 62
                end
            elseif dispatch < 63 then
                dispatch = if self.pendingConnectionSource ~= nil then 64 else 63
            elseif dispatch < 64 then
                self.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
                dispatch = 64
            else
                self.coreVoiceManager:OptUserToJoinVoice()

                v5 = getOverlayStore(false)
                dispatch = if FFlagVoiceRewarmTelemetry then 66 else 65
            end
        elseif dispatch < 70 then
            if dispatch < 67 then
                if dispatch < 66 then
                    self:reportJoinVoiceUpsellEvent("Click")

                    dispatch = 66
                else
                    v5.setCurrentOverlay(
                        OverlayTypes.SocialUpsell,
                        {
                            upsellType = SocialUpsellType.FacialAgeEstimation,
                            data = {
                                isInExperience = true,
                                isPhase2 = true,
                                upsellEntrySurface = Enum_2.UpsellEntrySurfaceType.InExperienceVoiceChatIcon,
                                upsellEntryComponent = Enum_2.UpsellComponent.Modal,
                                upsellPurpose = Enum_2.UpsellStage.Fae,
                            },
                        }
                    )

                    dispatch = 67
                end
            elseif dispatch < 68 then
                dispatch = if not FFlagVoiceRewarmTelemetry then 69 else 68
            elseif dispatch < 69 then
                InExpUpsellAnalyticsData_2, InExpUpsellAnalyticsData_3, InExpUpsellAnalyticsData_4 = self:GetInExpUpsellAnalyticsData()
                self.Analytics:reportJoinVoiceButtonEvent("clicked", InExpUpsellAnalyticsData_2, InExpUpsellAnalyticsData_3, InExpUpsellAnalyticsData_4, joinVoiceButtonContext, v1)
                self:reportJoinVoiceUpsellEvent("Click", joinVoiceButtonContext, v1)

                dispatch = 69
            else
                dispatch = if not FFlagVoiceRewarmGrafanaMetrics then 72 else 70
            end
        elseif dispatch < 72 then
            if dispatch < 71 then
                dispatch = if v2 == nil then 72 else 71
            else
                self.Analytics:reportVoiceRewarmClicked(v2, v1)

                dispatch = 72
            end
        elseif dispatch < 73 then
            dispatch = if not self:IsSeamlessVoice() then 74 else 73
        else
            if not (dispatch < 74) then
                return
            end

            task.spawn(function() -- Line: 2152; upvalues: self (val)
                self.coreVoiceManager:PostUserVoiceConnectionStatus(true)
            end)

            dispatch = 74
        end
    end
end

function u686:_applyJoinIntentWithoutVoice() -- Line: 2160
    if self:ShouldShowJoinVoice() then
        return
    end

    self.coreVoiceManager.hasOptedToJoinVoiceOnAgeVerification = false
    self.ageCheckEndedWithoutVoice:Fire()

    local MicManager = self:GetMicManager()

    if MicManager and 0 < (MicManager:GetConsumerCount()) then
        MicManager:SetMicActiveForAllConsumers(true, "AgeCheckJoinIntent")
    end
end

function u686:EligibleForFaeUpsell()
    -- Line: 2173
    -- upvalues: FFlagTestDeviceForFAEUpsell (val), deviceMeetsRequirementsForFAE (val)
    local v1 = self.coreVoiceManager:EligibleForFaeUpsell()

    if v1 then
        v1 = self.AvatarChatService:deviceMeetsRequirementsForFeature(Enum.DeviceFeatureType.InExperienceFAE)

        if v1 then
            if FFlagTestDeviceForFAEUpsell then
                return (deviceMeetsRequirementsForFAE())
            end

            v1 = true
        end
    end

    return v1
end

function u686:EligibleForAgeCheckToast() -- Line: 2179
    return self.coreVoiceManager:EligibleForAgeCheckToast()
end

function u686:ShouldShowJoinVoice()
    -- Line: 2184
    -- upvalues: FFlagVoiceRewarmTelemetry (val), VoiceChatCore (val), u416 (val), u422 (val), u464 (val)
    -- upvalues: GetFFlagIntegratePhoneUpsellJoinVoice (val), GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints (val)
    -- upvalues: Constants_2 (val)
    local v1, v2, v3

    if not FFlagVoiceRewarmTelemetry then
        if not self:EligibleForFaeUpsell() then
            if self:HasSeamlessVoiceFeature(VoiceChatCore.Constants.SeamlessVoiceFeatures.InitialJoinVoice)
                and self:GetVoiceConnectCookie() == "" then
                return true
            end

            if u416 then
                if if not u422 then self:GetVoiceRewarmCookie() == "" else self:ShouldRewarmUser() then
                    if self:VoiceChatEnded() then
                        return true
                    end
                end
            end

            v1 = self

            if v1:EligibleForAgeCheckToast() then
                if u464 then
                    v1.joinVoiceButtonContext = "AgeCheckToast"
                end

                return true
            end

            v2 = v1:UserInInExperienceUpsellTreatment()
            v3 = v1:UserOnlyEligibleForVoice() or v1:UserVoiceEnabled()

            if GetFFlagIntegratePhoneUpsellJoinVoice()
                and GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints()
                and not v3
                and not v1:UserVoiceEnabled()
                and (v1:FetchPhoneVerificationUpsell(Constants_2.IN_EXP_PHONE_UPSELL_IXP_LAYER))
                    == Constants_2.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                if u464 then
                    v1.joinVoiceButtonContext = "PhoneUpsell"
                end

                return true
            end

            if u464 and v2 and v3 then
                v1.joinVoiceButtonContext = "InExpUpsell"
            end

            return v2 and v3
        end

        return true
    end

    if self:EligibleForFaeUpsell() then
        self.joinVoiceButtonContext = "FaeUpsell"
        return true
    end

    if self:HasSeamlessVoiceFeature(VoiceChatCore.Constants.SeamlessVoiceFeatures.InitialJoinVoice)
        and self:GetVoiceConnectCookie() == "" then
        self.joinVoiceButtonContext = "VoiceFtux"
        return true
    end

    if u416 then
        if if not u422 then self:GetVoiceRewarmCookie() == "" else self:ShouldRewarmUser() then
            if self:GetVoiceConnectCookie() == "false" then
                if self:UserVoiceEnabled() then
                    self.joinVoiceButtonContext = "Rewarm"
                    return true
                end
            end
        end
    end

    v1 = self

    if v1:EligibleForAgeCheckToast() then
        if u464 then
            v1.joinVoiceButtonContext = "AgeCheckToast"
        end

        return true
    end

    v2 = v1:UserInInExperienceUpsellTreatment()
    v3 = v1:UserOnlyEligibleForVoice() or v1:UserVoiceEnabled()

    if GetFFlagIntegratePhoneUpsellJoinVoice()
        and GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints()
        and not v3
        and not v1:UserVoiceEnabled()
        and (v1:FetchPhoneVerificationUpsell(Constants_2.IN_EXP_PHONE_UPSELL_IXP_LAYER))
            == Constants_2.PHONE_UPSELL_VALUE_PROP.VoiceChat then
        if u464 then
            v1.joinVoiceButtonContext = "PhoneUpsell"
        end

        return true
    end

    if u464 and v2 and v3 then
        v1.joinVoiceButtonContext = "InExpUpsell"
    end

    return v2 and v3
end

function u686:ShouldShowJoinVoiceOnDisconnect() -- Line: 2257
    return self.coreVoiceManager:ShouldShowJoinVoiceOnDisconnect()
end

function u686:IsSeamlessVoice()
    -- Line: 2261
    -- upvalues: GetFFlagCheckUniversePlaceBeforeSuspending (val), u98 (val), SeamlessVoiceStatus (val)
    if GetFFlagCheckUniversePlaceBeforeSuspending() then
        return self.coreVoiceManager:IsSeamlessVoice()
    end

    local v1 = self:FetchAgeVerificationOverlay()

    if v1 and v1.voiceSettings then
        local seamlessVoiceStatus = v1.voiceSettings.seamlessVoiceStatus
        local v2 = true

        if seamlessVoiceStatus ~= SeamlessVoiceStatus.EnabledExistingUser then
            v2 = seamlessVoiceStatus == SeamlessVoiceStatus.EnabledNewUser
        end

        return v2
    end

    u98:error("VoiceChatServiceManager:IsSeamlessVoice() - ageVerificationOverlayData or voiceSettings is nil")

    return false
end

function u686:HasSeamlessVoiceFeature(a2) -- Line: 2277
    return self.coreVoiceManager:HasSeamlessVoiceFeature(a2)
end

function u686:IsNewSeamlessVoiceUserDisconnect() -- Line: 2281
    return self.coreVoiceManager:IsNewSeamlessVoiceUserDisconnect()
end

function u686:GetConnectDisconnectButtonAnalyticsData(a2)
    -- Line: 2285
    -- upvalues: EngineFeature (val), RbxAnalyticsService (val)
    -- types: self: table, a2: boolean
    local v1 = ""

    if EngineFeature then
        v1 = RbxAnalyticsService:GetPlaySessionId()
    end

    local v2 = {game.GameId, game.PlaceId, v1}

    if a2 and self:getService() then
        table.insert(v2, (self:GetSessionId()))
    end

    return unpack(v2)
end

function u686:GetConnectDisconnectAnalyticsData()
    -- Line: 2297
    -- upvalues: EngineFeature (val), RbxAnalyticsService (val), GetFFlagNonVoiceFTUX (val), default (val)
    local v1 = {}
    local v2 = ""

    if EngineFeature then
        v2 = RbxAnalyticsService:GetPlaySessionId()
    end

    v1.universeId = game.GameId
    v1.placeId = game.PlaceId
    v1.playSessionId = v2

    if not GetFFlagNonVoiceFTUX() then
        v1.voiceSessionId = self:GetSessionId()
    else
        v1.voiceSessionId = if not self.service then "" else self:GetSessionId()
    end

    v1.durationTimestamp = default:getTimestamp()

    return v1
end

function u686:Leave() -- Line: 2317; upvalues: GetFFlagVoiceChatClientRewriteMasterLua (val)
    self:ensureInitialized("leave")
    self:SetVoiceConnectCookieValue(false)
    self.Analytics:reportConnectDisconnectEvents("voiceDisconnectEvent", (self:GetConnectDisconnectAnalyticsData()))

    local GroupId = self.service:GetGroupId()
    local v1 = self.service:IsPublishPaused()

    if not GetFFlagVoiceChatClientRewriteMasterLua() then
        self.service:Leave()
    else
        local VoiceChatService = game:GetService("VoiceChatService")

        if VoiceChatService then
            VoiceChatService:leaveVoice()
        end
    end

    self:HideVoiceUI()

    self.previousGroupId = GroupId
    self.previousMutedState = v1

    if self:IsSeamlessVoice() then
        task.spawn(function() -- Line: 2335; upvalues: self (val)
            self.coreVoiceManager:PostUserVoiceConnectionStatus(false)
        end)
    end
end

function u686.GetVoiceToggleDisplayState(a1, a2) -- Line: 2345
    local VoiceChatState_2
    local VoiceChatState = Enum.VoiceChatState

    if (if a2 == nil then if not a1.service then nil else a1.service.VoiceChatState else a2)
        == VoiceChatState.Joined then
        return "Connected"
    end

    if VoiceChatState_2 ~= nil
        and VoiceChatState_2 ~= VoiceChatState.Ended
        and VoiceChatState_2 ~= VoiceChatState.Failed
        and VoiceChatState_2 ~= VoiceChatState.Idle then
        return nil
    end

    return "Disconnected"
end

function u686.UserToggleVoice(a1, a2)
    -- Line: 2368
    -- upvalues: FFlagVoiceRewarmTelemetry (val), Constants_2 (val)
    -- types: a1: table, a2: boolean
    local ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2,
        ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4, v1, v2
    local VoiceChatState = Enum.VoiceChatState
    local VoiceChatState_2 = if not a1.service then nil else a1.service.VoiceChatState

    if a2 then
        if VoiceChatState_2 ~= VoiceChatState.Joined
            and VoiceChatState_2 ~= VoiceChatState.Joining
            and VoiceChatState_2 ~= VoiceChatState.JoiningRetry then
            v2, v1 = a2, a1

            if not FFlagVoiceRewarmTelemetry then
                v1.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("clicked", (v1:GetConnectDisconnectButtonAnalyticsData(v2)))
            else
                ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2,
                    ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4 = v1:GetConnectDisconnectButtonAnalyticsData(v2)
                v1.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("clicked", ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2, ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4, v1.joinVoiceButtonContext)
            end

            if v2 then
                v1.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
                v1:JoinVoice()

                return
            end

            v1.pendingDisconnectReason = Constants_2.VOICE_DISCONNECT_REASON.USER_DISCONNECT
            v1:Leave()

            return
        end

        return
    end

    if VoiceChatState_2 ~= nil
        and not a1:VoiceChatEnded()
        and VoiceChatState_2 ~= VoiceChatState.Failed then
        v2, v1 = a2, a1

        if not FFlagVoiceRewarmTelemetry then
            v1.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("clicked", (v1:GetConnectDisconnectButtonAnalyticsData(v2)))
        else
            ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2,
                ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4 = v1:GetConnectDisconnectButtonAnalyticsData(v2)
            v1.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("clicked", ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2, ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4, v1.joinVoiceButtonContext)
        end

        if v2 then
            v1.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
            v1:JoinVoice()

            return
        end

        v1.pendingDisconnectReason = Constants_2.VOICE_DISCONNECT_REASON.USER_DISCONNECT
        v1:Leave()
    end
end

function u686.GetVoiceStateFromEnum(a1, a2) -- Line: 2410; upvalues: u875 (ref), VOICE_STATE (val)
    if not u875[a2] then
        local v1 = {}
        v1[Enum.VoiceChatState.Idle] = VOICE_STATE.HIDDEN
        v1[Enum.VoiceChatState.Joining] = VOICE_STATE.CONNECTING
        v1[Enum.VoiceChatState.JoiningRetry] = VOICE_STATE.CONNECTING
        v1[Enum.VoiceChatState.Joined] = VOICE_STATE.MUTED
        v1[Enum.VoiceChatState.Leaving] = VOICE_STATE.MUTED
        v1[Enum.VoiceChatState.Ended] = VOICE_STATE.HIDDEN
        v1[Enum.VoiceChatState.Failed] = VOICE_STATE.ERROR
        u875 = v1
    end

    return u875[a2]
end

function u686.GetInExpUpsellPromptFromEnum(a1, a2) -- Line: 2430; upvalues: u876 (val); types: a1: table, a2: string
    return u876[a2]
end

function u686:getRecentUsersInteractionData() -- Line: 2435
    return self.coreVoiceManager:getRecentUsersInteractionData()
end

function u686:_setRecentUserState(a2, a3) -- Line: 2439
    return self.coreVoiceManager:_setRecentUserState(a2, a3)
end

function u686:_updateRecentUsersInteractionData() -- Line: 2443
    return self.coreVoiceManager:_updateRecentUsersInteractionData()
end

function u686:SetupParticipantListeners() -- Line: 2447
    return self.coreVoiceManager:SetupParticipantListeners()
end

function u686:Disconnect()
    -- Line: 2451
    -- upvalues: FFlagProactiveVoiceRestrictionsUFR (val), FFlagReactiveVoiceRestrictionsUFR (val)
    if FFlagProactiveVoiceRestrictionsUFR then
        self.voiceRestrictionController.dispose()
    end

    if FFlagProactiveVoiceRestrictionsUFR and FFlagReactiveVoiceRestrictionsUFR then
        self.voiceInterventionConnection:disconnect()
    end

    self.coreVoiceManager:Disconnect()
    self.coreVoiceManager:unsubscribeAll()
end

function u686:GetSendMuteEvent() -- Line: 2462
    return self.coreVoiceManager:GetSendMuteEvent()
end

function u686:ToggleMic(a2) -- Line: 2467; types: self: table, a2: string?
    return self.coreVoiceManager:ToggleMic(a2)
end

function u686:SubscribeRetry(a2) -- Line: 2471; upvalues: u98 (val); types: self: table, a2: number
    self:ensureInitialized("subscribe retry")
    u98:debug("Attempting to retry connection to user: {}", "..." .. (string.sub(tostring(a2), -4)))
    self.service:SubscribeRetry(a2)
end

function u686:JoinByGroupIdToken(a2, a3) -- Line: 2477
    return self.coreVoiceManager:JoinByGroupIdToken(a2, a3)
end

function u686:RejoinPreviousChannel()
    -- Line: 2481
    -- upvalues: u98 (val), GetFFlagVoiceChatClientRewriteMasterLua (val), u434 (val), Constants_2 (val)
    local previousGroupId = self.previousGroupId
    local previousMutedState = self.previousMutedState

    u98:debug("Rejoining previous channel {} with mute status {}", previousGroupId, previousMutedState)

    pcall(function()
        -- Line: 2486
        -- upvalues: GetFFlagVoiceChatClientRewriteMasterLua (upval), self (val), u434 (upval), Constants_2 (upval)
        -- upvalues: previousGroupId (val), previousMutedState (val)
        if GetFFlagVoiceChatClientRewriteMasterLua() then
            self.coreVoiceManager:RejoinVoice()

            local ConnectDisconnectAnalyticsData = self:GetConnectDisconnectAnalyticsData()
            ConnectDisconnectAnalyticsData.connectionSource = self.pendingConnectionSource
            self.pendingConnectionSource = nil

            self.Analytics:reportConnectDisconnectEvents("voiceConnectEvent", ConnectDisconnectAnalyticsData)

            if u434 then
                local Analytics

                for k, n in Constants_2.VOICE_CONNECTION_SOURCE do
                    if n == ConnectDisconnectAnalyticsData.connectionSource then
                        self.Analytics:reportVoiceConnected(k)

                        self.voiceConnectEventReportedForActiveSession = true

                        return
                    end
                end

                Analytics:reportVoiceConnected(nil)
            end

            self.voiceConnectEventReportedForActiveSession = true

            return
        end

        if previousGroupId and previousGroupId ~= "" then
            self.service:Leave()

            if not self.service:JoinByGroupIdToken(previousGroupId, previousMutedState, true) then
                self:InitialJoinFailedPrompt()
                return
            end

            local ConnectDisconnectAnalyticsData_2 = self:GetConnectDisconnectAnalyticsData()
            ConnectDisconnectAnalyticsData_2.connectionSource = self.pendingConnectionSource
            self.pendingConnectionSource = nil

            self.Analytics:reportConnectDisconnectEvents("voiceConnectEvent", ConnectDisconnectAnalyticsData_2)

            if u434 then
                local Analytics_2

                for i, j in Constants_2.VOICE_CONNECTION_SOURCE do
                    if j == ConnectDisconnectAnalyticsData_2.connectionSource then
                        self.Analytics:reportVoiceConnected(i)

                        self.voiceConnectEventReportedForActiveSession = true

                        return
                    end
                end

                Analytics_2:reportVoiceConnected(nil)
            end

            self.voiceConnectEventReportedForActiveSession = true
        end
    end)
end

function u686.SwitchDevice(a1, a2, a3, a4)
    -- Line: 2522
    -- upvalues: VOICE_CHAT_DEVICE_TYPE (val), SoundService (val), u98 (val)
    if a2 == VOICE_CHAT_DEVICE_TYPE.Input then
        SoundService:SetInputDevice(a3, a4)
        u98:info("[InputDeviceSelection] Setting SS Mic Device To {} {}", a3, a4)

        return
    end

    SoundService:SetOutputDevice(a3, a4)
    u98:info("[OutputDeviceSelection] Setting SS Speaker Device To {} {}", a3, a4)
end

function u686.GetDevices(a1, a2) -- Line: 2532; upvalues: VOICE_CHAT_DEVICE_TYPE (val), SoundService (val)
    local success, err, v1, v2 = pcall(function()
        -- Line: 2533
        -- upvalues: a2 (val), VOICE_CHAT_DEVICE_TYPE (upval), SoundService (upval)
        if a2 == VOICE_CHAT_DEVICE_TYPE.Input then
            return SoundService:GetInputDevices()
        end

        return SoundService:GetOutputDevices()
    end)
    return success, err, v1, v2
end

function u686.VoiceChatAvailable(a1)
    -- Line: 2544
    -- upvalues: MIN_VOICE_CHAT_API_VERSION (val), VOICE_CHAT_AVAILABILITY (val)
    local service = a1.service

    if a1.available == nil and service then
        a1.version = service:GetVoiceChatApiVersion()

        if MIN_VOICE_CHAT_API_VERSION <= a1.version then
            a1.available = service:GetVoiceChatAvailable()

            while a1.available == VOICE_CHAT_AVAILABILITY.Checking do
                wait(1)

                a1.available = service:GetVoiceChatAvailable()
            end
        end
    end

    if not service then
        return false
    end

    local v1 = false

    if MIN_VOICE_CHAT_API_VERSION <= a1.version then
        v1 = a1.available == VOICE_CHAT_AVAILABILITY.Available
    end

    return v1
end

function u686:VoiceChatEnded() -- Line: 2564; upvalues: u348 (val)
    if not self.service then
        return true
    end

    local VoiceChatState = self.service.VoiceChatState

    if u348 then
        return VoiceChatState == Enum.VoiceChatState.Ended
    end

    local v1 = true

    if VoiceChatState ~= Enum.VoiceChatState.Ended then
        v1 = VoiceChatState == Enum.VoiceChatState.Idle
    end

    return v1
end

function u686.UnmountPrompt(a1) -- Line: 2576; upvalues: Roact (val)
    if a1.voiceChatPromptInstance ~= nil then
        Roact.unmount(a1.voiceChatPromptInstance)

        a1.voiceChatPromptInstance = nil
    end
end

u686.default = u686.new(v12.default, nil, HttpRbxApiService, PermissionsProtocol.default, v9:GetAfterBlockedStatusChangedEvent())

return u686