-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.CoreVoiceManager
-- Decompile time: 628.26 ms

local RunService = game:GetService("RunService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local SoundService = game:GetService("SoundService")
local VoiceChatService = game:GetService("VoiceChatService")
local HttpService = game:GetService("HttpService")
local FFlagUseAudioDeviceInputAddedSignal = require(Parent_2.SharedFlags).FFlagUseAudioDeviceInputAddedSignal
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local AppStorageService = game:GetService("AppStorageService")
local NotificationService = game:GetService("NotificationService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local IXPServiceWrapper = require(Parent_2.IXPServiceWrapper).IXPServiceWrapper
local Players_2 = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local AdService = game:GetService("AdService")
local Chat = game:GetService("Chat")
local Constants = require(script.Parent.Constants)
local Utils = require(script.Parent.Utils)
local Flags = script.Parent.Flags
local Analytics = require(script.Parent.Analytics)
local Requests = script.Parent.Requests
local Promise = require(Parent_2.Promise)
local Cryo = require(Parent_2.Cryo)
local default = require(Parent_2.CallProtocol).CallProtocol.default
local Enums = require(Parent_2.CallProtocol).Enums
local PermissionsProtocol = require(Parent_2.PermissionsProtocol).PermissionsProtocol
local BlockingUtility = require(Parent_2.BlockingUtility)
local CoreGui = game:GetService("CoreGui")
local u147 = (require(Parent_2.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local u153 = game:DefineFastFlag("StringKeyFixForParticipantsTable", false)
local u159 = game:DefineFastFlag("ConsoleVoiceIXPEnabled", false)
local FFlagExpChatDictation = require(Parent_2.SharedFlags).FFlagExpChatDictation
local FFlagMicIndicatorRequiresVoiceDevice = require(Parent_2.SharedFlags).FFlagMicIndicatorRequiresVoiceDevice
local FFlagFindVoiceChatDeviceByTag = require(Flags.FFlagFindVoiceChatDeviceByTag)
local FFlagFaeEnablesVoiceDevice = require(Parent_2.SharedFlags).FFlagFaeEnablesVoiceDevice
local FFlagAgeCheckJoinIntentUnmutes = require(Parent_2.SharedFlags).FFlagAgeCheckJoinIntentUnmutes
local FFlagHideMicWhileJoinVoiceShown = require(Parent_2.SharedFlags).FFlagHideMicWhileJoinVoiceShown
local u188 = game:DefineFastString("ConsoleVoiceIXPLayerName", "User.Communication.ConsoleVoice")
local u194 = game:DefineFastString("ConsoleVoiceEnabledIXPLayerValue", "ConsoleVoiceEnabled")
local v1 = game:DefineFastFlag("SendVoiceCapturedDuringVideoCaptureEvent", false)

game:DefineFastInt("VoiceRewarmReArmCount", 0)

local function findLocalVoiceChatAudioDeviceInput(a1)
    -- Line: 65
    -- upvalues: Utils (val), VoiceChatService (val)
    -- types: a1: userdata
    if Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then
        return Utils.findVoiceChatAudioDeviceInput(a1)
    end

    return a1:FindFirstChildOfClass("AudioDeviceInput")
end

local function isLocalVoiceChatAudioDeviceInput(a1)
    -- Line: 72
    -- upvalues: Players (val), Utils (val), VoiceChatService (val)
    -- types: a1: userdata
    if a1.Player ~= Players.LocalPlayer then
        return false
    end

    return not Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService)
        or Utils.isVoiceChatAudioDeviceInput(a1)
end

local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice = require(Parent_2.SharedFlags).GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local GetFFlagLuaConsumePlayerModerated = require(Flags.GetFFlagLuaConsumePlayerModerated)
local GetFFlagLocalMutedNilFix = require(Parent_2.SharedFlags).GetFFlagLocalMutedNilFix
local GetFFlagEnableVoiceReverseNudge = require(Flags.GetFFlagEnableVoiceReverseNudge)
local GetFFlagClearUserFromRecentVoiceDataOnLeave = require(Flags.GetFFlagClearUserFromRecentVoiceDataOnLeave)
local GetFIntVoiceUsersInteractionExpiryTimeSeconds = require(Flags.GetFIntVoiceUsersInteractionExpiryTimeSeconds)
local GetFFlagAvatarChatServiceEnabled = require(Parent_2.SharedFlags).GetFFlagAvatarChatServiceEnabled
local GetFFlagVoiceChatServiceManagerUseAvatarChat = require(Flags.GetFFlagVoiceChatServiceManagerUseAvatarChat)
local GetFFlagJoinWithoutMicPermissions = require(Parent_2.SharedFlags).GetFFlagJoinWithoutMicPermissions
local GetFFlagBatchVoiceParticipantsUpdates = require(Flags.GetFFlagBatchVoiceParticipantsUpdates)
local GetFIntThrottleParticipantsUpdateMs = require(Flags.GetFIntThrottleParticipantsUpdateMs)
local GetFFlagSeamlessVoiceFTUX = require(Parent_2.SharedFlags).GetFFlagSeamlessVoiceFTUX
local GetFFlagEnableFtuxExitOnMuteToggle = require(Flags.GetFFlagEnableFtuxExitOnMuteToggle)
local GetFFlagEnableSeamlessVoiceFeature = require(Flags.GetFFlagEnableSeamlessVoiceFeature)
local GetFFlagFixGetPlayerByUserIdStringCast = require(Flags.GetFFlagFixGetPlayerByUserIdStringCast)
local u263 = require(Parent_2.SharedFlags).GetFFlagDebugShowAudioDeviceInputDebugger()
local u269 = game:DefineFastString("VoicePerformanceThrottlingIXPLayerName", "Voice.Performance")
local u275 = game:DefineFastString("ThrottleParticipantsUpdateIXPLayerValue", "ThrottleParticipantsUpdate")
local u279 = require(Flags.GetFFlagUseAudioAnalyzerForLocalMetering2)()
local u285 = game:DefineFastFlag("StopModerationConnectionOnLeave", false)
local EngineFeature = game:GetEngineFeature("VoiceVolumeControlsApplyGameSettingsVoiceVolume")
local u296 = game:DefineFastFlag("VoiceVolumeControlsEnableVoiceVolumeEligibilityTelemetry", false)
local u300 = require(Flags.GetFFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry)()
local VoiceVolumeControlsEligibility = require(Parent.VoiceVolumeControlsEligibility)
local EngineFeature_2 = game:GetEngineFeature("EnableMutedByLocalUser")
local u314 = game:DefineFastFlag("VoiceChatMuteAllSyncMutedPlayers", false)
local EngineFeature_3 = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFFlagEnableVoiceChatMuteForVideoCaptures = require(Parent_2.SharedFlags).GetFFlagEnableVoiceChatMuteForVideoCaptures
local u326 = v1

if u326 then
    u326 = GetFFlagEnableVoiceChatMuteForVideoCaptures()
end

local GetFFlagDebugVoiceChatMicPermissionCliBypass = require(Flags.GetFFlagDebugVoiceChatMicPermissionCliBypass)
local GetFFlagEnableVoiceSignal = require(Parent_2.SharedFlags).GetFFlagEnableVoiceSignal
local GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints = require(Parent_2.SharedFlags).GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints
local GetFFlagVoiceChatClientRewriteMasterLua = require(Parent_2.SharedFlags).GetFFlagVoiceChatClientRewriteMasterLua
local GetFFlagCheckUniversePlaceBeforeSuspending = require(Parent_2.SharedFlags).GetFFlagCheckUniversePlaceBeforeSuspending
local FFlagEnablePartyVoiceChangersInLua = require(Parent_2.SharedFlags).FFlagEnablePartyVoiceChangersInLua
local FFlagReactiveVoiceRestrictionsUFR = require(Parent_2.SharedFlags).FFlagReactiveVoiceRestrictionsUFR
local FFlagSkipVoiceInTeamCreateViewer = require(Flags.FFlagSkipVoiceInTeamCreateViewer)
local GetFFlagCoreMicManagerRefactor = require(Flags.GetFFlagCoreMicManagerRefactor)
local GetFFlagMicConsumerRegistry = require(Flags.GetFFlagMicConsumerRegistry)
local FFlagMicSyncVoiceDeviceAcrossRejoin = require(Flags.FFlagMicSyncVoiceDeviceAcrossRejoin)
local FFlagVoiceDeferJoinWhileAdPlaying = require(Flags.FFlagVoiceDeferJoinWhileAdPlaying)
local MicInputManager = if not GetFFlagCoreMicManagerRefactor() then
    nil
else
    require(script.Parent.MicInputManager)
local WATCHED_NAMESPACES = Constants.WATCHED_NAMESPACES
local WATCHED_MESSAGE_TYPES = Constants.WATCHED_MESSAGE_TYPES
local VOICE_CHAT_AVAILABILITY = Constants.VOICE_CHAT_AVAILABILITY
local MIN_VOICE_CHAT_API_VERSION_IS_CONTEXT_ENABLED = Constants.MIN_VOICE_CHAT_API_VERSION_IS_CONTEXT_ENABLED
local MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY = Constants.MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY
local PERMISSION_STATE = Constants.PERMISSION_STATE
local VOICE_JOIN_PROGRESS = Constants.VOICE_JOIN_PROGRESS
local FAE_ENABLED = Constants.FAE_ENABLED
local FAE_SETTINGS_TOAST = Constants.FAE_SETTINGS_TOAST
local GetShowAgeVerificationOverlay = require(Requests.GetShowAgeVerificationOverlay)
local GetShowPhoneVerificationUpsell = require(Requests.GetShowPhoneVerificationUpsell)
local u398 = {
    eventName = "VoiceCapturedDuringVideoCapture",
    description = "Event fired when a video capture has stopped logging if voice was captured",
    links = "",
    backends = {"EventIngest"},
}
u398.throttlingPercentage = game:DefineFastInt("VoiceCapturedDuringVideoCaptureThrottlingPercentage", 10000)
u398.lastUpdated = {26, 1, 28}
local AvatarChatService = if not GetFFlagAvatarChatServiceEnabled() then
    nil
else
    game:GetService("AvatarChatService")
local CaptureService = if not GetFFlagEnableVoiceChatMuteForVideoCaptures() then
    nil
else
    game:GetService("CaptureService")
local TelemetryService = if not u326 then nil else game:GetService("TelemetryService")
local u442 = {
    available = nil,
    canUseServicePromise = nil,
    userEligible = false,
    participants = nil,
    localMuted = nil,
    isVoiceChangerActive = false,
    isVoiceChangerHearMyselfActive = false,
    currentVoicePack = nil,
    isTalking = false,
    previousGroupId = nil,
    muteAll = false,
    previousMutedState = nil,
    permissionPromise = nil,
    hasOptedToJoinVoiceOnAgeVerification = false,
    _ageCheckJoinIntentPending = false,
}
u442.permissionState = if not GetFFlagJoinWithoutMicPermissions() then nil else PERMISSION_STATE.IDLE
u442.recentUsersInteractionData = nil
u442.NotificationService = NotificationService
u442.PermissionsService = PermissionsProtocol.default
u442.ChatService = Chat
u442.voiceEnabled = false
u442.service = nil
u442.SignalREventTable = {}
u442.isInCall = false
u442.callMutedState = false
u442.audioDeviceInputAdded = nil
u442.muteChanged = Instance.new("BindableEvent")
u442.voiceChangerChanged = Instance.new("BindableEvent")
u442.voiceChangerHearMyselfChanged = Instance.new("BindableEvent")
u442.muteAllChanged = Instance.new("BindableEvent")
u442.participantLeft = Instance.new("BindableEvent")
u442.participantJoined = Instance.new("BindableEvent")
u442.participantsUpdate = Instance.new("BindableEvent")
u442.talkingChanged = Instance.new("BindableEvent")
u442.attemptVoiceRejoin = Instance.new("BindableEvent")
u442.onPlayerMuteToggled = Instance.new("BindableEvent")
u442.setVoiceUIVisibility = Instance.new("BindableEvent")
u442.communicationPermissionsResult = nil
u442.VoiceJoinProgress = VOICE_JOIN_PROGRESS.Idle
u442.VoiceJoinProgressChanged = Instance.new("BindableEvent")
u442._voiceVolumeEligibilityReported = false
u442.mutedPlayers = {}
u442.voiceChangerActivePlayers = {}
u442.BlockStatusChanged = nil
u442.AvatarChatService = AvatarChatService
u442.HttpRbxApiService = HttpRbxApiService
u442.ThirdPartyUserService = ThirdPartyUserService
u442.CaptureService = CaptureService
u442.TelemetryService = TelemetryService
u442.SendMuteEvent = nil
u442.SetVoicePackEvent = nil
u442.VoiceChangerWasToggledEvent = nil
u442.InputToModifierWire = nil
u442.PartyVoiceDeviceInput = nil
u442._mutedAnyone = false
u442.canUseServiceResult = nil
u442.signalRConnectionChanged = nil
u442.signalRConnection = nil
u442.AdService = AdService
u442.isPlayerWatchingAd = false
u442.options = {allowSeamlessVoice = true, passInitErrorInPromiseReject = false, forceVoiceEnabled = false}
u442.initializedPostSuspension = false
u442.voiceCapturedDuringVideoCapture = false
u442._voiceJoinTimestampMs = nil
u442._voiceVolumeSliderEligibleAtJoin = false
u442._gameSettingsOpenedTimestampMs = nil
u442._userAudioEnabledConnection = nil
u442._voiceConsumerAwaitingDevice = false
u442._voiceConsumerDevice = nil
local u590 = {localMuted = true, isTalking = true, permissionState = true}

function u442.__index(a1, a2) -- Line: 343; upvalues: GetFFlagCoreMicManagerRefactor (val), u590 (val), u442 (val)
    if GetFFlagCoreMicManagerRefactor() then
        local v1 = rawget(a1, "micManager")

        if v1 and u590[a2] then
            return v1[a2]
        end
    end

    return u442[a2]
end

function u442.__newindex(a1, a2, a3) -- Line: 353; upvalues: GetFFlagCoreMicManagerRefactor (val), u590 (val)
    if GetFFlagCoreMicManagerRefactor() then
        local v1 = rawget(a1, "micManager")

        if v1 and u590[a2] then
            v1[a2] = a3
            return
        end
    end

    rawset(a1, a2, a3)
end

function u442.new(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 364
    -- upvalues: Utils (val), Analytics (val), AppStorageService (val), u442 (val), WATCHED_MESSAGE_TYPES (val)
    -- upvalues: GetFIntThrottleParticipantsUpdateMs (val), Players_2 (val), u147 (val), IXPServiceWrapper (val)
    -- upvalues: u269 (val), u275 (val), GetFFlagCoreMicManagerRefactor (val), MicInputManager (val), u326 (val)
    -- upvalues: GetFFlagMicConsumerRegistry (val)
    local v1 = {
        HttpRbxApiService = a3,
        eventEmitter = Utils.EventEmitter.new(),
        service = a4,
        PermissionsService = a2,
        NotificationService = a6,
        AvatarChatService = a7,
        Analytics = Analytics.new(a5),
        SequenceNumbers = {},
        SignalREventTable = {},
        audioDevices = {},
        _localAudioDevices = {},
        BlockStatusChanged = a1,
        AppStorageService = a8 or AppStorageService,
        ThirdPartyUserService = a9,
        CaptureService = a10,
        AdService = a11,
    }
    local u33 = setmetatable(v1, u442)

    for i, j in WATCHED_MESSAGE_TYPES do
        u33.SignalREventTable[j] = (Instance.new("BindableEvent"))
    end

    u33.shouldThrottleParticipantUpdate = false
    u33.participantsStateThrottleTime = 0
    u33.lastParticipantsStateUpdate = 0
    u33.lastStateUpdateCounter = 0

    if 0 < GetFIntThrottleParticipantsUpdateMs() then
        task.spawn(function()
            -- Line: 407
            -- upvalues: Players_2 (upval), a4 (val), u147 (upval), IXPServiceWrapper (upval), u269 (upval)
            local success, err = pcall(function() -- Line: 408; upvalues: Players_2 (upval), a4 (upval)
                if Players_2.LocalPlayer then
                    return a4:IsVoiceEnabledForUserIdAsync(Players_2.LocalPlayer.UserId)
                end

                return false
            end)

            if not success then
                u147:debug("Unable to get voice enabled status: ", err)
                return
            end

            if err then
                IXPServiceWrapper:LogUserLayerExposure(u269)
            end
        end)

        u33.participantsStateThrottleTime = GetFIntThrottleParticipantsUpdateMs() / 1000
        local success, err = pcall(function() -- Line: 424; upvalues: IXPServiceWrapper (upval), u269 (upval)
            return IXPServiceWrapper:GetLayerData(u269)
        end)

        if success and err and err[u275] then
            u33.shouldThrottleParticipantUpdate = true
        end
    end

    if GetFFlagCoreMicManagerRefactor() then
        u33.micManager = MicInputManager.new({
            log = u147,
            callbacks = {
                emitGetPermissions = function(a1, a2, a3, a4) -- Line: 436; upvalues: u33 (val)
                    u33:emit("GetPermissions", a1, a2, a3, a4)
                end,
                emitOnPermissionRequested = function() -- Line: 439; upvalues: u33 (val)
                    u33:emit("OnPermissionRequested")
                end,
                emitOnRequestMicPermissionResolved = function() -- Line: 442; upvalues: u33 (val)
                    u33:emit("OnRequestMicPermissionResolved")
                end,
                emitOnRequestMicPermissionRejected = function() -- Line: 445; upvalues: u33 (val)
                    u33:emit("OnRequestMicPermissionRejected")
                end,
                emitOnShowDataConsentToast = function() -- Line: 448; upvalues: u33 (val)
                    u33:emit("OnShowDataConsentToast")
                end,
                emitOnMicPermissionDeniedToast = function() -- Line: 451; upvalues: u33 (val)
                    u33:emit("OnMicPermissionDeniedToast")
                end,
                emitOnMicFirstUnmutePrivacy = function() -- Line: 454; upvalues: u33 (val)
                    u33:emit("OnMicFirstUnmutePrivacy")
                end,
                getAudioDevices = function() -- Line: 457; upvalues: u33 (val)
                    return u33.audioDevices
                end,
                getSendMuteEvent = function() -- Line: 460; upvalues: u33 (val)
                    return u33:GetSendMuteEvent()
                end,
                isSignalActive = function(a1) -- Line: 463; upvalues: u33 (val)
                    return u33:IsSignalActive(a1)
                end,
                reportVoiceMuteSelf = function(a1) -- Line: 466; upvalues: u33 (val)
                    u33.Analytics:reportVoiceMuteSelf(a1)
                end,
                getJoinWithVoiceMuteData = function(a1) -- Line: 469; upvalues: u33 (val)
                    return u33:JoinWithVoiceMuteData(a1)
                end,
                recordExperienceJoinMicPerm = function(a1) -- Line: 472; upvalues: u33 (val)
                    u33:RecordExperienceJoinMicPermissionStatus(a1)
                end,
                reportJoinFailed = function(a1, a2) -- Line: 475; upvalues: u33 (val), Analytics (upval)
                    u33:_reportJoinFailed(a1, a2 or Analytics.ERROR)
                end,
                requestPermissions = function(a1) -- Line: 478; upvalues: u33 (val)
                    return u33.PermissionsService:requestPermissions(a1)
                end,
                getPassInitErrorInPromiseReject = function() -- Line: 481; upvalues: u33 (val)
                    return u33.options.passInitErrorInPromiseReject
                end,
                onVoiceCapturedDuringVideoCapture = function(a1) -- Line: 484; upvalues: u326 (upval), u33 (val)
                    if u326 and u33.CaptureService:IsCapturingVideo() then
                        u33.voiceCapturedDuringVideoCapture = u33.voiceCapturedDuringVideoCapture or a1
                    end
                end,
                getService = function() -- Line: 491; upvalues: u33 (val)
                    return u33.service
                end,
            },
        })
        u33.muteChanged = u33.micManager.muteChanged
        u33.talkingChanged = u33.micManager.talkingChanged

        if GetFFlagMicConsumerRegistry() then
            u33.hasConsumersChanged = u33.micManager.hasConsumersChanged
            u33.micManager:SetupDeveloperDeviceTracking()
        end
    end

    return u33
end

function u442:emit(a2, ...) -- Line: 508; types: self: table, a2: string
    self.eventEmitter:emit(a2, ...)
end

function u442.subscribe(a1, a2, a3) -- Line: 512; types: a1: table, a2: string
    a1.eventEmitter:addListener(a2, a3)
end

function u442.unsubscribe(a1, a2, a3) -- Line: 516; types: a1: table, a2: string
    a1.eventEmitter:removeListener(a2, a3)
end

function u442.unsubscribeAll(a1) -- Line: 520
    a1.eventEmitter:removeAllListeners()
end

function u442.CheckCallStateWithPromise(a1) -- Line: 524; upvalues: default (val), u147 (val), Enums (val)
    return ((default:getCallState()):andThen(function(a1_2)
        -- Line: 526
        -- upvalues: u147 (upval), Enums (upval), a1 (val)
        u147:trace("Got user call state")

        if a1_2.status ~= Enums.CallStatus.Idle.rawValue()
            and a1_2.status ~= Enums.CallStatus.Ringing.rawValue() then
            a1.isInCall = true
            a1.callMutedState = a1_2.muted

            u147:trace("Changing call muted state to {}", a1_2.muted)
        end
    end)):catch(function(a1) -- Line: 538; upvalues: u147 (upval)
        u147:trace("User not in call {}", a1)
    end)
end

function u442.CheckCallState(a1) -- Line: 544; upvalues: u147 (val), default (val), Enums (val)
    u147:trace("Checking user call state")

    local success, err = pcall(function()
        -- Line: 546
        -- upvalues: default (upval), u147 (upval), Enums (upval), a1 (val)
        ((default:getCallState()):andThen(function(a1_2)
            -- Line: 548
            -- upvalues: u147 (upval), Enums (upval), a1 (upval)
            u147:trace("Got user call state")

            if a1_2.status ~= Enums.CallStatus.Idle.rawValue()
                and a1_2.status ~= Enums.CallStatus.Ringing.rawValue() then
                a1.isInCall = true
                a1.callMutedState = a1_2.muted

                u147:trace("Changing call muted state to {}", a1_2.muted)
            end
        end)):catch(function(a1) -- Line: 560; upvalues: u147 (upval)
            u147:trace("User not in call {}", a1)
        end)
    end)

    if not success then
        u147:debug("Error checking user call state {}", err)
    end
end

function u442._GetShowAgeVerificationOverlay(a1, a2)
    -- Line: 579
    -- upvalues: GetShowAgeVerificationOverlay (val), Utils (val)
    return GetShowAgeVerificationOverlay(Utils.bind(a1, "GetRequest"), tostring(game.GameId), tostring(game.PlaceId), a2)
end

function u442:FetchAgeVerificationOverlay(a2) -- Line: 588; upvalues: Promise (val)
    if not self._getShowAgeVerificationOverlayResult then
        if not self._getShowAgeVerificationOverlayPromise then
            self._getShowAgeVerificationOverlayPromise = Promise.new(function(a1, a2_2)
                -- Line: 591
                -- upvalues: self (val), a2 (val)
                self._getShowAgeVerificationOverlayResult = self:_GetShowAgeVerificationOverlay(a2)
                a1(self._getShowAgeVerificationOverlayResult)
            end)
        end

        self._getShowAgeVerificationOverlayPromise:await()
    end

    return self._getShowAgeVerificationOverlayResult
end

function u442._GetShowPhoneVerificationUpsell(a1, a2, a3)
    -- Line: 607
    -- upvalues: GetShowPhoneVerificationUpsell (val), Utils (val)
    -- types: a1: table, a2: string, a3: number?
    return (GetShowPhoneVerificationUpsell(Utils.bind(a1, "GetRequest"), tostring(game.GameId), a2, a3))
end

function u442:FetchPhoneVerificationUpsell(a2, a3, a4)
    -- Line: 620
    -- upvalues: Promise (val), Constants (val)
    -- types: self: table, a2: string, a3: number?, a4: boolean?
    if not self._getShowPhoneVerificationUpsellResult then
        self._getShowPhoneVerificationUpsellResult = {}
        self._getShowPhoneVerificationUpsellPromise = {}
    end

    if not self._getShowPhoneVerificationUpsellResult[a2] or a4 then
        if not self._getShowPhoneVerificationUpsellPromise[a2] or a4 then
            self._getShowPhoneVerificationUpsellPromise[a2] = (Promise.new(function(a1, a2_2)
                -- Line: 631
                -- upvalues: self (val), a2 (val), a3 (val), Constants (upval)
                local v1 = self:_GetShowPhoneVerificationUpsell(a2, a3)
                local _getShowPhoneVerificationUpsellResult = self._getShowPhoneVerificationUpsellResult
                local valueProp = if type(v1) ~= "table" then
                    Constants.PHONE_UPSELL_VOICE_CHAT_PROP.None
                else
                    if v1.valueProp == nil then
                        Constants.PHONE_UPSELL_VOICE_CHAT_PROP.None
                    else
                        v1.valueProp
                _getShowPhoneVerificationUpsellResult[a2] = valueProp

                a1()
            end))
        end

        self._getShowPhoneVerificationUpsellPromise[a2]:await()
    end

    return self._getShowPhoneVerificationUpsellResult[a2]
end

function u442.DisablePhoneVerificationUpsell(a1) -- Line: 645; upvalues: Cryo (val), Constants (val)
    a1._getShowPhoneVerificationUpsellResult = Cryo.Dictionary.map(
        a1._getShowPhoneVerificationUpsellResult,
        function() -- Line: 648; upvalues: Constants (upval)
            return Constants.PHONE_UPSELL_VOICE_CHAT_PROP.None
        end
    )
end

function u442:GetNudgeAnalyticsData() -- Line: 654; upvalues: Players (val)
    return Players.LocalPlayer.UserId, self:GetSessionId()
end

function u442:avatarChatUserAndPlaceSettingsValueOfClientFeatures(a2)
    -- Line: 659
    -- upvalues: GetFFlagEnableVoiceSignal (val)
    return {
        universePlaceVoiceEnabledSettings = {
            isUniverseEnabledForVoice = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UniverseAudio),
            isPlaceEnabledForVoice = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.PlaceAudio),
            isUniverseEnabledForAvatarVideo = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UniverseVideo),
            isPlaceEnabledForAvatarVideo = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.PlaceVideo),
        },
        voiceSettings = {
            isUserEligible = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UserAudioEligible),
            isVoiceEnabled = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UserAudio),
            isAvatarVideoEligible = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UserVideoEligible),
            isAvatarVideoEnabled = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UserVideo),
            isUserVerifiedForVoice = if not GetFFlagEnableVoiceSignal() then
                nil
            else
                self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UserVerifiedForVoice),
            isBanned = self.AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UserBanned),
        },
    }
end

function u442:resolveAvatarChatUserAndPlaceSettings() -- Line: 706
    local success, err = pcall(self.AvatarChatService.GetClientFeaturesAsync, self.AvatarChatService)

    if not success then
        return nil
    end

    return self:avatarChatUserAndPlaceSettingsValueOfClientFeatures(err)
end

function u442.GetRequest(a1, a2, a3) -- Line: 716; upvalues: HttpService (val)
    local success, err = pcall(function() -- Line: 717; upvalues: a1 (val), a2 (val), HttpService (upval)
        local AsyncFullUrl = a1.HttpRbxApiService:GetAsyncFullUrl(a2, Enum.ThrottlingPriority.Default, Enum.HttpRequestType.Players)
        return HttpService:JSONDecode(AsyncFullUrl)
    end)
    return success and err
end

function u442.PostUserVoiceConnectionStatus(a1, a2) -- Line: 725; upvalues: HttpService (val), Constants (val)
    return (pcall(function() -- Line: 726; upvalues: HttpService (upval), a2 (val), a1 (val), Constants (upval)
        local v1 = HttpService:JSONEncode({IsUserVoiceConnected = a2})
        local v2 = a1.HttpRbxApiService:PostAsyncFullUrl(Constants.VOICE_URL .. "/v1/user-voice-connection-state", v1)

        return HttpService:JSONDecode(v2)
    end))
end

function u442:GetVoiceAnalyticsData() -- Line: 735; upvalues: EngineFeature_3 (val), RbxAnalyticsService (val)
    return {
        micAvailability = "",
        universeId = game.GameId,
        placeId = game.PlaceId,
        playSessionId = if not EngineFeature_3 then "" else RbxAnalyticsService:GetPlaySessionId(),
        voiceSessionId = if not self.service then "" else self:GetSessionId(),
    }
end

function u442:RecordExperienceJoinMicPermissionStatus(a2)
    -- Line: 747
    -- upvalues: PermissionsProtocol (val), PERMISSION_STATE (val)
    local VoiceAnalyticsData = self:GetVoiceAnalyticsData()

    if a2 == nil or typeof(a2) ~= "table" then
        if self.permissionState then
            if self.permissionState ~= PERMISSION_STATE.LISTEN_AND_TALK then
                VoiceAnalyticsData.micAvailability = "Denied"
            else
                VoiceAnalyticsData.micAvailability = "Granted"
            end
        end
    elseif a2.status ~= PermissionsProtocol.Status.AUTHORIZED then
        VoiceAnalyticsData.micAvailability = "Denied"
    else
        VoiceAnalyticsData.micAvailability = "Granted"
    end

    self.Analytics:reportVoiceEvents("experienceJoinDeviceMicPermissionEvent", VoiceAnalyticsData)
end

function u442:CheckCaptureMute() -- Line: 767; upvalues: GetFFlagEnableVoiceChatMuteForVideoCaptures (val)
    if GetFFlagEnableVoiceChatMuteForVideoCaptures() then
        return self.CaptureService:IsCapturingVideo()
    end

    return false
end

function u442.ToggleMuteSome(a1, a2, a3, a4, a5)
    -- Line: 776
    -- upvalues: VoiceChatService (val), EngineFeature_2 (val), Players (val)
    -- types: a1: table, a2: table, a3: boolean, a4: string, a5: string
    local v1
    a1:ensureInitialized("mute some players")

    a1._mutedAnyone = true
    local v2 = {}
    local v3 = a3 or a1:CheckCaptureMute()
    local v4 = nil
    local v5 = nil
    local v6, v7, v8 = a1, a4, a5

    for i, j in a2, v4, v5 do
        if not VoiceChatService.UseNewAudioApi then
            v6.service:SubscribePause(j, v3)
        else
            v2[j] = true
            v6.mutedPlayers[j] = v3
        end

        v1 = v6.participants[tostring(j)]

        if v1 then
            v1.isMutedLocally = v3
            v6.participantsUpdate:Fire(v6.participants)
        end
    end

    if VoiceChatService.UseNewAudioApi then
        v4 = nil
        v5 = nil

        for k in v6.audioDevices, v4, v5 do
            if k.Player and v2[k.Player.UserId] then
                if not EngineFeature_2 or k.Player == Players.LocalPlayer then
                    k.Active = not v3
                else
                    k.MutedByLocalUser = v3
                end
            end
        end
    end

    if v7 and v8 then
        v6.Analytics:reportVoiceMuteGroup(
            (v6:JoinWithVoiceMuteData({groupType = v7, context = v8, muted = v3}))
        )
    end
end

function u442.GetMutedAnyone(a1) -- Line: 821
    return a1._mutedAnyone
end

function u442.RecordGameSettingsOpened(a1) -- Line: 825; upvalues: u300 (val), EngineFeature (val)
    if u300
        and EngineFeature
        and a1._voiceJoinTimestampMs
        and not a1._gameSettingsOpenedTimestampMs then
        a1._gameSettingsOpenedTimestampMs = DateTime.now().UnixTimestampMillis
    end
end

function u442:ResetVoiceVolumeImpressionsSession() -- Line: 836; upvalues: u300 (val), EngineFeature (val)
    if u300 and EngineFeature then
        self._voiceJoinTimestampMs = nil
        self._voiceVolumeSliderEligibleAtJoin = false
        self._gameSettingsOpenedTimestampMs = nil
    end
end

function u442:ReportVoiceVolumeImpressionsIfNeeded() -- Line: 847; upvalues: u300 (val), EngineFeature (val)
    if u300
        and EngineFeature
        and self._voiceJoinTimestampMs
        and self._voiceVolumeSliderEligibleAtJoin then
        local v1 = self._gameSettingsOpenedTimestampMs ~= nil
        local VoiceAnalyticsData = self:GetVoiceAnalyticsData()

        self.Analytics:reportVoiceVolumeImpressions({
            playSessionId = VoiceAnalyticsData.playSessionId,
            voiceSessionId = VoiceAnalyticsData.voiceSessionId,
            sliderSeen = v1,
            voiceJoinTimestampMs = self._voiceJoinTimestampMs,
            sliderSeenTimestampMs = self._gameSettingsOpenedTimestampMs,
        })

        self:ResetVoiceVolumeImpressionsSession()
    end
end

function u442.ToggleMutePlayer(a1, a2, a3)
    -- Line: 869
    -- upvalues: VoiceChatService (val), u147 (val), Utils (val), GetFFlagEnableFtuxExitOnMuteToggle (val)
    -- upvalues: EngineFeature_2 (val), Players (val)
    -- types: a1: table, a2: number, a3: string
    local v1, v2, v3
    a1:ensureInitialized("mute player " .. a2)

    a1._mutedAnyone = true
    local v4 = (if not VoiceChatService.UseNewAudioApi then
        not a1.service:IsSubscribePaused(a2)
    else
        not a1.mutedPlayers[a2])
        or a1:CheckCaptureMute()

    u147:trace("Setting mute for {} to {}", Utils.shorten(a2), v4)

    if GetFFlagEnableFtuxExitOnMuteToggle() then
        a1.onPlayerMuteToggled:Fire()
    end

    if not VoiceChatService.UseNewAudioApi then
        a1.service:SubscribePause(a2, v4)

        v1 = a1
    else
        local v5, v6
        a1.mutedPlayers[a2] = v4
        local audioDevices = a1.audioDevices
        local v7 = nil
        local v8 = nil
        v1, v2, v3 = a1, a2, a3

        for i in audioDevices, v7, v8 do
            if i.Player and i.Player.UserId == v2 then
                if not EngineFeature_2 or i.Player == Players.LocalPlayer then
                    v6 = v1.participants[tostring(v2)]
                    v5 = v6 and not v6.isMuted
                    i.Active = if v4 then false else v5
                else
                    i.MutedByLocalUser = v4
                end
            end
        end

        v1:emit("OnPlayerMuted")
    end

    for k, v in pairs(v1.participants) do
        if v.userId == v2 then
            v.isMutedLocally = v4
            v1.participantsUpdate:Fire(v1.participants)
        end
    end

    if v3 then
        v1.Analytics:reportVoiceMuteIndividual(
            (v1:JoinWithVoiceMuteData({targetUserId = tonumber(v2), context = v3, muted = v4}))
        )
    end
end

function u442.MuteAll(a1, a2, a3)
    -- Line: 923
    -- upvalues: VoiceChatService (val), u147 (val), u314 (val), Players (val), EngineFeature_2 (val), Constants (val)
    -- types: a1: table, a2: boolean, a3: string
    local v1, v2
    a1:ensureInitialized("mute all")

    a1._mutedAnyone = true
    local v3 = a2 or a1:CheckCaptureMute()

    if not VoiceChatService.UseNewAudioApi then
        a1.service:SubscribePauseAll(v3)

        v1 = a1
    else
        local UserId, v4, v5
        a1.muteAll = v3

        u147:trace("Setting self mute all to {} context: {}", v3, a3)

        if u314 and not v3 then
            table.clear(a1.mutedPlayers)
        end

        local audioDevices = a1.audioDevices
        local v6 = nil
        local v7 = nil
        v1, v2 = a1, a3

        for i in audioDevices, v6, v7 do
            if i.Player and i.Player ~= Players.LocalPlayer then
                u147:debug("Local muting {} to '{} = {}'", i.Player.Name, i.Active, v3)

                if not EngineFeature_2 then
                    UserId = i.Player.UserId
                    v1.mutedPlayers[UserId] = v3
                    v5 = v1.participants[tostring(UserId)]
                    v4 = v5 and not v5.isMuted
                    i.Active = if v3 then false else v4
                else
                    i.MutedByLocalUser = v3

                    if u314 then
                        v1.mutedPlayers[i.Player.UserId] = v3
                    end
                end
            end
        end
    end

    for k, v in pairs(v1.participants) do
        v.isMutedLocally = v3
        v1.participantsUpdate:Fire(v1.participants)
    end

    v1.muteAllChanged:Fire(v3)

    if v2 then
        v1.Analytics:reportVoiceMuteGroup(
            (v1:JoinWithVoiceMuteData({groupType = Constants.VOICE_GROUP_TYPE.ALL, context = v2, muted = v3}))
        )
    end
end

function u442:FetchVoicePermissions() -- Line: 972
    if not self.communicationPermissionsResult then
        self.communicationPermissionsResult = self:resolveAvatarChatUserAndPlaceSettings()
    end

    return self.communicationPermissionsResult
end

function u442:verifyUniverseAndPlaceCanUseVoice()
    -- Line: 980
    -- upvalues: GetFFlagAvatarChatServiceEnabled (val), GetFFlagVoiceChatServiceManagerUseAvatarChat (val)
    -- upvalues: Analytics (val)
    local v1 = if not GetFFlagAvatarChatServiceEnabled() then
        self:FetchAgeVerificationOverlay()
    else
        if not GetFFlagVoiceChatServiceManagerUseAvatarChat() then
            self:FetchAgeVerificationOverlay()
        else
            self:resolveAvatarChatUserAndPlaceSettings()

    if not v1 then
        self:_reportJoinFailed("invalidResponse", Analytics.ERROR)
        return false
    end

    local universePlaceVoiceEnabledSettings = v1.universePlaceVoiceEnabledSettings

    return universePlaceVoiceEnabledSettings
        and universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice
            and universePlaceVoiceEnabledSettings.isUniverseEnabledForVoice
end

function u442.IsUserInFTUX(a1)
    -- Line: 1000
    -- upvalues: GetFFlagSeamlessVoiceFTUX (val), GetFFlagCheckUniversePlaceBeforeSuspending (val), u147 (val)
    if not GetFFlagSeamlessVoiceFTUX() then
        return false
    end

    if GetFFlagCheckUniversePlaceBeforeSuspending() and not a1:verifyUniverseAndPlaceCanUseVoice() then
        return false
    end

    local AppStorageService = game:GetService("AppStorageService")
    local u15 = nil

    if not pcall(function() -- Line: 1010; upvalues: AppStorageService (val), u15 (ref)
        local v1

        if AppStorageService:GetItem("SeamlessVoiceFTUX") == "true" then
            v1 = true
        else
            v1 = false
        end

        u15 = v1
    end) then
        u147:warning("Failed to read FTUX/STUX from AppStorage")
        return false
    end

    local v1 = a1:FetchAgeVerificationOverlay()

    if type(v1) == "table"
        and v1.voiceSettings
        and v1.voiceSettings.seamlessVoiceStatus ~= 3 then
        u147:debug("User not eligible for FTUX/STUX")
        return false
    end

    return not u15
end

function u442.isEnableDefaultVoiceOnForPlace(a1) -- Line: 1033; upvalues: VoiceChatService (val)
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    return VoiceChatService.UseNewAudioApi or VoiceChatService.EnableDefaultVoice
end

function u442:verifyPlaceCanUseVoice(a2, a3) -- Line: 1044; upvalues: Analytics (val)
    if a2 and a3 then
        if not a2.isUniverseEnabledForVoice then
            self:_reportJoinFailed("universeNotEnabled")
            return false
        end

        self:emit("OnUserAndPlaceCanUseVoiceResolved", a3, a2)

        if not a2.isPlaceEnabledForVoice then
            self:_reportJoinFailed("placeNotEnabled")
            return false
        end

        if not self:isEnableDefaultVoiceOnForPlace() then
            return false
        end

        return true
    end

    self:_reportJoinFailed("invalidResponse", Analytics.ERROR)

    return false
end

function u442:EligibleForFaeUpsell() -- Line: 1069; upvalues: FAE_ENABLED (val)
    local v1 = self:FetchAgeVerificationOverlay()

    if v1 and type(v1) == "table" then
        local v2 = v1.inExperienceFaeUpsell == FAE_ENABLED
        local isPlaceEnabledForVoice = v1.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice

        return v2 and isPlaceEnabledForVoice
    end

    return false
end

function u442.OptUserToJoinVoice(a1) -- Line: 1079; upvalues: u147 (val)
    u147:debug("Opting user to join voice on age verification")

    a1.hasOptedToJoinVoiceOnAgeVerification = true
end

function u442:SetupFAECompleteListener()
    -- Line: 1084
    -- upvalues: u147 (val), FFlagAgeCheckJoinIntentUnmutes (val), FFlagFaeEnablesVoiceDevice (val)
    u147:debug("Setting up FAE complete listener")

    if game:GetEngineFeature("ChatReconcileAccess") then
        u147:debug("Using ChatService ReconcileCommunicationAccessCompleted event")

        self.ChatService.ReconcileCommunicationAccessCompleted:Connect(function()
            -- Line: 1088
            -- upvalues: u147 (upval), self (val), FFlagAgeCheckJoinIntentUnmutes (upval)
            -- upvalues: FFlagFaeEnablesVoiceDevice (upval)
            u147:debug("FAE complete listener triggered, re-fetching voice permissions")

            self.communicationPermissionsResult = nil
            self:FetchVoicePermissions()

            self._getShowAgeVerificationOverlayResult = self:_GetShowAgeVerificationOverlay()

            if self.hasOptedToJoinVoiceOnAgeVerification then
                u147:debug("FAE complete listener triggered, attempting voice rejoin")

                if FFlagAgeCheckJoinIntentUnmutes and not self:IsSeamlessVoice() then
                    if self:_isValidAgeVerificationOverlayData(self._getShowAgeVerificationOverlayResult) then
                        self:emit("OnAgeCheckCompletedWithoutVoice")
                    end

                    return
                end

                if self:IsSeamlessVoice() then
                    u147:debug("Opting-in user to voice")

                    if FFlagAgeCheckJoinIntentUnmutes then
                        self.hasOptedToJoinVoiceOnAgeVerification = false
                        self._ageCheckJoinIntentPending = true
                    end

                    if FFlagFaeEnablesVoiceDevice then
                        self:_enableVoiceThenRejoinWhenUserAudioEnabled()
                        return
                    end

                    self.AvatarChatService:EnableVoice()
                    self.attemptVoiceRejoin:Fire()
                end
            end
        end)
    end
end

function u442.ConsumeAgeCheckJoinIntent(a1) -- Line: 1127
    local _ageCheckJoinIntentPending = a1._ageCheckJoinIntentPending
    a1._ageCheckJoinIntentPending = false

    return _ageCheckJoinIntentPending
end

function u442:_enableVoiceThenRejoinWhenUserAudioEnabled() -- Line: 1136; upvalues: u147 (val)
    local AvatarChatService = self.AvatarChatService

    local function isUserAudioEnabled() -- Line: 1138; upvalues: AvatarChatService (val)
        return AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserAudio)
    end

    if self._userAudioEnabledConnection then
        self._userAudioEnabledConnection:Disconnect()

        self._userAudioEnabledConnection = nil
    end

    local u9 = false

    local function rejoin() -- Line: 1148; upvalues: u9 (ref), self (val), u147 (upval)
        if u9 then
            return
        end

        u9 = true

        if self._userAudioEnabledConnection then
            self._userAudioEnabledConnection:Disconnect()

            self._userAudioEnabledConnection = nil
        end

        u147:debug("UserAudio enabled, attempting voice rejoin")
        self.attemptVoiceRejoin:Fire()
    end

    self._userAudioEnabledConnection = (AvatarChatService:GetPropertyChangedSignal("ClientFeatures")):Connect(function()
        -- Line: 1161
        -- upvalues: AvatarChatService (val), u147 (upval), u9 (ref), self (val)
        local v1 = AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserAudio)
        u147:debug("ClientFeatures changed while waiting for UserAudio. UserAudio enabled: {}", v1)

        if v1 then
            if u9 then
                return
            end

            u9 = true

            if self._userAudioEnabledConnection then
                self._userAudioEnabledConnection:Disconnect()

                self._userAudioEnabledConnection = nil
            end

            u147:debug("UserAudio enabled, attempting voice rejoin")
            self.attemptVoiceRejoin:Fire()
        end
    end)

    AvatarChatService:EnableVoice()

    if not AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserAudio) then
        u147:debug("Waiting for UserAudio before voice rejoin")
    elseif not u9 then
        u9 = true

        if self._userAudioEnabledConnection then
            self._userAudioEnabledConnection:Disconnect()

            self._userAudioEnabledConnection = nil
        end

        u147:debug("UserAudio enabled, attempting voice rejoin")
        self.attemptVoiceRejoin:Fire()
    end
end

function u442.EligibleForAgeCheckToast(a1) -- Line: 1178; upvalues: FAE_SETTINGS_TOAST (val)
    local v1 = a1:FetchAgeVerificationOverlay()

    if v1 and type(v1) == "table" then
        local isPlaceEnabledForVoice = v1.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice
        local v2 = v1.inExperienceFaeUpsell == FAE_SETTINGS_TOAST

        return isPlaceEnabledForVoice and a1:isEnableDefaultVoiceOnForPlace() and v2
    end

    return false
end

function u442:userAndPlaceCanUseVoice()
    -- Line: 1188
    -- upvalues: GetFFlagAvatarChatServiceEnabled (val), GetFFlagVoiceChatServiceManagerUseAvatarChat (val)
    -- upvalues: GetShowAgeVerificationOverlay (val), Utils (val), Analytics (val), u147 (val)
    -- upvalues: GetFFlagEnableVoiceSignal (val), GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints (val), Constants (val)
    -- upvalues: VOICE_JOIN_PROGRESS (val), FFlagReactiveVoiceRestrictionsUFR (val)
    if self.ThirdPartyUserService ~= nil
        and self.ThirdPartyUserService:IsChatRestrictionSupported()
        and (self.ThirdPartyUserService:GetVoiceChatRestrictionStatus())
            ~= Enum.ChatRestrictionStatus.NotRestricted then
        return false
    end

    local v1 = if not GetFFlagAvatarChatServiceEnabled()
        or not GetFFlagVoiceChatServiceManagerUseAvatarChat() then
        GetShowAgeVerificationOverlay(Utils.bind(self, "GetRequest"), tostring(game.GameId), (tostring(game.PlaceId)))
    else
        self:resolveAvatarChatUserAndPlaceSettings()

    if not v1 then
        self:_reportJoinFailed("invalidResponse", Analytics.ERROR)
        return false
    end

    if self.options.forceVoiceEnabled then
        v1.voiceSettings.isVoiceEnabled = true
        u147:debug("bypassing voice permissions check")
    end

    local universePlaceVoiceEnabledSettings = v1.universePlaceVoiceEnabledSettings
    local voiceSettings = v1.voiceSettings

    u147:trace("Voice settings endpoint returned {}", v1)

    if not self:verifyPlaceCanUseVoice(universePlaceVoiceEnabledSettings, voiceSettings) then
        return false
    end

    if GetFFlagEnableVoiceSignal() then
        self.communicationPermissionsResult = v1
        local v2 = GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints() and os.time()
        local v3 = GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints()

        if v3 then
            v3 = not self:UserVoiceEnabled()

            if v3 then
                v3 = not voiceSettings.isUserVerifiedForVoice

                if v3 then
                    v3 = true

                    if (self:FetchPhoneVerificationUpsell(Constants.IN_EXP_PHONE_UPSELL_IXP_LAYER))
                        ~= Constants.PHONE_UPSELL_VOICE_CHAT_PROP.VoiceChat then
                        v3 = v2
                            and (self:FetchPhoneVerificationUpsell(Constants.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER, v2))
                                == Constants.PHONE_UPSELL_VOICE_CHAT_PROP.VoiceChat
                    end
                end
            end
        end

        if self:UserEligibleForInExperienceUpsell() or v3 then
            self:ChangeVoiceJoinProgress(VOICE_JOIN_PROGRESS.Suspended)
        end

        local VoiceConnectCookie = self:GetVoiceConnectCookie()
        local v4 = self:HasSeamlessVoiceFeature(Constants.SeamlessVoiceFeatures.DeferConnection)
            and VoiceConnectCookie == ""
        local v5 = self:IsSeamlessVoice() and VoiceConnectCookie == "false"

        if v4 or v5 then
            self:ChangeVoiceJoinProgress(VOICE_JOIN_PROGRESS.Suspended)
        elseif self:EligibleForFaeUpsell() then
            u147:debug("Suspending voice join for FAE Eligible user")
            self:ChangeVoiceJoinProgress(VOICE_JOIN_PROGRESS.Suspended)
            self:SetupFAECompleteListener()
        end

        task.spawn(function() -- Line: 1268; upvalues: self (val), FFlagReactiveVoiceRestrictionsUFR (upval)
            local v1 = self:FetchAgeVerificationOverlay()

            if FFlagReactiveVoiceRestrictionsUFR then
                self:emit("OnJoinAgeVerificationOverlayFetched", v1)
            end
        end)
    end

    if not voiceSettings.isVoiceEnabled then
        self:_reportJoinFailed("userNotEnabled")
    end

    return voiceSettings.isVoiceEnabled
end

function u442.voicePermissionGranted(a1, a2) -- Line: 1286; upvalues: PermissionsProtocol (val), Cryo (val)
    if typeof(a2) ~= "table" then
        return a2 == PermissionsProtocol.Status.AUTHORIZED
    end

    local v1 = true

    if a2.status ~= PermissionsProtocol.Status.AUTHORIZED then
        v1 = not Cryo.List.find(a2.missingPermissions, PermissionsProtocol.Permissions.MICROPHONE_ACCESS)
    end

    return v1
end

function u442.RawGetPermissions(a1, a2) -- Line: 1306; upvalues: Promise (val)
    return Promise.new(function(a1_2, a2_2) -- Line: 1307; upvalues: a1 (val), a2 (val)
        a1:emit(
            "GetPermissions",
            function(a1) -- Line: 1308; upvalues: a1_2 (val)
                a1_2(a1)
            end,
            a2,
            true,
            true
        )
    end)
end

function u442:requestMicPermission()
    -- Line: 1315
    -- upvalues: GetFFlagCoreMicManagerRefactor (val), GetFFlagDebugVoiceChatMicPermissionCliBypass (val)
    -- upvalues: PERMISSION_STATE (val), Promise (val), u147 (val), PermissionsProtocol (val), Analytics (val)
    if GetFFlagCoreMicManagerRefactor() then
        return self.micManager:RequestMicPermission()
    end

    if GetFFlagDebugVoiceChatMicPermissionCliBypass() then
        self.permissionState = PERMISSION_STATE.LISTEN_AND_TALK
        return Promise.resolve()
    end

    if self.permissionPromise then
        u147:trace("PermissionProtocol already invoked")
        return self.permissionPromise
    end

    self.permissionPromise = (((self.PermissionsService:requestPermissions({PermissionsProtocol.Permissions.MICROPHONE_ACCESS})):andThen(function(a1)
        -- Line: 1335
        -- upvalues: self (val), u147 (upval), Analytics (upval), Promise (upval), PermissionsProtocol (upval)
        self:RecordExperienceJoinMicPermissionStatus(a1)

        if not a1 and not a1.status then
            u147:debug("No permission response, rejecting access")
            self:_reportJoinFailed("noPermissionResponse", Analytics.ERROR)

            if self.options.passInitErrorInPromiseReject then
                return Promise.reject({code = "INIT_ERROR_NO_PERM_RESPONSE"})
            end

            return Promise.reject()
        end

        u147:debug("Permission status {}", a1.status)

        local v1 = a1.status == PermissionsProtocol.Status.AUTHORIZED

        if self.options.passInitErrorInPromiseReject and not v1 then
            return Promise.reject({code = "INIT_ERROR_PERM_NOT_GRANTED"})
        end

        return v1 and Promise.resolve() or Promise.reject()
    end)):andThen(function() -- Line: 1353; upvalues: self (val), Promise (upval)
        self:emit("OnRequestMicPermissionResolved")
        return Promise.resolve()
    end)):catch(function() -- Line: 1358; upvalues: self (val), Promise (upval)
        self:emit("OnRequestMicPermissionRejected")

        if self.options.passInitErrorInPromiseReject then
            return Promise.reject({code = "INIT_ERROR_MIC_PERM_REJECTED"})
        end

        return Promise.reject()
    end)

    return self.permissionPromise
end

function u442:JoinByGroupIdToken(a2, a3) -- Line: 1368
    self.previousGroupId = a2
    self.previousMutedState = a3

    return self.service:JoinByGroupIdToken(a2, a3)
end

function u442:EnableVoice() -- Line: 1374; upvalues: u147 (val)
    u147:trace("Enabling voice")

    ;(self.AvatarChatService:GetPropertyChangedSignal("ClientFeatures")):Once(function()
        -- Line: 1377
        -- upvalues: self (val)
        self.attemptVoiceRejoin:Fire()
    end)

    self.AvatarChatService:EnableVoice()
end

function u442:ChangeVoiceJoinProgress(a2) -- Line: 1383
    self.VoiceJoinProgress = a2
    self.VoiceJoinProgressChanged:Fire(self.VoiceJoinProgress)
end

function u442.setOptions(a1, a2) -- Line: 1388; types: a1: table, a2: table
    a1.options = a2
end

function u442.ShouldShowJoinVoiceOnDisconnect(a1) -- Line: 1392; upvalues: VOICE_JOIN_PROGRESS (val)
    return a1:IsSeamlessVoice() and a1.VoiceJoinProgress == VOICE_JOIN_PROGRESS.Suspended
end

function u442:IsSeamlessVoice()
    -- Line: 1396
    -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (val)
    -- upvalues: GetFFlagCheckUniversePlaceBeforeSuspending (val), Constants (val)
    if GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() and not self.options.allowSeamlessVoice then
        return false
    end

    local v1 = self:FetchAgeVerificationOverlay()

    if type(v1) == "table" and v1 and v1.voiceSettings then
        if GetFFlagCheckUniversePlaceBeforeSuspending() and not self:verifyUniverseAndPlaceCanUseVoice() then
            return false
        end

        local seamlessVoiceStatus = v1.voiceSettings.seamlessVoiceStatus
        local v2 = true

        if seamlessVoiceStatus ~= Constants.SeamlessVoiceStatus.EnabledExistingUser then
            v2 = seamlessVoiceStatus == Constants.SeamlessVoiceStatus.EnabledNewUser
        end

        return v2
    end

    return false
end

function u442:HasSeamlessVoiceFeature(a2)
    -- Line: 1418
    -- upvalues: GetFFlagEnableSeamlessVoiceFeature (val), Utils (val), Constants (val)
    if self.options.allowSeamlessVoice and self:verifyUniverseAndPlaceCanUseVoice() then
        local v1
        local v2 = self:FetchAgeVerificationOverlay()

        if not self:_isValidAgeVerificationOverlayData(v2) then
            return false
        end

        local seamlessVoiceVariant = v2.voiceSettings.seamlessVoiceVariant

        if not seamlessVoiceVariant then
            return false
        end

        if not GetFFlagEnableSeamlessVoiceFeature() then
            local v3 = {}

            v3[Constants.SeamlessVoiceFeatures.ConnectDisconnect] = function(a1)
                -- Line: 1463
                -- upvalues: Constants (upval)
                return a1 ~= Constants.SeamlessVoiceVariants.Control
            end

            v3[Constants.SeamlessVoiceFeatures.HearingWithoutMicPermissions] = function(a1)
                -- Line: 1466
                -- upvalues: Constants (upval)
                return a1 == Constants.SeamlessVoiceVariants.HearingWithoutMicPermissions
            end

            v1 = v3[a2]

            if v1 then
                return v1(seamlessVoiceVariant)
            end

            return false
        end

        if type(a2) == "string" then
            a2 = {a2}
        end

        if not GetFFlagEnableSeamlessVoiceFeature(a2) then
            return false
        end

        v1 = {}

        for k, v in pairs((Utils.jsonDecode(seamlessVoiceVariant))) do
            v1[v] = true
        end

        if #a2 == 1
            and a2[1] == Constants.SeamlessVoiceFeatures.ConnectDisconnect
            and seamlessVoiceVariant == Constants.SeamlessVoiceVariants.OnlyConnectDisconnect then
            return true
        end

        for k2, i in pairs(a2) do
            if not v1[i] then
                return false
            end
        end

        return true
    end

    return false
end

function u442.IsNewSeamlessVoiceUserDisconnect(a1) -- Line: 1480; upvalues: Constants (val)
    if a1.options.allowSeamlessVoice and a1:verifyUniverseAndPlaceCanUseVoice() then
        local v1 = a1:FetchAgeVerificationOverlay()

        if not a1:_isValidAgeVerificationOverlayData(v1)
            or v1.voiceSettings.seamlessVoiceStatus
                ~= Constants.SeamlessVoiceStatus.EnabledNewUser then
            return false
        end

        local success, err = pcall(function() -- Line: 1499; upvalues: a1 (val), Constants (upval)
            return a1.AppStorageService:GetItem(Constants.SEAMLESS_VOICE_FTUX_KEY)
        end)

        return success and err == "false"
    end

    return false
end

function u442._isValidAgeVerificationOverlayData(a1, a2) -- Line: 1507; types: a1: table, a2: table?
    local voiceSettings = false

    if type(a2) == "table" then
        voiceSettings = a2 and a2.voiceSettings
    end

    return voiceSettings
end

function u442:UserInInExperienceUpsellTreatment() -- Line: 1511; upvalues: Constants (val)
    local v1 = self:FetchAgeVerificationOverlay()

    if not v1 then
        return false
    end

    local showVoiceInExperienceUpsellVariant = v1.showVoiceInExperienceUpsellVariant
    local v2 = true

    if showVoiceInExperienceUpsellVariant ~= Constants.IN_EXP_UPSELL_VARIANT.VARIANT1 then
        v2 = true

        if showVoiceInExperienceUpsellVariant ~= Constants.IN_EXP_UPSELL_VARIANT.VARIANT2 then
            v2 = showVoiceInExperienceUpsellVariant == Constants.IN_EXP_UPSELL_VARIANT.VARIANT3
        end
    end

    return v2
end

function u442:UserOnlyEligibleForVoice() -- Line: 1523
    local communicationPermissionsResult = self.communicationPermissionsResult

    if not communicationPermissionsResult
        or not communicationPermissionsResult.voiceSettings
        or not communicationPermissionsResult.universePlaceVoiceEnabledSettings then
        self:FetchVoicePermissions()

        communicationPermissionsResult = self.communicationPermissionsResult
    end

    return communicationPermissionsResult.voiceSettings.isUserVerifiedForVoice
        and not communicationPermissionsResult.voiceSettings.isVoiceEnabled
            and communicationPermissionsResult.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice
end

function u442.UserOnlyEligibleForVoiceViaOverlay(a1) -- Line: 1535
    local v1 = a1:FetchAgeVerificationOverlay()

    if not a1:_isValidAgeVerificationOverlayData(v1) then
        return false
    end

    return v1.voiceSettings.isVerifiedForVoice
        and not v1.voiceSettings.isVoiceEnabled
            and v1.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice
end

function u442:UserVoiceEnabled() -- Line: 1548
    local communicationPermissionsResult = self.communicationPermissionsResult

    if communicationPermissionsResult
        and communicationPermissionsResult.voiceSettings
        and communicationPermissionsResult.universePlaceVoiceEnabledSettings then
        return communicationPermissionsResult.voiceSettings.isVoiceEnabled
            and communicationPermissionsResult.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice
    end

    return false
end

function u442:UserEligibleForInExperienceUpsell() -- Line: 1558; upvalues: GetFFlagEnableVoiceSignal (val)
    local v1
    local v2 = self:UserOnlyEligibleForVoice()

    if not v2 then
        return false
    end

    if GetFFlagEnableVoiceSignal() then
        v1 = self:UserInInExperienceUpsellTreatment()
        return v2 and v1
    end

    v1 = self:FetchAgeVerificationOverlay()

    return v2 and v1 and v1.showVoiceInExperienceUpsell
end

function u442:canUseServiceAsync()
    -- Line: 1579
    -- upvalues: FFlagSkipVoiceInTeamCreateViewer (val), RunService (val), Promise (val), u147 (val)
    -- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (val), GetFFlagEnableVoiceSignal (val)
    -- upvalues: VOICE_JOIN_PROGRESS (val), VOICE_CHAT_AVAILABILITY (val), VoiceChatService (val), u159 (val)
    -- upvalues: IXPServiceWrapper (val), u188 (val), u194 (val)
    if FFlagSkipVoiceInTeamCreateViewer and RunService:IsTeamCreateViewer() then
        if self.options.passInitErrorInPromiseReject then
            return Promise.reject({code = "INIT_ERROR_CONTEXT_NOT_ENABLED"})
        end

        return Promise.reject()
    end

    if self.available == nil and game:GetEngineFeature("VoiceChatSupported") then
        if not self.canUseServicePromise then
            self.canUseServicePromise = (Promise.defer(function(a1, a2)
                -- Line: 1596
                -- upvalues: self (val), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice (upval)
                -- upvalues: GetFFlagEnableVoiceSignal (upval), VOICE_JOIN_PROGRESS (upval), u147 (upval)
                -- upvalues: VOICE_CHAT_AVAILABILITY (upval), VoiceChatService (upval), u159 (upval)
                -- upvalues: IXPServiceWrapper (upval), u188 (upval), u194 (upval)
                local err, success
                local v1 = self:userAndPlaceCanUseVoice()

                if GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() then
                    self.canUseServiceResult = v1
                    self:emit("OnCanUseServiceResult", v1)
                end

                if GetFFlagEnableVoiceSignal()
                    and self.VoiceJoinProgress == VOICE_JOIN_PROGRESS.Suspended then
                    u147:debug("Place is voice enabled but user is not, delaying voice rejection")
                    self.attemptVoiceRejoin.Event:Wait()
                    u147:debug("Attempting voice rejoin")

                    self.communicationPermissionsResult.voiceSettings.isVoiceEnabled = true
                    self.userEligible = true
                    self.initializedPostSuspension = true

                    a1()
                    self:ChangeVoiceJoinProgress(VOICE_JOIN_PROGRESS.Joining)

                    return
                end

                if not v1 then
                    u147:info("Voice access denied")

                    self.available = VOICE_CHAT_AVAILABILITY.UserNotAvailable

                    if self.options.passInitErrorInPromiseReject then
                        a2({code = "INIT_ERROR_USER_NOT_AVAILABLE"})
                        return
                    end

                    a2()

                    return
                end

                if not game:GetEngineFeature("VoiceChatEnabledRccProperties") then
                    if u159 then
                        IXPServiceWrapper:WaitForInitialization()

                        success, err = pcall(function()
                            -- Line: 1656
                            -- upvalues: IXPServiceWrapper (upval), u188 (upval)
                            return IXPServiceWrapper:GetLayerData(u188)
                        end)

                        if success and err and err[u194] ~= nil then
                            self.userEligible = err[u194]
                            IXPServiceWrapper:LogUserLayerExposure(u188)
                        end

                        if self.userEligible then
                            a1()
                            return
                        end

                        if self.options.passInitErrorInPromiseReject then
                            a2({code = "INIT_ERROR_IXP_NOT_ELIGIBLE"})
                            return
                        end

                        a2()

                        return
                    end

                    self.userEligible = true
                    a1()

                    return
                end

                if VoiceChatService.VoiceChatEnabledForUniverseOnRcc
                    and VoiceChatService.VoiceChatEnabledForPlaceOnRcc then
                    if not u159 then
                        self.userEligible = true
                        a1()

                        return
                    end

                    IXPServiceWrapper:WaitForInitialization()

                    success, err = pcall(function() -- Line: 1656; upvalues: IXPServiceWrapper (upval), u188 (upval)
                        return IXPServiceWrapper:GetLayerData(u188)
                    end)

                    if success and err and err[u194] ~= nil then
                        self.userEligible = err[u194]
                        IXPServiceWrapper:LogUserLayerExposure(u188)
                    end

                    if self.userEligible then
                        a1()
                        return
                    end

                    if self.options.passInitErrorInPromiseReject then
                        a2({code = "INIT_ERROR_IXP_NOT_ELIGIBLE"})
                        return
                    end

                    a2()

                    return
                end

                u147:debug("Disabling voice chat due to RCC Response. Universe: {}, Place: {}", VoiceChatService.VoiceChatEnabledForUniverseOnRcc, VoiceChatService.VoiceChatEnabledForPlaceOnRcc)

                if not VoiceChatService.VoiceChatEnabledForUniverseOnRcc then
                    self:_reportJoinFailed("universeNotEnabled")
                elseif not VoiceChatService.VoiceChatEnabledForPlaceOnRcc then
                    self:_reportJoinFailed("placeNotEnabled")
                end

                self.available = VOICE_CHAT_AVAILABILITY.PlaceNotAvailable

                if self.options.passInitErrorInPromiseReject then
                    a2({code = "INIT_ERROR_PLACE_NOT_AVAILABLE"})
                    return
                end

                a2()
            end)):andThen(function() -- Line: 1678; upvalues: self (val)
                return self:requestMicPermission()
            end)
        end

        return self.canUseServicePromise
    end

    u147:debug("Voice Chat is not Available, rejecting canUseService promise")

    if self.options.passInitErrorInPromiseReject then
        return Promise.reject({code = "INIT_ERROR_VOICE_NOT_SUPPORTED"})
    end

    return Promise.reject()
end

function u442:_setRecentUserState(a2, a3) -- Line: 1685; upvalues: Cryo (val)
    local v1 = Cryo.Dictionary.join(
        self.recentUsersInteractionData[tostring(a2)] or {},
        a3
    )
    self.recentUsersInteractionData = Cryo.Dictionary.join(
        self.recentUsersInteractionData,
        {[tostring(a2)] = v1}
    )
end

function u442.getRecentUsersInteractionData(a1) -- Line: 1695
    a1:_updateRecentUsersInteractionData()
    return a1.recentUsersInteractionData
end

function u442:GetSignalREvent(a2) -- Line: 1700
    return self.SignalREventTable[a2].Event
end

function u442:StartModerationSignal()
    -- Line: 1705
    -- upvalues: u147 (val), GetFFlagVoiceChatClientRewriteMasterLua (val), VoiceChatService (val)
    if not self.playerModeratedConnection then
        self.playerModeratedConnection = (self:GetSignalREvent("ParticipantModeratedFromVoice")):Connect(function()
            -- Line: 1708
            -- upvalues: u147 (upval), self (val), GetFFlagVoiceChatClientRewriteMasterLua (upval)
            -- upvalues: VoiceChatService (upval)
            u147:debug("User Moderated")

            self.previousSessionId = self.service:GetSessionId()
            self:emit("OnPlayerModerated")

            if GetFFlagVoiceChatClientRewriteMasterLua() then
                VoiceChatService:notifyServerACSCleanup()
                VoiceChatService:leaveVoice()

                return
            end

            VoiceChatService:notifyServerACSCleanup()
            self.service:Leave()
        end)
    end
end

function u442.LeaveVoiceForRestriction(a1)
    -- Line: 1724
    -- upvalues: VoiceChatService (val), GetFFlagVoiceChatClientRewriteMasterLua (val)
    if not a1.service then
        return
    end

    a1.previousSessionId = a1.service:GetSessionId()
    VoiceChatService:notifyServerACSCleanup()

    if GetFFlagVoiceChatClientRewriteMasterLua() then
        VoiceChatService:leaveVoice()
        return
    end

    a1.service:Leave()
end

function u442:StopModerationSignal() -- Line: 1737
    if self.playerModeratedConnection then
        self.playerModeratedConnection:Disconnect()

        self.playerModeratedConnection = nil
    end
end

function u442:_updateRecentUsersInteractionData()
    -- Line: 1744
    -- upvalues: u153 (val), GetFFlagClearUserFromRecentVoiceDataOnLeave (val), Players (val)
    -- upvalues: GetFIntVoiceUsersInteractionExpiryTimeSeconds (val), Cryo (val)
    local v1 = os.time()
    local v2 = {}

    if self.recentUsersInteractionData then
        local isMuted, v3, v4, v5, v6
        local v7 = self

        for k, v in pairs(self.recentUsersInteractionData) do
            v5 = if not u153 then v7.participants[k] else v7.participants[tostring(k)]
            v6 = GetFFlagClearUserFromRecentVoiceDataOnLeave()
                and not Players:GetPlayerByUserId((tonumber(k)))
            v4 = v1 - v.lastHeardTime
            v3 = GetFIntVoiceUsersInteractionExpiryTimeSeconds() <= v4
            isMuted = if v5 then v5.isMuted else true

            if not v3 then
                if v6 then
                    v2[k] = Cryo.None
                end
            elseif isMuted or v6 then
                v2[k] = Cryo.None
            end
        end

        v7.recentUsersInteractionData = Cryo.Dictionary.join(v7.recentUsersInteractionData, v2)
    end
end

function u442:SetupParticipantListeners()
    -- Line: 1768
    -- upvalues: u147 (val), GetFFlagClearUserFromRecentVoiceDataOnLeave (val), u153 (val)
    -- upvalues: GetFFlagFixGetPlayerByUserIdStringCast (val), Players (val), VoiceChatService (val)
    -- upvalues: FFlagEnablePartyVoiceChangersInLua (val), GetFFlagBatchVoiceParticipantsUpdates (val), u326 (val)
    -- upvalues: GetFFlagMicConsumerRegistry (val), GetFFlagCoreMicManagerRefactor (val)
    -- upvalues: FFlagMicSyncVoiceDeviceAcrossRejoin (val), GetFFlagVoiceChatClientRewriteMasterLua (val), u285 (val)
    -- upvalues: FFlagMicIndicatorRequiresVoiceDevice (val), u296 (val), u300 (val), EngineFeature (val)
    -- upvalues: GetFFlagEnableVoiceSignal (val), VOICE_JOIN_PROGRESS (val), VoiceVolumeControlsEligibility (val)
    -- upvalues: FFlagFindVoiceChatDeviceByTag (val), Utils (val), u279 (val)
    -- upvalues: MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY (val), GetFFlagLocalMutedNilFix (val)
    -- upvalues: GetFFlagLuaConsumePlayerModerated (val), GetFFlagEnableVoiceReverseNudge (val), u398 (val)
    self:ensureInitialized("setup participant listeners")

    if not self.participants then
        self.participants = {}
        self.recentUsersInteractionData = {}
        self.updatedParticipants = {}
        self.participantConnection = self.service.ParticipantsStateChanged:Connect(function(a1, a2, a3)
            -- Line: 1777
            -- upvalues: u147 (upval), GetFFlagClearUserFromRecentVoiceDataOnLeave (upval), self (val), u153 (upval)
            -- upvalues: GetFFlagFixGetPlayerByUserIdStringCast (upval), Players (upval), VoiceChatService (upval)
            -- upvalues: FFlagEnablePartyVoiceChangersInLua (upval), GetFFlagBatchVoiceParticipantsUpdates (upval)
            -- upvalues: u326 (upval)
            local PlayerByUserId, isMutedLocally, isVoiceChangerActive, userId, v1, v2, v3, v4,
                voiceCapturedDuringVideoCapture
            u147:trace("Participants state changed")

            for i, v in ipairs(a1) do
                if not GetFFlagClearUserFromRecentVoiceDataOnLeave()
                    and not self.participants[tostring(v)].isMuted then
                    v1 = {lastHeardTime = os.time()}
                    self:_setRecentUserState(v, v1)
                end

                self.participants[(tostring(v))] = nil
                self.participantLeft:Fire(self.participants, v)
                self:emit("OnVoiceParticipantRemoved", v)
            end

            for i2, i3 in ipairs(a2) do
                self.participantJoined:Fire(self.participants, i3)
                self:emit("OnVoiceParticipantAdded", i3)
            end

            for k, j in pairs(v3) do
                userId = j.userId
                v4 = if not u153 then
                    self.participants[userId]
                else
                    self.participants[tostring(userId)]

                if not j.isMuted or v4 and not v4.isMuted then
                    v2 = {lastHeardTime = os.time()}
                    PlayerByUserId = if not GetFFlagFixGetPlayerByUserIdStringCast() then
                        Players:GetPlayerByUserId(userId)
                    else
                        Players:GetPlayerByUserId((tonumber(userId)))
                    v2.player = PlayerByUserId

                    self:_setRecentUserState(userId, v2)
                end

                if not v4 or v4.isMuted ~= j.isMuted then
                    self:emit("OnVoiceParticipantToggleMuted", userId, j.isMuted)
                end

                if VoiceChatService.UseNewAudioApi then
                    j.isMutedLocally = not not self.mutedPlayers[userId]
                end

                if VoiceChatService.UseNewAudioApi then
                    isMutedLocally = if not self.mutedPlayers[userId] then
                        j.isMutedLocally
                    else
                        not not self.mutedPlayers[userId]
                    j.isMutedLocally = isMutedLocally
                end

                if FFlagEnablePartyVoiceChangersInLua and VoiceChatService.UseNewAudioApi then
                    isVoiceChangerActive = if not self.voiceChangerActivePlayers[userId] then
                        j.isVoiceChangerActive
                    else
                        self.voiceChangerActivePlayers[userId]
                    j.isVoiceChangerActive = isVoiceChangerActive
                end

                if self.muteAll then
                    j.isMutedLocally = true
                end

                self.participants[tostring(userId)] = j

                if GetFFlagBatchVoiceParticipantsUpdates() then
                    self.updatedParticipants[tostring(userId)] = j
                end

                if u326 and self.CaptureService:IsCapturingVideo() then
                    voiceCapturedDuringVideoCapture = self.voiceCapturedDuringVideoCapture
                        or j.isSignalActive
                    self.voiceCapturedDuringVideoCapture = voiceCapturedDuringVideoCapture
                end
            end

            self:_updateRecentUsersInteractionData()

            if not self.shouldThrottleParticipantUpdate then
                if #v3 > 0 then
                    self.participantsUpdate:Fire(if not GetFFlagBatchVoiceParticipantsUpdates() then self.participants else self.updatedParticipants)

                    self.updatedParticipants = {}
                end

                return
            end

            local v5 = tick()

            if self.participantsStateThrottleTime <= v5 - self.lastParticipantsStateUpdate
                and #v3 > 0 then
                self.lastParticipantsStateUpdate = v5
                self.participantsUpdate:Fire(if not GetFFlagBatchVoiceParticipantsUpdates() then self.participants else self.updatedParticipants)

                self.updatedParticipants = {}

                return
            end

            if #v3 > 0 then
                local v6 = self.participantsStateThrottleTime
                    - (v5 - self.lastParticipantsStateUpdate)
                self.lastStateUpdateCounter = (self.lastStateUpdateCounter + 1) % 100
                local lastStateUpdateCounter = self.lastStateUpdateCounter

                task.wait(v6)

                if lastStateUpdateCounter == self.lastStateUpdateCounter then
                    self.participantsUpdate:Fire(if not GetFFlagBatchVoiceParticipantsUpdates() then self.participants else self.updatedParticipants)

                    self.updatedParticipants = {}
                end
            end
        end)
        local u18 = GetFFlagMicConsumerRegistry()

        if u18 then
            u18 = GetFFlagCoreMicManagerRefactor()
        end

        local function onStateChanged(a1, a2)
            -- Line: 1897
            -- upvalues: self (val), FFlagMicSyncVoiceDeviceAcrossRejoin (upval)
            -- upvalues: GetFFlagVoiceChatClientRewriteMasterLua (upval), u147 (upval), u285 (upval), u18 (val)
            -- upvalues: FFlagMicIndicatorRequiresVoiceDevice (upval), u296 (upval), u300 (upval), EngineFeature (upval)
            -- upvalues: GetFFlagEnableVoiceSignal (upval), VOICE_JOIN_PROGRESS (upval)
            -- upvalues: VoiceVolumeControlsEligibility (upval), VoiceChatService (upval)
            self:emit("OnStateChanged", a1, a2)

            local v1 = a2 == Enum.VoiceChatState.Failed
            local v2 = a2 == Enum.VoiceChatState.Joining
            local v3 = a2 == Enum.VoiceChatState.Leaving
            local v4 = a2 == Enum.VoiceChatState.Ended
            local v5 = self.service:IsPublishPaused()

            if FFlagMicSyncVoiceDeviceAcrossRejoin then
                self:_registerVoiceChatConsumerOnJoined(a2)

                local v6, v7 = self:_applyVoiceRejoinMicState(a2, v2, v5)
                v2 = v6
                v5 = v7
            end

            if v5 == self.localMuted or v1 or v2 or v3 then
                if v2 or v3 or v4 then
                    self.localMuted = nil
                end
            elseif not v4 then
                self.localMuted = v5
                self.muteChanged:Fire(v5)
            elseif v2 or v3 or v4 then
                self.localMuted = nil
            end

            if GetFFlagVoiceChatClientRewriteMasterLua()
                and a2 == Enum.VoiceChatState.Joined
                and self.isInCall
                and v5 ~= self.callMutedState then
                u147:debug("In call, setting local muted to call muted state {}", self.callMutedState)
                self:ToggleMic("InitInCall")
            end

            if u285 and a2 == Enum.VoiceChatState.Joined then
                self:StartModerationSignal()
            end

            if a2 == Enum.VoiceChatState.Joined then
                self:_syncLocalAudioDeviceActive()
            end

            if a2 == Enum.VoiceChatState.Leaving then
                if not self.previousGroupId then
                    self.previousGroupId = self.service:GetGroupId()
                end

                self.previousMutedState = self.service:IsPublishPaused()
            end

            if a2 == Enum.VoiceChatState.Ended or v1 then
                self.participants = {}
                self.localMuted = nil

                if u18 then
                    self.micManager:UnregisterConsumer("voice_chat")
                end

                if FFlagMicIndicatorRequiresVoiceDevice then
                    self:_clearVoiceConsumerDevice()
                end

                if u296 then
                    self._voiceVolumeEligibilityReported = false
                end

                self.participantsUpdate:Fire(self.participants)

                if u285 then
                    self:StopModerationSignal()
                end

                self:_syncLocalAudioDeviceActive()

                if v1 then
                    u147:debug("State Changed to Failed. Reason: {}", (self.service:GetAndClearCallFailureMessage()))
                end

                if a1 == Enum.VoiceChatState.Joining
                    or a1 == Enum.VoiceChatState.JoiningRetry
                    or a1 == Enum.VoiceChatState.Joined then
                    if a2 == Enum.VoiceChatState.Ended then
                        u147:debug("State Changed to Ended from {}", a1)
                    end

                    if not self:IsSeamlessVoice() or self:GetVoiceConnectCookieValue() then
                        self:emit("OnRetryRequested")
                    end
                end

                if u300 and EngineFeature then
                    self:ReportVoiceVolumeImpressionsIfNeeded()
                end
            end

            if GetFFlagEnableVoiceSignal()
                and self.VoiceJoinProgress == VOICE_JOIN_PROGRESS.Joining
                and a2 == Enum.VoiceChatState.Joined then
                self:ChangeVoiceJoinProgress(VOICE_JOIN_PROGRESS.Joined)
                self:emit("OnVoiceJoin")
            end

            if u300 and EngineFeature and a2 == Enum.VoiceChatState.Joined then
                self._voiceJoinTimestampMs = DateTime.now().UnixTimestampMillis
                self._voiceVolumeSliderEligibleAtJoin = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
            end

            if u296
                and EngineFeature
                and a2 == Enum.VoiceChatState.Joined
                and not self._voiceVolumeEligibilityReported then
                local success, err = pcall(function() -- Line: 2012
                    return UserSettings():GetService("UserGameSettings").VoiceChatVolume
                end)
                local UseNewAudioApi = VoiceChatService.UseNewAudioApi
                local v8 = VoiceVolumeControlsEligibility.isCreatorVoiceVolumeControlsEnabled()
                local VoiceAnalyticsData = self:GetVoiceAnalyticsData()

                self.Analytics:reportVoiceVolumeEligibility({
                    playSessionId = VoiceAnalyticsData.playSessionId,
                    voiceSessionId = VoiceAnalyticsData.voiceSessionId,
                    voiceChatVolume = if not success then nil else err,
                    usesNewAudioApi = UseNewAudioApi,
                    enablesVoiceVolumeControls = v8,
                    isEligible = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, UseNewAudioApi),
                })

                self._voiceVolumeEligibilityReported = true
            end
        end

        if self.service.VoiceChatState
            and self.service.VoiceChatState == Enum.VoiceChatState.Joined then
            u147:debug("Joined voice chat {}", self.service.VoiceChatState)
            onStateChanged(nil, Enum.VoiceChatState.Joined)
        end

        self.stateConnection = self.service.StateChanged:Connect(onStateChanged)

        if GetFFlagCoreMicManagerRefactor() then
            local LocalPlayer
            self.micManager:SetupMicActivityListener(self.service)

            if not GetFFlagMicConsumerRegistry() then
                if GetFFlagMicConsumerRegistry() then
                    LocalPlayer = Players.LocalPlayer
                    self.micManager:RegisterConsumer({
                        id = "voice_chat",
                        consumerType = "VoiceChat",
                        device = if LocalPlayer then
                            if not FFlagFindVoiceChatDeviceByTag then
                                LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
                            else
                                if not Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then
                                    LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
                                else
                                    Utils.findVoiceChatAudioDeviceInput(LocalPlayer)
                        else
                            nil,
                    })
                end
            elseif FFlagMicIndicatorRequiresVoiceDevice then
                self:_registerVoiceConsumerWhenDeviceReady()
            elseif GetFFlagMicConsumerRegistry() then
                LocalPlayer = Players.LocalPlayer
                self.micManager:RegisterConsumer({
                    id = "voice_chat",
                    consumerType = "VoiceChat",
                    device = if LocalPlayer then
                        if not FFlagFindVoiceChatDeviceByTag then
                            LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
                        else
                            if not Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then
                                LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
                            else
                                Utils.findVoiceChatAudioDeviceInput(LocalPlayer)
                    else
                        nil,
                })
            end
        elseif not u279 or not VoiceChatService.UseNewAudioApi then
            if MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY <= (self.service:GetVoiceChatApiVersion()) then
                self.micConnection = self.service.PlayerMicActivitySignalChange:Connect(function(a1)
                    -- Line: 2065
                    -- upvalues: u326 (upval), self (val), GetFFlagLocalMutedNilFix (upval)
                    if u326 and self.CaptureService:IsCapturingVideo() then
                        local voiceCapturedDuringVideoCapture = self.voiceCapturedDuringVideoCapture
                            or a1.isActive
                        self.voiceCapturedDuringVideoCapture = voiceCapturedDuringVideoCapture
                    end

                    self.isTalking = a1.isActive

                    if not GetFFlagLocalMutedNilFix() then
                        if not self.localMuted then
                            self.talkingChanged:Fire(self.isTalking)
                        end

                        return
                    end

                    if self.localMuted ~= false then
                        return
                    end

                    self.talkingChanged:Fire(self.isTalking)
                end)
            end
        elseif not self.localMeteringTask then
            self.localMeteringTask = task.spawn(function() -- Line: 2056; upvalues: self (val)
                while true do
                    self:UpdateLocalMetering()
                    task.wait()
                end
            end)
        end

        if GetFFlagLuaConsumePlayerModerated() then
            self:StartModerationSignal()
        elseif game:GetEngineFeature("VoiceChatServicePlayerModeratedEvent") then
            self.playerModeratedConnection = self.service.LocalPlayerModerated:connect(function()
                -- Line: 2091
                -- upvalues: u147 (upval), self (val), GetFFlagVoiceChatClientRewriteMasterLua (upval)
                -- upvalues: VoiceChatService (upval)
                u147:debug("User Moderated old")

                self.previousSessionId = self.service:GetSessionId()
                self:emit("OnPlayerModerated")

                if GetFFlagVoiceChatClientRewriteMasterLua() then
                    VoiceChatService:leaveVoice()
                    return
                end

                self.service:Leave()
            end)
        end

        u147:trace("Setting up voice nudge handlers")

        self.voiceToxicityModalConnection = (self:GetSignalREvent("VoiceToxicityModal")):Connect(function(a1)
            -- Line: 2104
            -- upvalues: self (val)
            self.Analytics:reportReceivedNudge(a1, (self:GetNudgeAnalyticsData()))
            self:emit("OnVoiceToxicityModal")
        end)
        self.VoiceToxicityToastConnection = (self:GetSignalREvent("VoiceToxicityToast")):Connect(function(a1)
            -- Line: 2110
            -- upvalues: self (val)
            self.Analytics:reportReceivedNudge(a1, (self:GetNudgeAnalyticsData()))
            self:emit("OnVoiceToxicityToast")
        end)

        if GetFFlagEnableVoiceReverseNudge() then
            u147:trace("Setting up voice reverse nudge handlers")

            self.voiceReverseNudgeConnection = (self:GetSignalREvent("VoiceReverseNudgeIconColorChange")):Connect(function(a1)
                -- Line: 2117
                -- upvalues: self (val)
                self:emit("OnVoiceReverseNudgeIconColorChange", a1)
            end)
        end

        self.blockConnection = self.BlockStatusChanged:Connect(function(a1, a2)
            -- Line: 2122
            -- upvalues: self (val), u147 (upval), Utils (upval)
            -- types: a1: number, a2: boolean
            if not a2 then
                u147:debug("UnBlocking {}", (Utils.shorten(a1)))
                self.service:SubscribeUnblock(a1)

                return
            end

            if not self.participants[tostring(a1)] then
                return
            end

            u147:debug("Blocking {}", (Utils.shorten(a1)))
            self.service:SubscribeBlock(a1)
        end)

        if VoiceChatService.UseNewAudioApi then
            self:hookupAudioDeviceInputListener()
        end

        if self.service.TempSetMicMutedToggleMic then
            self.tempSetMicMutedToggleMicConnection = self.service.TempSetMicMutedToggleMic:connect(function()
                -- Line: 2140
                -- upvalues: self (val)
                self:ToggleMic("TempSetMicMutedToggleMic")
            end)
        end

        if u326 then
            self.videoCaptureInProgressConnection = self.CaptureService.VideoCaptureInProgress:connect(function(a1)
                -- Line: 2147
                -- upvalues: self (val), u398 (upval)
                -- types: a1: boolean
                if a1 then
                    self.voiceCapturedDuringVideoCapture = false
                    return
                end

                self.TelemetryService:LogEvent(
                    u398,
                    {customFields = {voiceCaptured = self.voiceCapturedDuringVideoCapture}}
                )
            end)
        end
    end
end

local u1046 = nil

function u442.CheckAudioInputExists(a1) -- Line: 2162; upvalues: u147 (val), u1046 (ref), Promise (val), Cryo (val)
    u147:trace("Checking for AudioDeviceInput")

    if not u1046 then
        u1046 = Promise.new(function(a1_2, a2) -- Line: 2165; upvalues: Cryo (upval), a1 (val), u147 (upval)
            if not (#Cryo.Dictionary.keys(a1.audioDevices) > 0) then
                a1.audioDeviceInputAdded.Event:Connect(function() -- Line: 2170; upvalues: u147 (upval), a1_2 (val)
                    u147:trace("Found new AudioDeviceInput")
                    a1_2()
                end)
                return
            end

            u147:trace("Found existing AudioDeviceInput")
            a1_2()
        end)
    end

    return u1046
end

function u442:checkAndUpdateSequence(a2, a3) -- Line: 2180; types: self: table, a2: string, a3: number
    if not a3 then
        return 0
    end

    if not self.SequenceNumbers[a2] then
        self.SequenceNumbers[a2] = a3
        return 0
    end

    local v1 = a3 - self.SequenceNumbers[a2]

    if v1 > 0 then
        self.SequenceNumbers[a2] = a3
    end

    return v1 - 1
end

local function isIgnoredAudioInput(a1) -- Line: 2207; upvalues: CoreGui (val); types: a1: userdata
    return a1:IsDescendantOf(CoreGui)
end

function u442:_onAudioDeviceInputAdded(a2)
    -- Line: 2211
    -- upvalues: FFlagExpChatDictation (val), CoreGui (val), u147 (val), FFlagMicIndicatorRequiresVoiceDevice (val)
    -- upvalues: FFlagFindVoiceChatDeviceByTag (val), Players (val), Utils (val), VoiceChatService (val)
    -- types: self: table, a2: userdata
    if FFlagExpChatDictation and a2:IsDescendantOf(CoreGui) then
        return
    end

    u147:debug("Found new audio device instance for {}", a2.Player and a2.Player.Name)

    self.audioDevices[a2] = (self:CreateAudioDeviceData(a2))

    if FFlagMicIndicatorRequiresVoiceDevice then
        self:_setLocalAudioDevice(a2, if not FFlagFindVoiceChatDeviceByTag then a2.Player == Players.LocalPlayer else if a2.Player == Players.LocalPlayer then not Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) or Utils.isVoiceChatAudioDeviceInput(a2) else false)
    end

    self:emit("OnAudioDeviceInputAdded")
    self:StartAnalysis(a2)
end

function u442:_registerVoiceConsumerWhenDeviceReady()
    -- Line: 2230
    -- upvalues: Players (val), FFlagFindVoiceChatDeviceByTag (val), Utils (val), VoiceChatService (val), u147 (val)
    local AudioDeviceInput
    local LocalPlayer = Players.LocalPlayer

    if not (if LocalPlayer then
            if not FFlagFindVoiceChatDeviceByTag then
                LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
            else
                if not Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then
                    LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
                else
                    Utils.findVoiceChatAudioDeviceInput(LocalPlayer)
        else
            nil)
        and VoiceChatService.UseNewAudioApi then
        u147:debug("No local AudioDeviceInput yet, registering voice consumer once it's added")

        self._voiceConsumerAwaitingDevice = true

        return
    end

    self:_registerVoiceConsumer(AudioDeviceInput)
end

function u442:_registerVoiceConsumerForLocalDevice(a2)
    -- Line: 2244
    -- upvalues: u147 (val)
    -- types: self: table, a2: userdata
    self._voiceConsumerAwaitingDevice = false
    u147:debug("Local AudioDeviceInput added, registering voice consumer")
    self:_registerVoiceConsumer(a2)
end

function u442:_registerVoiceConsumer(a2)
    -- Line: 2250
    -- upvalues: FFlagMicIndicatorRequiresVoiceDevice (val)
    -- types: self: table, a2: userdata?
    local v1 = self.micManager:RegisterConsumer({id = "voice_chat", consumerType = "VoiceChat", device = a2})

    if FFlagMicIndicatorRequiresVoiceDevice and v1 then
        self._voiceConsumerDevice = a2
    end
end

function u442:_clearVoiceConsumerDevice() -- Line: 2262
    self._voiceConsumerAwaitingDevice = false
    self._voiceConsumerDevice = nil
end

function u442:_setLocalAudioDevice(a2, a3)
    -- Line: 2269
    -- upvalues: u147 (val)
    -- types: self: table, a2: userdata, a3: boolean
    if a3 == (self._localAudioDevices[a2] ~= nil) then
        return
    end

    if not a3 then
        self._localAudioDevices[a2] = nil

        if self._voiceConsumerDevice == a2 then
            u147:debug("Voice consumer's AudioDeviceInput removed, registering voice consumer once a new one is added")
            self.micManager:UnregisterConsumer("voice_chat", true)

            self._voiceConsumerDevice = nil
            self._voiceConsumerAwaitingDevice = true
        end
    else
        self._localAudioDevices[a2] = true

        if self._voiceConsumerAwaitingDevice then
            self:_registerVoiceConsumerForLocalDevice(a2)
        end
    end

    self:emit("OnLocalAudioDeviceChanged")
end

function u442.HasLocalVoiceDevice(a1) -- Line: 2294; upvalues: VoiceChatService (val)
    if not VoiceChatService.UseNewAudioApi then
        return true
    end

    return next(a1._localAudioDevices) ~= nil
end

function u442:onInstanceAdded(a2) -- Line: 2301; types: self: table, a2: userdata
    if a2:IsA("AudioDeviceInput") then
        self:_onAudioDeviceInputAdded(a2)
    end
end

function u442:GetSendMuteEvent() -- Line: 2307; upvalues: RobloxReplicatedStorage (val)
    if not self.SendMuteEvent then
        self.SendMuteEvent = RobloxReplicatedStorage:WaitForChild("SetUserActive", 10)
    end

    return self.SendMuteEvent
end

function u442:GetToggleVoiceChangerEvent() -- Line: 2314; upvalues: ReplicatedStorage (val)
    if not self.SendVoiceChangerEvent then
        self.SendVoiceChangerEvent = ReplicatedStorage:WaitForChild("ToggleUserVoiceChanger", 10)
    end

    return self.SendVoiceChangerEvent
end

function u442:GetInputToModifierWire() -- Line: 2321; upvalues: Players (val)
    if not self.InputToModifierWire then
        self.InputToModifierWire = Players.LocalPlayer:FindFirstChild("InputToModifier")
    end

    return self.InputToModifierWire
end

function u442:GetPartyVoiceDeviceInput() -- Line: 2328; upvalues: Players (val)
    if not self.PartyVoiceDeviceInput then
        self.PartyVoiceDeviceInput = Players.LocalPlayer:FindFirstChild("PartyVoiceDeviceInput")
    end

    return self.PartyVoiceDeviceInput
end

function u442:GetSetVoicePackEvent() -- Line: 2336; upvalues: ReplicatedStorage (val)
    if not self.SetVoicePackEvent then
        self.SetVoicePackEvent = ReplicatedStorage:WaitForChild("SetVoicePack", 10)
    end

    return self.SetVoicePackEvent
end

function u442:GetVoiceChangerWasToggledEvent() -- Line: 2343; upvalues: ReplicatedStorage (val)
    if not self.VoiceChangerWasToggledEvent then
        self.VoiceChangerWasToggledEvent = ReplicatedStorage:WaitForChild("VoiceChangerWasToggled", 3)
    end

    return self.VoiceChangerWasToggledEvent
end

local function WireUp(a1, a2) -- Line: 2351; types: a1: userdata, a2: userdata
    local Wire = Instance.new("Wire")
    Wire.SourceInstance = a1
    Wire.TargetInstance = a2
    Wire.Parent = a2

    return Wire
end

local function GetAnalysisHost() -- Line: 2360; upvalues: RobloxReplicatedStorage (val)
    return RobloxReplicatedStorage
end

function u442.GetAnalyzer(a1, a2)
    -- Line: 2364
    -- upvalues: RobloxReplicatedStorage (val)
    -- types: a1: table, a2: userdata
    local v1 = a2.Name .. "_Analyzer"
    local v2 = RobloxReplicatedStorage:FindFirstChild(v1)

    if not v2 then
        v2 = Instance.new("AudioAnalyzer")
        v2.SpectrumEnabled = false
        v2.Name = v1
        v2.Parent = RobloxReplicatedStorage
    end

    return v2
end

local function toDecibels(a1) -- Line: 2377; types: a1: number
    return math.log10(a1) * 20
end

function u442:IsSignalActive(a2) -- Line: 2381; upvalues: u279 (val), Players (val); types: self: table, a2: number
    if not u279 then
        return false
    end

    local PlayerByUserId = Players:GetPlayerByUserId(a2)

    if not PlayerByUserId then
        return false
    end

    return -36 < math.log10((self:GetAnalyzer(PlayerByUserId)).PeakLevel) * 20
end

function u442.StopAnalysis(a1, a2)
    -- Line: 2395
    -- upvalues: u279 (val), RobloxReplicatedStorage (val)
    -- types: a1: table, a2: userdata
    local TargetInstance

    if not u279 then
        return
    end

    for i, j in a2:GetConnectedWires("Output") do
        TargetInstance = j.TargetInstance

        if TargetInstance and TargetInstance:IsDescendantOf(RobloxReplicatedStorage) then
            j:Destroy()
        end
    end
end

function u442:StartAnalysis(a2) -- Line: 2411; upvalues: u279 (val); types: self: table, a2: userdata
    if not u279 then
        return
    end

    self:StopAnalysis(a2)

    local Player = a2.Player

    if not Player then
        return
    end

    local Analyzer = self:GetAnalyzer(Player)
    local Wire = Instance.new("Wire")
    Wire.SourceInstance = a2
    Wire.TargetInstance = Analyzer
    Wire.Parent = Analyzer
end

function u442.GetVoiceConnectCookie(a1) -- Line: 2425; upvalues: Constants (val)
    local success, err = pcall(function() -- Line: 2426; upvalues: a1 (val), Constants (upval)
        return a1.AppStorageService:GetItem(Constants.VOICE_CONNECT_DISCONNECT_KEY_V3)
    end)

    if success and err then
        return err
    end

    return ""
end

function u442.GetVoiceConnectCookieValue(a1) -- Line: 2437; upvalues: Constants (val)
    local success, err = pcall(function() -- Line: 2438; upvalues: a1 (val), Constants (upval)
        return a1.AppStorageService:GetItem(Constants.VOICE_CONNECT_DISCONNECT_KEY_V3)
    end)

    if success then
        return err == "true"
    end

    return true
end

function u442.SetVoiceConnectCookieValue(a1, a2)
    -- Line: 2445
    -- upvalues: Constants (val)
    -- types: a1: table, a2: boolean
    return (pcall(function() -- Line: 2446; upvalues: a1 (val), Constants (upval), a2 (val)
        a1.AppStorageService:SetItem(Constants.VOICE_CONNECT_DISCONNECT_KEY_V3, (tostring(a2)))
        a1.AppStorageService:Flush()
    end))
end

function u442.GetVoiceRewarmCookie(a1) -- Line: 2453; upvalues: Constants (val), u147 (val)
    local success, err = pcall(function() -- Line: 2454; upvalues: a1 (val), Constants (upval)
        return a1.AppStorageService:GetItem(Constants.VOICE_REWARM_KEY)
    end)

    if success and err then
        u147:debug("Got voice re-warm cookie: {}", err)
        return err
    end

    u147:debug("Voice re-warm cookie not set, returning empty string")

    return ""
end

function u442.SetVoiceRewarmCookie(a1, a2)
    -- Line: 2467
    -- upvalues: u147 (val), Constants (val)
    -- types: a1: table, a2: string
    u147:debug("Setting voice re-warm cookie to {}", a2)

    pcall(function() -- Line: 2469; upvalues: a1 (val), Constants (upval), a2 (val)
        a1.AppStorageService:SetItem(Constants.VOICE_REWARM_KEY, (tostring(a2)))
        a1.AppStorageService:Flush()
    end)
end

function u442.ShouldRewarmUser(a1) -- Line: 2476
    local VoiceRewarmCookie = a1:GetVoiceRewarmCookie()

    if VoiceRewarmCookie == "" then
        return true
    end

    return (tonumber(VoiceRewarmCookie) or 0) < game:GetFastInt("VoiceRewarmReArmCount")
end

function u442.ConsumeVoiceRewarm(a1) -- Line: 2486
    a1:SetVoiceRewarmCookie((tostring((game:GetFastInt("VoiceRewarmReArmCount")))))
end

function u442.SetNewUserFTUXCookieValue(a1, a2)
    -- Line: 2490
    -- upvalues: Constants (val)
    -- types: a1: table, a2: boolean
    return (pcall(function() -- Line: 2491; upvalues: a1 (val), Constants (upval), a2 (val)
        a1.AppStorageService:SetItem(Constants.SEAMLESS_VOICE_FTUX_KEY, (tostring(a2)))
        a1.AppStorageService:Flush()
    end))
end

function u442:SetAndSyncActive(a2, a3)
    -- Line: 2498
    -- upvalues: GetFFlagCoreMicManagerRefactor (val), Players (val)
    -- types: self: table, a2: userdata, a3: boolean
    if GetFFlagCoreMicManagerRefactor() then
        return self.micManager:SetAndSyncActive(a2, a3)
    end

    a2.Active = a3
    local SendMuteEvent = self:GetSendMuteEvent()

    if SendMuteEvent and a2.Player == Players.LocalPlayer then
        SendMuteEvent:FireServer(a3)
    end
end

function u442:CreateAudioDeviceData(a2)
    -- Line: 2511
    -- upvalues: Players (val), EngineFeature_2 (val), FFlagHideMicWhileJoinVoiceShown (val)
    -- upvalues: GetFFlagCoreMicManagerRefactor (val), u147 (val), FFlagMicIndicatorRequiresVoiceDevice (val)
    -- upvalues: FFlagFindVoiceChatDeviceByTag (val), Utils (val), VoiceChatService (val), u263 (val)
    -- types: self: table, a2: userdata
    local SendMuteEvent, SendMuteEvent_2, v1
    local v2 = {}
    local u7 = a2.Player == Players.LocalPlayer

    if not EngineFeature_2 then
        if a2.Active then
            if self.muteAll and not u7 then
                a2.Active = false
            end

            if a2.Player and self.mutedPlayers[a2.Player.UserId] then
                a2.Active = false
            end
        end
    elseif not a2.MutedByLocalUser then
        if self.muteAll and not u7 then
            a2.MutedByLocalUser = true
        end

        if a2.Player and self.mutedPlayers[a2.Player.UserId] then
            a2.MutedByLocalUser = true
        end
    end

    if a2.Active and u7 and self.localMuted == nil then
        self:SetAndSyncActive(a2, false)
    end

    local u48 = FFlagHideMicWhileJoinVoiceShown

    if u48 then
        u48 = GetFFlagCoreMicManagerRefactor()
    end

    if not u48 or not u7 or self.localMuted == nil then
        if not u7 or self.localMuted == nil or self.localMuted == not a2.Active then
            if self.isInCall and u7 then
                v1 = not self.callMutedState
                u147:debug("Overwriting Active State to match Iris call. .Active = {}", v1)

                a2.Active = v1
                SendMuteEvent_2 = self:GetSendMuteEvent()

                if SendMuteEvent_2 then
                    SendMuteEvent_2:FireServer(v1)
                end
            end
        elseif not self.isInCall then
            u147:debug("Mismatch between LocalMuted and device.Active")

            v1 = not self.localMuted
            a2.Active = v1
            SendMuteEvent = self:GetSendMuteEvent()

            if SendMuteEvent then
                SendMuteEvent:FireServer(v1)
            end
        elseif self.isInCall and u7 then
            v1 = not self.callMutedState
            u147:debug("Overwriting Active State to match Iris call. .Active = {}", v1)

            a2.Active = v1
            SendMuteEvent_2 = self:GetSendMuteEvent()

            if SendMuteEvent_2 then
                SendMuteEvent_2:FireServer(v1)
            end
        end
    elseif not self.isInCall then
        v1 = self.micManager:_shouldLocalAudioDeviceBeActive()

        if a2.Active ~= v1 then
            u147:debug("Mismatch between the mic state and device.Active")
            self:SetAndSyncActive(a2, v1)
        end
    elseif not u7 or self.localMuted == nil or self.localMuted == not a2.Active then
        if self.isInCall and u7 then
            v1 = not self.callMutedState
            u147:debug("Overwriting Active State to match Iris call. .Active = {}", v1)

            a2.Active = v1
            SendMuteEvent_2 = self:GetSendMuteEvent()

            if SendMuteEvent_2 then
                SendMuteEvent_2:FireServer(v1)
            end
        end
    elseif not self.isInCall then
        u147:debug("Mismatch between LocalMuted and device.Active")

        v1 = not self.localMuted
        a2.Active = v1
        SendMuteEvent = self:GetSendMuteEvent()

        if SendMuteEvent then
            SendMuteEvent:FireServer(v1)
        end
    elseif self.isInCall and u7 then
        v1 = not self.callMutedState
        u147:debug("Overwriting Active State to match Iris call. .Active = {}", v1)

        a2.Active = v1
        SendMuteEvent_2 = self:GetSendMuteEvent()

        if SendMuteEvent_2 then
            SendMuteEvent_2:FireServer(v1)
        end
    end

    v2.onPlayerChanged = (a2:GetPropertyChangedSignal("Player")):Connect(function()
        -- Line: 2570
        -- upvalues: u7 (ref), a2 (val), Players (upval), self (val), u147 (upval), u48 (val), EngineFeature_2 (upval)
        -- upvalues: FFlagMicIndicatorRequiresVoiceDevice (upval), FFlagFindVoiceChatDeviceByTag (upval), Utils (upval)
        -- upvalues: VoiceChatService (upval)
        u7 = a2.Player == Players.LocalPlayer

        if not u7 then
            if self.muteAll or a2.Player and self.mutedPlayers[a2.Player.UserId] then
                if not EngineFeature_2 then
                    a2.Active = false
                else
                    a2.MutedByLocalUser = true
                end
            end
        else
            local v1

            if not a2.Active then
                if not u48 then
                    if self.localMuted ~= nil and self.localMuted ~= not a2.Active then
                        u147:debug("Mismatch between LocalMuted and device.Active")
                        self:SetAndSyncActive(a2, not self.localMuted)
                    end
                elseif self.localMuted ~= nil then
                    v1 = self.micManager:_shouldLocalAudioDeviceBeActive()

                    if a2.Active ~= v1 then
                        u147:debug("Mismatch between the mic state and device.Active")
                        self:SetAndSyncActive(a2, v1)
                    end
                elseif self.localMuted ~= nil and self.localMuted ~= not a2.Active then
                    u147:debug("Mismatch between LocalMuted and device.Active")
                    self:SetAndSyncActive(a2, not self.localMuted)
                end
            elseif self.localMuted == nil then
                u147:debug("Player is still in connecting state, setting Active to false")
                self:SetAndSyncActive(a2, false)
            elseif not u48 then
                if self.localMuted ~= nil and self.localMuted ~= not a2.Active then
                    u147:debug("Mismatch between LocalMuted and device.Active")
                    self:SetAndSyncActive(a2, not self.localMuted)
                end
            elseif self.localMuted ~= nil then
                v1 = self.micManager:_shouldLocalAudioDeviceBeActive()

                if a2.Active ~= v1 then
                    u147:debug("Mismatch between the mic state and device.Active")
                    self:SetAndSyncActive(a2, v1)
                end
            elseif self.localMuted ~= nil and self.localMuted ~= not a2.Active then
                u147:debug("Mismatch between LocalMuted and device.Active")
                self:SetAndSyncActive(a2, not self.localMuted)
            end
        end

        if FFlagMicIndicatorRequiresVoiceDevice then
            self:_setLocalAudioDevice(a2, if not FFlagFindVoiceChatDeviceByTag then u7 else if a2.Player == Players.LocalPlayer then not Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) or Utils.isVoiceChatAudioDeviceInput(a2) else false)
        end

        self:emit("OnDevicePlayerChanged")
        self:StartAnalysis(a2)
    end)
    v2.onMutedChanged = (a2:GetPropertyChangedSignal("Muted")):Connect(function() -- Line: 2607; upvalues: self (val)
        self:emit("OnDeviceMuteChanged")
    end)

    if not EngineFeature_2 then
        v2.onActiveChanged = (a2:GetPropertyChangedSignal("Active")):Connect(function()
            -- Line: 2612
            -- upvalues: self (val), u7 (ref), a2 (val)
            self:emit("OnDeviceActiveChanged")

            if self.muteAll and not u7 then
                a2.Active = false
            end

            if a2.Player and self.mutedPlayers[a2.Player.UserId] then
                a2.Active = false
            end
        end)
    elseif u263 then
        v2.onActiveChanged = (a2:GetPropertyChangedSignal("Active")):Connect(function()
            -- Line: 2623
            -- upvalues: self (val)
            self:emit("OnDeviceActiveChanged")
        end)
        v2.onMutedByLocalUserChanged = (a2:GetPropertyChangedSignal("MutedByLocalUser")):Connect(function()
            -- Line: 2626
            -- upvalues: self (val)
            self:emit("OnDeviceMutedByLocalUserChanged")
        end)
    end

    if VoiceChatService.UseNewAudioApi then
        v2.onActiveChangedDisconnectGuard = (a2:GetPropertyChangedSignal("Active")):Connect(function()
            -- Line: 2632
            -- upvalues: a2 (val), Players (upval), self (val)
            if a2.Active
                and a2.Player == Players.LocalPlayer
                and self.localMuted == nil then
                self:SetAndSyncActive(a2, false)
            end
        end)
    end

    return v2
end

function u442:onInstanceRemove(a2)
    -- Line: 2642
    -- upvalues: FFlagExpChatDictation (val), CoreGui (val), u147 (val), EngineFeature_2 (val), u263 (val)
    -- upvalues: FFlagMicIndicatorRequiresVoiceDevice (val), u279 (val)
    -- types: self: table, a2: userdata
    if a2:IsA("AudioDeviceInput") then
        if FFlagExpChatDictation and a2:IsDescendantOf(CoreGui) then
            return
        end

        self:StopAnalysis(a2)
        u147:trace("Removing AudioDeviceInput {} {} {}", a2, "for user", a2.Player and a2.Player.UserId)

        local v1 = self.audioDevices[a2]

        if v1 then
            if not EngineFeature_2 then
                v1.onActiveChanged:Disconnect()
            elseif u263 then
                if v1.onActiveChanged then
                    v1.onActiveChanged:Disconnect()
                end

                if v1.onMutedByLocalUserChanged then
                    v1.onMutedByLocalUserChanged:Disconnect()
                end
            end

            v1.onMutedChanged:Disconnect()
            v1.onPlayerChanged:Disconnect()

            if v1.onActiveChangedDisconnectGuard then
                v1.onActiveChangedDisconnectGuard:Disconnect()
            end
        end

        self.audioDevices[a2] = nil

        if FFlagMicIndicatorRequiresVoiceDevice then
            self:_setLocalAudioDevice(a2, false)
        end

        self:emit("OnAudioDeviceInputRemoved")

        if u279 and a2.Player then
            self:GetAnalyzer(a2.Player):Destroy()
        end
    end
end

function u442:hookupAudioDeviceInputListener()
    -- Line: 2679
    -- upvalues: u147 (val), Players (val), FFlagUseAudioDeviceInputAddedSignal (val), SoundService (val)
    -- upvalues: VoiceChatService (val), CollectionService (val), Utils (val)
    u147:debug("Hooking up audio device listeners")

    local LocalPlayer = Players.LocalPlayer

    if not FFlagUseAudioDeviceInputAddedSignal then
        SoundService.AudioInstanceAdded:Connect(function(a1) -- Line: 2687; upvalues: self (val)
            self:onInstanceAdded(a1)
        end)
    else
        SoundService.AudioDeviceInputAdded:Connect(function(a1) -- Line: 2683; upvalues: self (val)
            self:_onAudioDeviceInputAdded(a1)
        end)
    end

    local AudioDeviceInput = LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
    u147:debug("Found local user audio device {}", AudioDeviceInput)

    if AudioDeviceInput then
        self:onInstanceAdded(AudioDeviceInput)
    end

    if VoiceChatService.EnableDefaultVoice then
        u147:debug("Creating default voice listener")

        if not game:GetEngineFeature("SoundServiceControlsDefaultListenerLocation") then
            local AudioListener = Instance.new("AudioListener")
            AudioListener.Parent = workspace.CurrentCamera
            local Wire = Instance.new("Wire")
            Wire.Parent = AudioListener
            local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
            AudioDeviceOutput.Parent = Wire
            Wire.SourceInstance = AudioListener
            Wire.TargetInstance = AudioDeviceOutput
        end

        for i, j in CollectionService:GetTagged("RbxDefaultVoiceEmitter") do
            Utils.destroyDefaultEmitter(j)
        end

        ;(CollectionService:GetInstanceAddedSignal("RbxDefaultVoiceEmitter")):Connect(Utils.destroyDefaultEmitter)
        LocalPlayer.CharacterAdded:Connect(Utils.avoidEmitting)

        if LocalPlayer.Character then
            Utils.avoidEmitting(LocalPlayer.Character)
        end
    end

    game.DescendantRemoving:Connect(function(a1) -- Line: 2723; upvalues: self (val)
        self:onInstanceRemove(a1)
    end)

    for k, n in game:GetDescendants() do
        self:onInstanceAdded(n)
    end

    Players.PlayerRemoving:Connect(function(a1) -- Line: 2732; upvalues: self (val)
        for i in self.audioDevices do
            if i.Player and i.Player == a1 then
                self:onInstanceRemove(i)
            end
        end
    end)
end

function u442.RejoinCurrentChannel(a1) -- Line: 2742; upvalues: u147 (val)
    pcall(function() -- Line: 2743; upvalues: a1 (val), u147 (upval)
        local GroupId = a1.service:GetGroupId()

        if GroupId and GroupId ~= "" then
            local v1 = a1.service:IsPublishPaused()
            a1.service:Leave()
            u147:debug("Rejoining current channel {}", GroupId)

            a1.participants = {}
            a1.participantsUpdate:Fire(a1.participants)

            if not a1.service:JoinByGroupIdToken(GroupId, v1, true) then
                a1:emit("OnInitialJoinFailed")
            end
        end
    end)
end

function u442.RejoinChannel(a1, a2, a3) -- Line: 2759; upvalues: u147 (val)
    u147:debug("Rejoining previous channel {} with mute status {}", a2, a3)

    if a2 and a2 ~= "" then
        pcall(function() -- Line: 2763; upvalues: a1 (val), a2 (val), a3 (val)
            a1.service:Leave()

            a1.participants = {}
            a1.participantsUpdate:Fire(a1.participants)

            if not a1.service:JoinByGroupIdToken(a2, a3, true) then
                a1:emit("OnInitialJoinFailed")
            end
        end)
    end
end

function u442.RejoinVoice(a1)
    -- Line: 2775
    -- upvalues: GetFFlagVoiceChatClientRewriteMasterLua (val), u147 (val), VoiceChatService (val)
    if GetFFlagVoiceChatClientRewriteMasterLua() then
        u147:debug("Rejoining voice")

        a1.participants = {}
        a1.participantsUpdate:Fire(a1.participants)
        VoiceChatService:rejoinVoice()
    end
end

function u442:watchSignalR() -- Line: 2786; upvalues: WATCHED_NAMESPACES (val), Utils (val), u147 (val)
    self.signalRConnection = self.NotificationService.RobloxEventReceived:Connect(function(a1)
        -- Line: 2787
        -- upvalues: WATCHED_NAMESPACES (upval), Utils (upval), self (val), u147 (upval)
        -- types: a1: table
        local namespace = a1.namespace

        if not WATCHED_NAMESPACES[namespace] then
            return
        end

        local v1 = Utils.jsonDecode(a1.detail)
        local v2 = self.SignalREventTable[v1.type]

        if v2 then
            v2:Fire(v1)
        end

        local SequenceNumber = v1.SequenceNumber
        u147:trace("SignalR message {}: {}", namespace, SequenceNumber)

        local v3 = self:checkAndUpdateSequence(namespace, SequenceNumber)

        if v3 > 0 then
            self.Analytics:reportReconnectDueToMissedSequence()
            return
        end

        if v3 < -1 then
            self.Analytics:reportOutOfOrderSequence()
        end
    end)
    self.signalRConnectionChanged = self.NotificationService.RobloxConnectionChanged:Connect(function(a1, a2, a3, a4)
        -- Line: 2811
        -- upvalues: u147 (upval), Utils (upval), WATCHED_NAMESPACES (upval), self (val)
        if a1 == "signalR" then
            local v1

            if a2 ~= Enum.ConnectionState.Connected then
                u147:info("SignalR disconnected")
                return
            end

            for k, v in pairs(Utils.jsonDecode(a4)) do
                if WATCHED_NAMESPACES[k] then
                    u147:trace("SignalR message {}: {}", k, v)

                    v1 = self:checkAndUpdateSequence(k, v)

                    if v1 > 0 then
                        self.Analytics:reportReconnectDueToMissedSequence()
                    elseif v1 < -1 then
                        self.Analytics:reportOutOfOrderSequence()
                    end
                end
            end
        end
    end)
end

function u442.StopSignalRConnection(a1) -- Line: 2836
    if a1.signalRConnectionChanged then
        a1.signalRConnectionChanged:Disconnect()

        a1.signalRConnectionChanged = nil
    end

    if a1.signalRConnection then
        a1.signalRConnection:Disconnect()

        a1.signalRConnection = nil
    end
end

function u442.getService(a1) -- Line: 2847
    return a1.service
end

function u442:ToggleMic(a2)
    -- Line: 2851
    -- upvalues: GetFFlagCoreMicManagerRefactor (val), u147 (val), GetFFlagJoinWithoutMicPermissions (val)
    -- upvalues: PERMISSION_STATE (val), PermissionsProtocol (val), VoiceChatService (val), Players (val)
    -- types: self: table, a2: string?
    local v1
    self:ensureInitialized("toggle mic")

    if GetFFlagCoreMicManagerRefactor() then
        return self.micManager:SetMicActive(self.micManager.localMuted, a2)
    end

    if self.localMuted == nil then
        u147:trace("ToggleMic context: {} - Voice not connected yet", a2)
        return
    end

    u147:trace("ToggleMic context: {}", a2)

    if GetFFlagJoinWithoutMicPermissions() then
        if self.permissionState == PERMISSION_STATE.PENDING_MIC then
            u147:debug("In pending mic mode, requesting permission")

            local v2 = {PermissionsProtocol.Permissions.MICROPHONE_ACCESS}
            self:emit(
                "GetPermissions",
                function(a1) -- Line: 2867; upvalues: self (val), PERMISSION_STATE (upval), u147 (upval), a2 (val)
                    local LISTEN_AND_TALK = if not a1.hasMicPermissions then
                        PERMISSION_STATE.LISTEN_ONLY
                    else
                        PERMISSION_STATE.LISTEN_AND_TALK
                    self.permissionState = LISTEN_AND_TALK

                    u147:debug("Got permissions, setting state to {}", self.permissionState)
                    self:ToggleMic(a2)
                end,
                v2,
                false
            )

            return
        end

        if self.permissionState == PERMISSION_STATE.LISTEN_ONLY then
            u147:debug("User tried to unmute despite being in listen only mode")
            self:emit("OnPermissionRequested")

            return
        end
    end

    if self.isPlayerWatchingAd then
        u147:trace("User is watching an ad, skipping toggling mic")
        return
    end

    if not VoiceChatService.UseNewAudioApi then
        v1 = not self.service:IsPublishPaused()
        u147:trace("Setting self mute to {} context: {}", v1, a2)
        self.service:PublishPause(v1)

        self.localMuted = v1
        self.muteChanged:Fire(v1)
    else
        self.localMuted = not self.localMuted
        v1 = not self.localMuted

        u147:trace("Setting self mute to {} context: {}", v1, a2)

        local SendMuteEvent = self:GetSendMuteEvent()

        if not SendMuteEvent then
            u147:error("Could not find SendMuteEvent")
        else
            SendMuteEvent:FireServer(v1)

            for i in self.audioDevices do
                if i.Player and i.Player == Players.LocalPlayer then
                    i.Active = v1
                end
            end

            self.muteChanged:Fire(self.localMuted)
        end
    end

    if not self.localMuted then
        self.talkingChanged:Fire(self.isTalking)
        self:emit("OnShowDataConsentToast")
    end

    if a2 then
        self.Analytics:reportVoiceMuteSelf(
            (self:JoinWithVoiceMuteData({context = a2, muted = self.localMuted}))
        )
    end
end

function u442.ToggleVoiceChanger(a1, a2)
    -- Line: 2929
    -- upvalues: VoiceChatService (val), u147 (val)
    -- types: a1: table, a2: string?
    a1:ensureInitialized("toggle voice changer")

    if a1.localMuted == nil then
        return
    end

    if VoiceChatService.UseNewAudioApi then
        a1.isVoiceChangerActive = not a1.isVoiceChangerActive
        u147:trace("setting voice changer active to {}", a1.isVoiceChangerActive)

        local ToggleVoiceChangerEvent = a1:GetToggleVoiceChangerEvent()

        if not ToggleVoiceChangerEvent then
            u147:error("Could not find ToggleVoiceChangerEvent")
            return
        end

        ToggleVoiceChangerEvent:FireServer(a1.isVoiceChangerActive)
        a1.voiceChangerChanged:Fire(a1.isVoiceChangerActive)

        return
    end

    a1.isVoiceChangerActive = false
    u147:trace("forcibly disabling voice changer since using old audio api", a1.isVoiceChangerActive)

    local ToggleVoiceChangerEvent_2 = a1:GetToggleVoiceChangerEvent()

    if not ToggleVoiceChangerEvent_2 then
        u147:error("Could not find ToggleVoiceChangerEvent")
        return
    end

    ToggleVoiceChangerEvent_2:FireServer(a1.isVoiceChangerActive)
    a1.voiceChangerChanged:Fire(a1.isVoiceChangerActive)
end

function u442.ToggleVoiceChangerHearMyself(a1, a2)
    -- Line: 2959
    -- upvalues: VoiceChatService (val), u147 (val)
    -- types: a1: table, a2: string?
    if a1.localMuted == nil then
        return
    end

    if VoiceChatService.UseNewAudioApi then
        a1.isVoiceChangerHearMyselfActive = not a1.isVoiceChangerHearMyselfActive
        local InputToModifierWire = a1:GetInputToModifierWire()
        local PartyVoiceDeviceInput = a1:GetPartyVoiceDeviceInput()

        if InputToModifierWire and PartyVoiceDeviceInput then
            u147:trace("setting voice changer hear myself active to {}", a1.isVoiceChangerHearMyselfActive)

            if not a1.isVoiceChangerHearMyselfActive then
                InputToModifierWire.SourceInstance = nil
            else
                InputToModifierWire.SourceInstance = PartyVoiceDeviceInput
            end

            a1.voiceChangerHearMyselfChanged:Fire(a1.isVoiceChangerHearMyselfActive)

            return
        end

        u147:error("Could not find InputToModifierWire or PartyVoiceDeviceInput")
    end
end

function u442.SetVoicePack(a1, a2)
    -- Line: 2984
    -- upvalues: VoiceChatService (val), u147 (val)
    -- types: a1: table, a2: string
    a1:ensureInitialized("set voice pack")

    if a1.localMuted == nil then
        return
    end

    if VoiceChatService.UseNewAudioApi then
        a1.currentVoicePack = a2
        u147:trace("setting current voice pack to {}", a1.currentVoicePack)

        local SetVoicePackEvent = a1:GetSetVoicePackEvent()

        if SetVoicePackEvent then
            SetVoicePackEvent:FireServer("VoicePack_" .. a1.currentVoicePack)
            return
        end

        u147:error("Could not find SetVoicePackEvent")
    end
end

function u442:JoinWithVoiceMuteData(a2) -- Line: 3003; upvalues: Players (val), Cryo (val)
    return Cryo.Dictionary.join(
        {
            userId = Players.LocalPlayer.UserId,
            clientSessionId = self:GetSessionId(),
            channelId = self:GetChannelId(),
        },
        a2
    )
end

function u442:_reportJoinFailed(a2, a3) -- Line: 3012
    self.Analytics:reportVoiceChatJoinResult(false, a2, a3)
    self:emit("OnReportJoinFailed", a2)
end

function u442:_registerVoiceChatConsumerOnJoined(a2)
    -- Line: 3017
    -- upvalues: GetFFlagMicConsumerRegistry (val), GetFFlagCoreMicManagerRefactor (val)
    -- upvalues: FFlagMicIndicatorRequiresVoiceDevice (val), Players (val), FFlagFindVoiceChatDeviceByTag (val)
    -- upvalues: Utils (val), VoiceChatService (val)
    if GetFFlagMicConsumerRegistry()
        and GetFFlagCoreMicManagerRefactor()
        and a2 == Enum.VoiceChatState.Joined then
        if FFlagMicIndicatorRequiresVoiceDevice then
            self:_registerVoiceConsumerWhenDeviceReady()
            return
        end

        local LocalPlayer = Players.LocalPlayer
        self.micManager:RegisterConsumer({
            id = "voice_chat",
            consumerType = "VoiceChat",
            device = if LocalPlayer then
                if not FFlagFindVoiceChatDeviceByTag then
                    LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
                else
                    if not Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then
                        LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
                    else
                        Utils.findVoiceChatAudioDeviceInput(LocalPlayer)
            else
                nil,
        })
    end
end

function u442:_applyVoiceRejoinMicState(a2, a3, a4)
    -- Line: 3045
    -- upvalues: GetFFlagCoreMicManagerRefactor (val), VoiceChatService (val)
    -- types: self: table, a3: boolean, a4: boolean
    if self.localMuted ~= nil then
        self._mutedBeforeRejoin = self.localMuted
    end

    local v1 = if a2 ~= Enum.VoiceChatState.JoiningRetry then a3 else true

    if v1 then
        self.localMuted = nil
        self:_syncLocalAudioDeviceActive()

        return v1, a4
    end

    if a2 ~= Enum.VoiceChatState.Joined then
        return v1, a4
    end

    local v2 = self._mutedBeforeRejoin == true
    self._mutedBeforeRejoin = nil

    if v2 and a4 == false and GetFFlagCoreMicManagerRefactor() then
        if not VoiceChatService.UseNewAudioApi then
            self.service:PublishPause(true)
        end

        self.localMuted = true
        self.muteChanged:Fire(true)
        self:_syncLocalAudioDeviceActive()

        return v1, true
    end

    return v1, a4
end

function u442:_syncLocalAudioDeviceActive()
    -- Line: 3079
    -- upvalues: GetFFlagCoreMicManagerRefactor (val), VoiceChatService (val), Players (val)
    if GetFFlagCoreMicManagerRefactor() then
        return self.micManager:SyncLocalAudioDeviceActive()
    end

    if not VoiceChatService.UseNewAudioApi then
        return
    end

    local v1 = if self.localMuted ~= nil then not self.localMuted else false

    for i in self.audioDevices do
        if i.Player and i.Player == Players.LocalPlayer then
            i.Active = v1
        end
    end
end

function u442:_setupEarlyAudioDeviceGuard()
    -- Line: 3095
    -- upvalues: GetFFlagCoreMicManagerRefactor (val), VoiceChatService (val), FFlagExpChatDictation (val)
    -- upvalues: CoreGui (val), Players (val), FFlagUseAudioDeviceInputAddedSignal (val), SoundService (val)
    if GetFFlagCoreMicManagerRefactor() then
        return self.micManager:SetupEarlyAudioDeviceGuard()
    end

    local function shouldDeactivate(a1)
        -- Line: 3099
        -- upvalues: VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval), Players (upval)
        -- upvalues: self (val)
        -- types: a1: userdata
        local UseNewAudioApi = VoiceChatService.UseNewAudioApi

        if UseNewAudioApi then
            UseNewAudioApi = not (FFlagExpChatDictation and a1:IsDescendantOf(CoreGui))

            if UseNewAudioApi then
                UseNewAudioApi = false

                if a1.Player == Players.LocalPlayer then
                    UseNewAudioApi = a1.Active and self.localMuted == nil
                end
            end
        end

        return UseNewAudioApi
    end

    local function guardDevice(a1)
        -- Line: 3107
        -- upvalues: VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval), Players (upval)
        -- upvalues: self (val)
        -- types: a1: userdata
        local UseNewAudioApi = VoiceChatService.UseNewAudioApi

        if UseNewAudioApi then
            UseNewAudioApi = not (FFlagExpChatDictation and a1:IsDescendantOf(CoreGui))

            if UseNewAudioApi then
                UseNewAudioApi = false

                if a1.Player == Players.LocalPlayer then
                    UseNewAudioApi = a1.Active and self.localMuted == nil
                end
            end
        end

        if UseNewAudioApi then
            a1.Active = false
        end

        ;(a1:GetPropertyChangedSignal("Player")):Connect(function()
            -- Line: 3112
            -- upvalues: a1 (val), VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval)
            -- upvalues: Players (upval), self (upval)
            local v1 = a1
            local UseNewAudioApi = VoiceChatService.UseNewAudioApi

            if UseNewAudioApi then
                UseNewAudioApi = not (FFlagExpChatDictation and v1:IsDescendantOf(CoreGui))

                if UseNewAudioApi then
                    UseNewAudioApi = false

                    if v1.Player == Players.LocalPlayer then
                        UseNewAudioApi = v1.Active and self.localMuted == nil
                    end
                end
            end

            if UseNewAudioApi then
                a1.Active = false
            end
        end)

        ;(a1:GetPropertyChangedSignal("Active")):Connect(function()
            -- Line: 3118
            -- upvalues: a1 (val), VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval)
            -- upvalues: Players (upval), self (upval)
            local v1 = a1
            local UseNewAudioApi = VoiceChatService.UseNewAudioApi

            if UseNewAudioApi then
                UseNewAudioApi = not (FFlagExpChatDictation and v1:IsDescendantOf(CoreGui))

                if UseNewAudioApi then
                    UseNewAudioApi = false

                    if v1.Player == Players.LocalPlayer then
                        UseNewAudioApi = v1.Active and self.localMuted == nil
                    end
                end
            end

            if UseNewAudioApi then
                a1.Active = false
            end
        end)
    end

    if not FFlagUseAudioDeviceInputAddedSignal then
        SoundService.AudioInstanceAdded:Connect(function(a1) -- Line: 3130; upvalues: guardDevice (val)
            if a1:IsA("AudioDeviceInput") then
                guardDevice(a1)
            end
        end)
    else
        SoundService.AudioDeviceInputAdded:Connect(function(a1) -- Line: 3126; upvalues: guardDevice (val)
            guardDevice(a1)
        end)
    end

    for i, j in game:GetDescendants() do
        if j:IsA("AudioDeviceInput") then
            guardDevice(j)
        end
    end
end

function u442._waitForAdToStopPlaying(a1, a2) -- Line: 3147; upvalues: Promise (val), u147 (val)
    if not a2:IsAdPlaying() then
        return Promise.resolve()
    end

    u147:debug("Holding the voice join until the ad is done playing")

    return Promise.new(function(a1, a2_2, a3) -- Line: 3153; upvalues: a2 (val)
        local u3 = nil
        u3 = a2.AdPlayingChanged:Connect(function(a1_2)
            -- Line: 3155
            -- upvalues: u3 (ref), a1 (val)
            -- types: a1_2: boolean
            if not a1_2 then
                u3:Disconnect()
                a1()
            end
        end)

        a3(function() -- Line: 3161; upvalues: u3 (ref)
            u3:Disconnect()
        end)
    end)
end

function u442:_asyncInit()
    -- Line: 3167
    -- upvalues: FFlagVoiceDeferJoinWhileAdPlaying (val), Players (val), u147 (val)
    -- upvalues: MIN_VOICE_CHAT_API_VERSION_IS_CONTEXT_ENABLED (val), GetFFlagVoiceChatClientRewriteMasterLua (val)
    -- upvalues: VoiceChatService (val), Analytics (val), Promise (val)
    self:CheckCallState()
    self:_setupEarlyAudioDeviceGuard()

    local v1 = self:canUseServiceAsync()

    if FFlagVoiceDeferJoinWhileAdPlaying then
        v1 = v1:andThen(function(a1) -- Line: 3174; upvalues: self (val), Players (upval)
            return (self:_waitForAdToStopPlaying(Players)):andThen(function() -- Line: 3175; upvalues: a1 (val)
                return a1
            end)
        end)
    end

    return v1:andThen(function(a1)
        -- Line: 3181
        -- upvalues: u147 (upval), MIN_VOICE_CHAT_API_VERSION_IS_CONTEXT_ENABLED (upval), self (val)
        -- upvalues: GetFFlagVoiceChatClientRewriteMasterLua (upval), VoiceChatService (upval), Analytics (upval)
        -- upvalues: Promise (upval)
        local u7 = "VoiceChatService"

        if game:GetEngineFeature("UseNewVoiceChatService") then
            u7 = "VoiceChatInternal"
            u147:debug("Using VoiceChatInternal")
        end

        local success, err = pcall(function()
            -- Line: 3187
            -- upvalues: u7 (ref), MIN_VOICE_CHAT_API_VERSION_IS_CONTEXT_ENABLED (upval), self (upval)
            local v1 = game:GetService(u7)

            if v1 then
                if (v1:GetVoiceChatApiVersion()) < MIN_VOICE_CHAT_API_VERSION_IS_CONTEXT_ENABLED
                    or v1:IsContextVoiceEnabled() then
                    self.voiceEnabled = true
                    self.service = v1

                    self:SetupParticipantListeners()
                end
            end
        end)

        if not GetFFlagVoiceChatClientRewriteMasterLua() then
            local VoiceChatService_2 = game:GetService("VoiceChatService")

            if VoiceChatService_2 then
                VoiceChatService_2:joinVoice()
                u147:debug("Starting Voice Chat Client Join Operation")
            end
        else
            VoiceChatService:joinVoice()
            u147:debug("Starting Voice Chat Client Join Operation")
        end

        if not success then
            u147:warning("EnableVoiceChat flag is enabled but GetService panicked {}", err)
            self:_reportJoinFailed("getServiceFailed", Analytics.ERROR)

            if self.options.passInitErrorInPromiseReject then
                return (Promise.reject({code = "INIT_ERROR_GET_SERVICE_FAILED"}))
            end

            return (Promise.reject())
        end

        if self.service then
            self:emit("OnVoiceChatServiceInitialized")
            self:watchSignalR()

            return (Promise.resolve())
        end

        u147:debug("VoiceChatService is not set after init")
        self:_reportJoinFailed("contextNotEnabled")

        if self.options.passInitErrorInPromiseReject then
            return (Promise.reject({code = "INIT_ERROR_CONTEXT_NOT_ENABLED"}))
        end

        return (Promise.reject())
    end)
end

function u442:UpdateLocalMetering() -- Line: 3237; upvalues: GetFFlagCoreMicManagerRefactor (val), Players (val)
    if GetFFlagCoreMicManagerRefactor() then
        return self.micManager:UpdateLocalMetering()
    end

    self.isTalking = self:IsSignalActive(Players.LocalPlayer.UserId)

    if self.localMuted == false then
        self.talkingChanged:Fire(self.isTalking)
    end
end

function u442.asyncInit(a1)
    -- Line: 3248
    -- upvalues: u147 (val), Promise (val), Constants (val), GetFFlagCoreMicManagerRefactor (val)
    -- upvalues: FFlagEnablePartyVoiceChangersInLua (val), u153 (val)
    if a1.service then
        u147:trace("Manager already initialized")
        return Promise.resolve()
    end

    if not a1.initPromise then
        a1.initPromise = a1:_asyncInit()

        if a1.AdService then
            (function(a1) -- Line: 3258; upvalues: Constants (upval), GetFFlagCoreMicManagerRefactor (upval)
                local u1 = false
                a1.AdService.RewardedVideoAdStarted:Connect(function()
                    -- Line: 3260
                    -- upvalues: a1 (val), u1 (ref), Constants (upval), GetFFlagCoreMicManagerRefactor (upval)
                    if a1.localMuted == nil then
                        return
                    end

                    u1 = a1.localMuted

                    if not a1.localMuted then
                        a1:ToggleMic(Constants.REWARDED_VIDEO_AD_STARTED)
                    end

                    a1.isPlayerWatchingAd = true

                    if GetFFlagCoreMicManagerRefactor() then
                        a1.micManager:SetAdMuteBlocked(true)
                    end
                end)

                a1.AdService.RewardedVideoAdEnded:Connect(function()
                    -- Line: 3279
                    -- upvalues: a1 (val), GetFFlagCoreMicManagerRefactor (upval), u1 (ref), Constants (upval)
                    if a1.localMuted == nil then
                        return
                    end

                    a1.isPlayerWatchingAd = false

                    if GetFFlagCoreMicManagerRefactor() then
                        a1.micManager:SetAdMuteBlocked(false)
                    end

                    if u1 ~= a1.localMuted then
                        a1:ToggleMic(Constants.REWARDED_VIDEO_AD_ENDED)
                    end
                end)
            end)(a1)
        end

        if FFlagEnablePartyVoiceChangersInLua and not a1.voiceChangerWasToggledEvent then
            task.spawn(function() -- Line: 3302; upvalues: a1 (val), u153 (upval)
                local VoiceChangerWasToggledEvent = a1:GetVoiceChangerWasToggledEvent()

                if VoiceChangerWasToggledEvent then
                    VoiceChangerWasToggledEvent.OnClientEvent:Connect(function(a1_2, a2)
                        -- Line: 3306
                        -- upvalues: u153 (upval), a1 (upval)
                        -- types: a1_2: number, a2: boolean
                        local v1 = if not u153 then
                            a1.participants[a1_2]
                        else
                            a1.participants[tostring(a1_2)]

                        if v1 then
                            v1.isVoiceChangerActive = a2
                            a1.voiceChangerActivePlayers[a1_2] = a2

                            a1.participantsUpdate:Fire(a1.participants)
                        end
                    end)
                end
            end)
        end
    end

    return a1.initPromise
end

function u442.IsInitialized(a1) -- Line: 3326
    if a1.service then
        return true
    end

    return false
end

function u442:ensureInitialized(a2) -- Line: 3330
    if not self.service then
        error("[corescripts VCS Manager] " .. "Attempting to " .. a2 .. " before calling init")
    end
end

function u442:GetSessionId() -- Line: 3337
    self:ensureInitialized("get session id")
    return self.service:GetSessionId()
end

function u442:GetChannelId() -- Line: 3342
    self:ensureInitialized("get channel id")
    return self.service:GetChannelId()
end

function u442:Disconnect()
    -- Line: 3347
    -- upvalues: FFlagFaeEnablesVoiceDevice (val), FFlagMicIndicatorRequiresVoiceDevice (val)
    -- upvalues: GetFFlagCoreMicManagerRefactor (val), GetFFlagMicConsumerRegistry (val), u326 (val)
    if FFlagFaeEnablesVoiceDevice and self._userAudioEnabledConnection then
        self._userAudioEnabledConnection:Disconnect()

        self._userAudioEnabledConnection = nil
    end

    if FFlagMicIndicatorRequiresVoiceDevice then
        self:_clearVoiceConsumerDevice()
    end

    if GetFFlagCoreMicManagerRefactor() then
        if GetFFlagMicConsumerRegistry() then
            self.micManager:UnregisterConsumer("voice_chat")
        end

        self.micManager:Disconnect()
    end

    if self.participantConnection then
        self.participantConnection:Disconnect()

        self.participantConnection = nil
    end

    if self.stateConnection then
        self.stateConnection:Disconnect()

        self.stateConnection = nil
    end

    if self.micConnection then
        self.micConnection:Disconnect()

        self.micConnection = nil
    end

    if self.blockConnection then
        self.blockConnection:Disconnect()

        self.blockConnection = nil
    end

    if self.playerModeratedConnection then
        self.playerModeratedConnection:Disconnect()

        self.playerModeratedConnection = nil
    end

    if self.voiceToxicityModalConnection then
        self.voiceToxicityModalConnection:Disconnect()

        self.voiceToxicityModalConnection = nil
    end

    if self.VoiceToxicityToastConnection then
        self.VoiceToxicityToastConnection:Disconnect()

        self.VoiceToxicityToastConnection = nil
    end

    if self.voiceReverseNudgeConnection then
        self.voiceReverseNudgeConnection:Disconnect()

        self.voiceReverseNudgeConnection = nil
    end

    if self.tempSetMicMutedToggleMicConnection then
        self.tempSetMicMutedToggleMicConnection:Disconnect()

        self.tempSetMicMutedToggleMicConnection = nil
    end

    if u326 and self.videoCaptureInProgressConnection then
        self.videoCaptureInProgressConnection:Disconnect()

        self.videoCaptureInProgressConnection = nil
    end
end

function u442.RequestHidePublicVoiceUI(a1) -- Line: 3411
    task.defer(function() -- Line: 3412; upvalues: a1 (val)
        a1.setVoiceUIVisibility:Fire(false)
    end)
end

function u442.RequestShowPublicVoiceUI(a1) -- Line: 3417
    task.defer(function() -- Line: 3418; upvalues: a1 (val)
        a1.setVoiceUIVisibility:Fire(true)
    end)
end

u442.default = u442.new(BlockingUtility:GetAfterBlockedStatusChangedEvent(), PermissionsProtocol.default, HttpRbxApiService, nil, nil, nil, nil, nil, ThirdPartyUserService, nil, AdService)

if u300 and EngineFeature then
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        LocalPlayer.AncestryChanged:Connect(function(a1, a2) -- Line: 3445; upvalues: u442 (val)
            if a2 == nil then
                u442.default:ReportVoiceVolumeImpressionsIfNeeded()
            end
        end)
    end
end

return u442