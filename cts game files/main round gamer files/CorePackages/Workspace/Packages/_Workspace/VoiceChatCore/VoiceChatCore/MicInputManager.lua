-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.MicInputManager
-- Decompile time: 97.31 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local VoiceChatService = game:GetService("VoiceChatService")
local CoreGui = game:GetService("CoreGui")
local FFlagUseAudioDeviceInputAddedSignal = require(Parent.SharedFlags).FFlagUseAudioDeviceInputAddedSignal
local Constants = require(script.Parent.Constants)
local Flags = script.Parent.Flags
local Promise = require(Parent.Promise)
local PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol
local GetFFlagJoinWithoutMicPermissions = require(Parent.SharedFlags).GetFFlagJoinWithoutMicPermissions
local GetFFlagLocalMutedNilFix = require(Parent.SharedFlags).GetFFlagLocalMutedNilFix
local GetFFlagDebugVoiceChatMicPermissionCliBypass = require(Flags.GetFFlagDebugVoiceChatMicPermissionCliBypass)
local FFlagExpChatDictation = require(Parent.SharedFlags).FFlagExpChatDictation
local u60 = require(Flags.GetFFlagUseAudioAnalyzerForLocalMetering2)()
local GetFFlagMicConsumerRegistry = require(Flags.GetFFlagMicConsumerRegistry)
local FFlagMicSyncVoiceDeviceAcrossRejoin = require(Flags.FFlagMicSyncVoiceDeviceAcrossRejoin)
local FFlagMicPermissionCheckOnConsumerUnmute = require(Flags.FFlagMicPermissionCheckOnConsumerUnmute)
local FFlagMicRegistryIgnoreDefaultVoiceDevice = require(Flags.FFlagMicRegistryIgnoreDefaultVoiceDevice)
local FFlagMicPrivacyToastWithVoiceChat = require(Flags.FFlagMicPrivacyToastWithVoiceChat)
local FFlagAgeCheckJoinIntentUnmutes = require(Parent.SharedFlags).FFlagAgeCheckJoinIntentUnmutes
local FFlagHideMicWhileJoinVoiceShown = require(Parent.SharedFlags).FFlagHideMicWhileJoinVoiceShown
local FFlagFindVoiceChatDeviceByTag = require(Flags.FFlagFindVoiceChatDeviceByTag)
local Utils = require(script.Parent.Utils)
local PERMISSION_STATE = Constants.PERMISSION_STATE
local MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY = Constants.MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY
local u95 = {}
u95.__index = u95

function u95.new(a1)
    -- Line: 91
    -- upvalues: u95 (val), GetFFlagJoinWithoutMicPermissions (val), PERMISSION_STATE (val)
    -- upvalues: GetFFlagMicConsumerRegistry (val)
    -- types: a1: table
    local v1 = setmetatable(
        {},
        u95
    )
    v1.log = a1.log
    v1.callbacks = a1.callbacks
    v1.localMuted = nil
    v1.isTalking = false
    v1.permissionState = if not GetFFlagJoinWithoutMicPermissions() then nil else PERMISSION_STATE.IDLE
    v1.muteChanged = Instance.new("BindableEvent")
    v1.talkingChanged = Instance.new("BindableEvent")
    v1.permissionPromise = nil
    v1.isPlayerWatchingAd = false
    v1._connections = {}
    v1.localMeteringTask = nil

    if GetFFlagMicConsumerRegistry() then
        v1._consumers = {}
        v1._consumerCount = 0
        v1.hasConsumersChanged = Instance.new("BindableEvent")
        v1._activeConsumerType = nil
        v1._levelDetectionTask = nil
        v1._hasShownPrivacyToast = false
        v1._hasShownPermDeniedToast = false
        v1._micIndicatorReady = false
        v1._developerDeviceConnections = {}
        v1._developerAudioInstancesFolder = nil
        v1.levelChanged = Instance.new("BindableEvent")
        v1._lastLevel = 0
        v1._hasConsumerMicPermission = false
        v1._isRequestingConsumerMicPermission = false
    end

    return v1
end

local function isIgnoredAudioInput(a1) -- Line: 131; upvalues: CoreGui (val); types: a1: userdata
    return a1:IsDescendantOf(CoreGui)
end

local function isLocalDefaultVoiceDevice(a1)
    -- Line: 136
    -- upvalues: Players (val), VoiceChatService (val)
    -- types: a1: userdata
    local LocalPlayer = Players.LocalPlayer
    local v1 = false

    if LocalPlayer ~= nil then
        v1 = false

        if VoiceChatService.EnableDefaultVoice == true then
            v1 = LocalPlayer:FindFirstChildOfClass("AudioDeviceInput") == a1
        end
    end

    return v1
end

function u95:SetMicActive(a2, a3)
    -- Line: 143
    -- upvalues: GetFFlagJoinWithoutMicPermissions (val), PERMISSION_STATE (val), PermissionsProtocol (val)
    -- upvalues: VoiceChatService (val), GetFFlagMicConsumerRegistry (val), Players (val)
    -- upvalues: FFlagMicPrivacyToastWithVoiceChat (val)
    -- types: self: table, a2: boolean, a3: string?
    local v1

    if self.localMuted == nil then
        self.log:trace("SetMicActive context: {} - Voice not connected yet", a3)
        return
    end

    if self.localMuted == not a2 then
        return
    end

    self.log:trace("SetMicActive active: {} context: {}", a2, a3)

    if GetFFlagJoinWithoutMicPermissions() then
        if self.permissionState == PERMISSION_STATE.PENDING_MIC then
            self.log:debug("In pending mic mode, requesting permission")

            local emitGetPermissions = self.callbacks.emitGetPermissions
            local v2 = {PermissionsProtocol.Permissions.MICROPHONE_ACCESS}

            emitGetPermissions(
                function(a1) -- Line: 158; upvalues: self (val), PERMISSION_STATE (upval), a2 (val), a3 (val)
                    local LISTEN_AND_TALK = if not a1.hasMicPermissions then
                        PERMISSION_STATE.LISTEN_ONLY
                    else
                        PERMISSION_STATE.LISTEN_AND_TALK
                    self.permissionState = LISTEN_AND_TALK

                    self.log:debug("Got permissions, setting state to {}", self.permissionState)
                    self:SetMicActive(a2, a3)
                end,
                v2,
                false
            )

            return
        end

        if self.permissionState == PERMISSION_STATE.LISTEN_ONLY then
            self.log:debug("User tried to unmute despite being in listen only mode")
            self.callbacks.emitOnPermissionRequested()

            return
        end
    end

    if self.isPlayerWatchingAd then
        self.log:trace("User is watching an ad, skipping mic state change")
        return
    end

    if not VoiceChatService.UseNewAudioApi then
        v1 = self.callbacks.getService()
        self.log:trace("Setting self mute to {} context: {}", not a2, a3)
        v1:PublishPause(not a2)

        self.localMuted = not a2
        self.muteChanged:Fire(self.localMuted)
    else
        self.localMuted = not a2
        self.log:trace("Setting self mute to {} context: {}", a2, a3)

        v1 = self.callbacks.getSendMuteEvent()

        if not v1 then
            self.log:error("Could not find SendMuteEvent")
        else
            v1:FireServer(a2)

            local _micIndicatorReady = a2
                and (not GetFFlagMicConsumerRegistry() or self._micIndicatorReady)

            for i in self.callbacks.getAudioDevices() do
                if i.Player and i.Player == Players.LocalPlayer then
                    i.Active = _micIndicatorReady
                end
            end

            if GetFFlagMicConsumerRegistry() then
                for j, k in self._consumers do
                    if k.device and k.consumerType ~= "VoiceChat" then
                        k.device.Active = _micIndicatorReady
                    end
                end
            end

            self.muteChanged:Fire(self.localMuted)
        end
    end

    if not self.localMuted then
        self.talkingChanged:Fire(self.isTalking)
        self.callbacks.emitOnShowDataConsentToast()

        if FFlagMicPrivacyToastWithVoiceChat and GetFFlagMicConsumerRegistry() then
            self:_showPrivacyToastIfNonVoiceMicLive()
        end
    elseif GetFFlagMicConsumerRegistry() and self._lastLevel ~= 0 then
        self._lastLevel = 0
        self.levelChanged:Fire(0)
    end

    if a3 then
        self.callbacks.reportVoiceMuteSelf(
            self.callbacks.getJoinWithVoiceMuteData({context = a3, muted = self.localMuted})
        )
    end

    self:_assertDeviceStateConsistency()
end

function u95.SetLocalMuted(a1, a2) -- Line: 234; types: a1: table, a2: boolean?
    a1.localMuted = a2
end

function u95.SyncLocalAudioDeviceActive(a1)
    -- Line: 238
    -- upvalues: VoiceChatService (val), FFlagMicSyncVoiceDeviceAcrossRejoin (val), GetFFlagMicConsumerRegistry (val)
    -- upvalues: Players (val)
    if not VoiceChatService.UseNewAudioApi then
        return
    end

    if FFlagMicSyncVoiceDeviceAcrossRejoin then
        if a1:_setLocalPlayerAudioDevicesActive((a1:_shouldLocalAudioDeviceBeActive())) then
            a1:_syncLocalAudioDeviceActiveToServer()
        end

        a1:_assertDeviceStateConsistency()

        return
    end

    local _micIndicatorReady = false

    if a1.localMuted == false then
        _micIndicatorReady = not GetFFlagMicConsumerRegistry() or a1._micIndicatorReady
    end

    for i in a1.callbacks.getAudioDevices() do
        if i.Player and i.Player == Players.LocalPlayer then
            i.Active = _micIndicatorReady
        end
    end

    a1:_assertDeviceStateConsistency()
end

function u95._syncLocalAudioDeviceActiveToServer(a1) -- Line: 258
    task.spawn(function() -- Line: 259; upvalues: a1 (val)
        local v1 = a1.callbacks.getSendMuteEvent()

        if not v1 then
            return
        end

        local v2 = a1:_shouldLocalAudioDeviceBeActive()

        if a1:_setLocalPlayerAudioDevicesActive(v2) then
            v1:FireServer(v2)
        end
    end)
end

function u95:_shouldLocalAudioDeviceBeActive() -- Line: 271; upvalues: GetFFlagMicConsumerRegistry (val)
    local _micIndicatorReady = false

    if self.localMuted == false then
        _micIndicatorReady = not GetFFlagMicConsumerRegistry() or self._micIndicatorReady
    end

    return _micIndicatorReady
end

function u95:_setLocalPlayerAudioDevicesActive(a2)
    -- Line: 275
    -- upvalues: Players (val)
    -- types: self: table, a2: boolean
    local v1 = false

    for i in self.callbacks.getAudioDevices() do
        if i.Player and i.Player == Players.LocalPlayer then
            i.Active = a2
            v1 = true
        end
    end

    return v1
end

function u95.SetupEarlyAudioDeviceGuard(a1)
    -- Line: 286
    -- upvalues: VoiceChatService (val), FFlagExpChatDictation (val), CoreGui (val), Players (val)
    -- upvalues: FFlagUseAudioDeviceInputAddedSignal (val), SoundService (val)
    local function shouldDeactivate(a1_2)
        -- Line: 287
        -- upvalues: VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval), Players (upval), a1 (val)
        -- types: a1_2: userdata
        local UseNewAudioApi = VoiceChatService.UseNewAudioApi

        if UseNewAudioApi then
            UseNewAudioApi = not (FFlagExpChatDictation and a1_2:IsDescendantOf(CoreGui))

            if UseNewAudioApi then
                UseNewAudioApi = false

                if a1_2.Player == Players.LocalPlayer then
                    UseNewAudioApi = a1_2.Active and a1.localMuted == nil
                end
            end
        end

        return UseNewAudioApi
    end

    local function guardDevice(a1_2)
        -- Line: 295
        -- upvalues: VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval), Players (upval), a1 (val)
        -- types: a1_2: userdata
        local UseNewAudioApi = VoiceChatService.UseNewAudioApi

        if UseNewAudioApi then
            UseNewAudioApi = not (FFlagExpChatDictation and a1_2:IsDescendantOf(CoreGui))

            if UseNewAudioApi then
                UseNewAudioApi = false

                if a1_2.Player == Players.LocalPlayer then
                    UseNewAudioApi = a1_2.Active and a1.localMuted == nil
                end
            end
        end

        if UseNewAudioApi then
            a1_2.Active = false
        end

        local v1 = (a1_2:GetPropertyChangedSignal("Player")):Connect(function()
            -- Line: 300
            -- upvalues: a1_2 (val), VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval)
            -- upvalues: Players (upval), a1 (upval)
            local v1 = a1_2
            local UseNewAudioApi = VoiceChatService.UseNewAudioApi

            if UseNewAudioApi then
                UseNewAudioApi = not (FFlagExpChatDictation and v1:IsDescendantOf(CoreGui))

                if UseNewAudioApi then
                    UseNewAudioApi = false

                    if v1.Player == Players.LocalPlayer then
                        UseNewAudioApi = v1.Active and a1.localMuted == nil
                    end
                end
            end

            if UseNewAudioApi then
                a1_2.Active = false
            end
        end)
        table.insert(a1._connections, v1)

        local v2 = (a1_2:GetPropertyChangedSignal("Active")):Connect(function()
            -- Line: 307
            -- upvalues: a1_2 (val), VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval)
            -- upvalues: Players (upval), a1 (upval)
            local v1 = a1_2
            local UseNewAudioApi = VoiceChatService.UseNewAudioApi

            if UseNewAudioApi then
                UseNewAudioApi = not (FFlagExpChatDictation and v1:IsDescendantOf(CoreGui))

                if UseNewAudioApi then
                    UseNewAudioApi = false

                    if v1.Player == Players.LocalPlayer then
                        UseNewAudioApi = v1.Active and a1.localMuted == nil
                    end
                end
            end

            if UseNewAudioApi then
                a1_2.Active = false
            end
        end)
        table.insert(a1._connections, v2)
    end

    table.insert(
        a1._connections,
        if not FFlagUseAudioDeviceInputAddedSignal then
            SoundService.AudioInstanceAdded:Connect(function(a1) -- Line: 321; upvalues: guardDevice (val)
                if a1:IsA("AudioDeviceInput") then
                    guardDevice(a1)
                end
            end)
        else
            SoundService.AudioDeviceInputAdded:Connect(function(a1) -- Line: 317; upvalues: guardDevice (val)
                guardDevice(a1)
            end)
    )

    for i, j in game:GetDescendants() do
        if j:IsA("AudioDeviceInput") then
            guardDevice(j)
        end
    end
end

function u95.SetAndSyncActive(a1, a2, a3)
    -- Line: 336
    -- upvalues: FFlagHideMicWhileJoinVoiceShown (val), GetFFlagMicConsumerRegistry (val), Players (val)
    -- types: a1: table, a2: userdata, a3: boolean
    if FFlagHideMicWhileJoinVoiceShown
        and a3
        and GetFFlagMicConsumerRegistry()
        and not a1._micIndicatorReady
        and a2.Player == Players.LocalPlayer then
        a3 = false
    end

    a2.Active = a3
    local v1 = a1.callbacks.getSendMuteEvent()

    if v1 and a2.Player == Players.LocalPlayer then
        v1:FireServer(a3)
    end
end

function u95.RequestMicPermission(a1)
    -- Line: 354
    -- upvalues: GetFFlagDebugVoiceChatMicPermissionCliBypass (val), PERMISSION_STATE (val), Promise (val)
    -- upvalues: PermissionsProtocol (val)
    if GetFFlagDebugVoiceChatMicPermissionCliBypass() then
        a1.permissionState = PERMISSION_STATE.LISTEN_AND_TALK
        return Promise.resolve()
    end

    if a1.permissionPromise then
        a1.log:trace("PermissionProtocol already invoked")
        return a1.permissionPromise
    end

    a1.permissionPromise = (((a1.callbacks.requestPermissions({PermissionsProtocol.Permissions.MICROPHONE_ACCESS})):andThen(function(a1_2)
        -- Line: 368
        -- upvalues: a1 (val), Promise (upval), PermissionsProtocol (upval)
        a1.callbacks.recordExperienceJoinMicPerm(a1_2)

        if not a1_2 and not a1_2.status then
            a1.log:debug("No permission response, rejecting access")
            a1.callbacks.reportJoinFailed("noPermissionResponse", nil)

            if a1.callbacks.getPassInitErrorInPromiseReject() then
                return Promise.reject({code = "INIT_ERROR_NO_PERM_RESPONSE"})
            end

            return Promise.reject()
        end

        a1.log:debug("Permission status {}", a1_2.status)

        local v1 = a1_2.status == PermissionsProtocol.Status.AUTHORIZED

        if a1.callbacks.getPassInitErrorInPromiseReject() and not v1 then
            return Promise.reject({code = "INIT_ERROR_PERM_NOT_GRANTED"})
        end

        return v1 and Promise.resolve() or Promise.reject()
    end)):andThen(function() -- Line: 386; upvalues: a1 (val), Promise (upval)
        a1.callbacks.emitOnRequestMicPermissionResolved()
        return Promise.resolve()
    end)):catch(function() -- Line: 390; upvalues: a1 (val), Promise (upval)
        a1.callbacks.emitOnRequestMicPermissionRejected()

        if a1.callbacks.getPassInitErrorInPromiseReject() then
            return Promise.reject({code = "INIT_ERROR_MIC_PERM_REJECTED"})
        end

        return Promise.reject()
    end)

    return a1.permissionPromise
end

function u95:UpdateLocalMetering() -- Line: 400; upvalues: Players (val)
    self.isTalking = self.callbacks.isSignalActive(Players.LocalPlayer.UserId)

    if self.localMuted == false then
        self.talkingChanged:Fire(self.isTalking)
    end
end

function u95.SetupMicActivityListener(a1, a2)
    -- Line: 407
    -- upvalues: u60 (val), VoiceChatService (val), MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY (val)
    -- upvalues: GetFFlagLocalMutedNilFix (val)
    if u60 and VoiceChatService.UseNewAudioApi then
        if a1.localMeteringTask then
            return
        end

        a1.localMeteringTask = task.spawn(function() -- Line: 410; upvalues: a1 (val)
            while true do
                a1:UpdateLocalMetering()
                task.wait()
            end
        end)

        return
    end

    if MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY <= (a2:GetVoiceChatApiVersion()) then
        table.insert(
            a1._connections,
            (a2.PlayerMicActivitySignalChange:Connect(function(a1_2)
                -- Line: 419
                -- upvalues: a1 (val), GetFFlagLocalMutedNilFix (upval)
                a1.callbacks.onVoiceCapturedDuringVideoCapture(a1_2.isActive)

                a1.isTalking = a1_2.isActive

                if not GetFFlagLocalMutedNilFix() then
                    if not a1.localMuted then
                        a1.talkingChanged:Fire(a1.isTalking)
                    end

                    return
                end

                if a1.localMuted ~= false then
                    return
                end

                a1.talkingChanged:Fire(a1.isTalking)
            end))
        )
    end
end

function u95.SetAdMuteBlocked(a1, a2) -- Line: 437; types: a1: table, a2: boolean
    a1.isPlayerWatchingAd = a2
end

function u95:RegisterConsumer(a2)
    -- Line: 443
    -- upvalues: GetFFlagMicConsumerRegistry (val), PERMISSION_STATE (val), FFlagMicPrivacyToastWithVoiceChat (val)
    -- types: self: table, a2: table
    if not GetFFlagMicConsumerRegistry() then
        return false
    end

    if self._consumers[a2.id] then
        self.log:trace("Consumer already registered: {}", a2.id)
        return true
    end

    local v1 = a2.consumerType == "VoiceChat"

    if self.permissionState == PERMISSION_STATE.LISTEN_ONLY and v1 then
        self.log:debug("RegisterConsumer rejected for {}: voice chat permission denied", a2.id)

        if not self._hasShownPermDeniedToast and self.callbacks.emitOnMicPermissionDeniedToast then
            self._hasShownPermDeniedToast = true
            self.callbacks.emitOnMicPermissionDeniedToast()
        end

        return false
    end

    if v1 and a2.device then
        local v2 = "dev_" .. tostring((a2.device:GetDebugId()))

        if self._consumers[v2] ~= nil then
            self:UnregisterConsumer(v2, true)
        end
    end

    self._consumers[a2.id] = a2
    local _consumerCount_2 = self._consumerCount
    self._consumerCount = self._consumerCount + 1

    self:_updateActiveConsumerType()

    if _consumerCount_2 == 0 and true then
        self._micIndicatorReady = false
    end

    self.hasConsumersChanged:Fire(self._consumerCount)

    if a2.device then
        local _micIndicatorReady = false

        if self.localMuted == false then
            _micIndicatorReady = self._micIndicatorReady
        end

        if a2.device.Active ~= _micIndicatorReady then
            a2.device.Active = _micIndicatorReady
        end
    end

    if FFlagMicPrivacyToastWithVoiceChat then
        self:_showPrivacyToastIfNonVoiceMicLive()
    end

    self.log:trace("Consumer registered: {} type={} count={}", a2.id, a2.consumerType, self._consumerCount)
    self:_assertDeviceStateConsistency()

    return true
end

function u95:UnregisterConsumer(a2, a3)
    -- Line: 499
    -- upvalues: GetFFlagMicConsumerRegistry (val), FFlagHideMicWhileJoinVoiceShown (val)
    -- types: self: table, a2: string, a3: boolean?
    if not GetFFlagMicConsumerRegistry() then
        return
    end

    local v1 = self._consumers[a2]

    if not v1 then
        return
    end

    if v1.wire then
        v1.wire:Destroy()
    end

    if v1.analyzer then
        v1.analyzer:Destroy()
    end

    if v1.device and v1.device.Active then
        v1.device.Active = false
    end

    self._consumers[a2] = nil
    self._consumerCount = self._consumerCount - 1

    self:_updateActiveConsumerType()

    if self._consumerCount == 0 and not a3 then
        self.localMuted = nil
        self._micIndicatorReady = false

        self:_stopLevelDetectionTask()

        if FFlagHideMicWhileJoinVoiceShown then
            self:_setLocalPlayerAudioDevicesActive(false)
        end
    end

    if not a3 then
        self.hasConsumersChanged:Fire(self._consumerCount)
    end

    self.log:trace("Consumer unregistered: {} count={}", a2, self._consumerCount)
end

function u95:_showPrivacyToastIfNonVoiceMicLive() -- Line: 543
    if not self._hasShownPrivacyToast and self.callbacks.emitOnMicFirstUnmutePrivacy then
        if self.localMuted == false and self._micIndicatorReady then
            for i, j in self._consumers do
                if j.consumerType ~= "VoiceChat" then
                    self._hasShownPrivacyToast = true
                    self.callbacks.emitOnMicFirstUnmutePrivacy()

                    return
                end
            end
        end
    end
end

function u95.SetMicIndicatorReady(a1, a2)
    -- Line: 559
    -- upvalues: GetFFlagMicConsumerRegistry (val), FFlagHideMicWhileJoinVoiceShown (val)
    -- upvalues: FFlagMicPrivacyToastWithVoiceChat (val), FFlagMicSyncVoiceDeviceAcrossRejoin (val)
    -- upvalues: VoiceChatService (val)
    -- types: a1: table, a2: boolean
    if not GetFFlagMicConsumerRegistry() then
        return
    end

    if a1._micIndicatorReady == a2 then
        if FFlagHideMicWhileJoinVoiceShown and not a2 then
            a1:_setLocalPlayerAudioDevicesActive(false)
        end

        return
    end

    a1._micIndicatorReady = a2
    local v1 = a2 and a1.localMuted == false

    for i, j in a1._consumers do
        if j.device and j.device.Active ~= v1 then
            j.device.Active = v1
        end
    end

    if FFlagMicPrivacyToastWithVoiceChat and v1 then
        a1:_showPrivacyToastIfNonVoiceMicLive()
    end

    if FFlagHideMicWhileJoinVoiceShown and not a2 then
        a1:_setLocalPlayerAudioDevicesActive(false)
    end

    if FFlagMicSyncVoiceDeviceAcrossRejoin
        and VoiceChatService.UseNewAudioApi
        and a1._activeConsumerType == "VoiceChat" then
        a1:_syncLocalAudioDeviceActiveToServer()
    end

    a1:_assertDeviceStateConsistency()
end

function u95.GetConsumerCount(a1) -- Line: 601; upvalues: GetFFlagMicConsumerRegistry (val)
    if not GetFFlagMicConsumerRegistry() then
        return 0
    end

    return a1._consumerCount
end

function u95.HasConsumer(a1, a2)
    -- Line: 608
    -- upvalues: GetFFlagMicConsumerRegistry (val)
    -- types: a1: table, a2: string
    if not GetFFlagMicConsumerRegistry() then
        return false
    end

    return a1._consumers[a2] ~= nil
end

function u95.GetActiveConsumerType(a1) -- Line: 615; upvalues: GetFFlagMicConsumerRegistry (val)
    if not GetFFlagMicConsumerRegistry() then
        return nil
    end

    return a1._activeConsumerType
end

function u95:_updateActiveConsumerType() -- Line: 622
    self._activeConsumerType = nil

    for i, j in self._consumers do
        if j.consumerType == "VoiceChat" then
            self._activeConsumerType = "VoiceChat"
            self:_stopLevelDetectionTask()

            return
        end

        if self._activeConsumerType == nil then
            self._activeConsumerType = j.consumerType
        end
    end

    if self._activeConsumerType and self._activeConsumerType ~= "VoiceChat" then
        self:_startLevelDetectionTask()
    end
end

function u95:_startLevelDetectionTask() -- Line: 640
    if self._levelDetectionTask then
        return
    end

    self._levelDetectionTask = task.spawn(function() -- Line: 644; upvalues: self (val)
        while true do
            self:_updateCustomLevelDetection()
            task.wait()
        end
    end)
end

function u95:_stopLevelDetectionTask() -- Line: 652
    if self._levelDetectionTask then
        task.cancel(self._levelDetectionTask)

        self._levelDetectionTask = nil
    end
end

function u95:_updateCustomLevelDetection() -- Line: 659; upvalues: GetFFlagMicConsumerRegistry (val)
    local PeakLevel, v1, v2

    if self.localMuted ~= false then
        return
    end

    local v3 = 0

    for i, j in self._consumers do
        if j.analyzer then
            PeakLevel = j.analyzer.PeakLevel

            if PeakLevel > 0 then
                v1 = math.log10(PeakLevel) * 20

                if v1 > -36 then
                    v2 = math.clamp((v1 - -36) / 36, 0, 1)

                    if v3 < v2 then
                        v3 = v2
                    end
                end
            end
        end
    end

    local v4 = math.clamp((math.floor(v3 * 100 / 20 + 0.5)) * 20, 0, 100)
    self.isTalking = v4 > 0

    self.talkingChanged:Fire(self.isTalking)

    if GetFFlagMicConsumerRegistry() and v4 ~= self._lastLevel then
        self._lastLevel = v4
        self.levelChanged:Fire(v4)
    end
end

function u95:_isVoiceChatDevice(a2)
    -- Line: 692
    -- upvalues: FFlagFindVoiceChatDeviceByTag (val), Utils (val), VoiceChatService (val), Players (val)
    -- types: self: table, a2: userdata
    local _micIndicatorReady
    local _consumers = self._consumers
    local v1 = nil
    local v2 = nil
    local v3, v4 = a2, self

    for i, j in _consumers, v1, v2 do
        if j.consumerType == "VoiceChat" then
            if j.device == v3 then
                return true
            end

            if FFlagFindVoiceChatDeviceByTag
                and Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService)
                and not Utils.isVoiceChatAudioDeviceInput(v3) then
                continue
            end

            if j.device == nil and v3.Player == Players.LocalPlayer then
                j.device = v3
                _micIndicatorReady = false

                if v4.localMuted == false then
                    _micIndicatorReady = v4._micIndicatorReady
                end

                v3.Active = _micIndicatorReady

                return true
            end
        end
    end

    return false
end

function u95:_isDeveloperDevice(a2)
    -- Line: 716
    -- upvalues: CoreGui (val), FFlagMicRegistryIgnoreDefaultVoiceDevice (val), FFlagFindVoiceChatDeviceByTag (val)
    -- upvalues: Utils (val), VoiceChatService (val), Players (val)
    -- types: self: table, a2: userdata
    if a2:IsDescendantOf(CoreGui) or self:_isVoiceChatDevice(a2) then
        return false
    end

    if FFlagMicRegistryIgnoreDefaultVoiceDevice then
        if not FFlagFindVoiceChatDeviceByTag then
            local LocalPlayer = Players.LocalPlayer
            local v1 = false

            if LocalPlayer ~= nil then
                v1 = false

                if VoiceChatService.EnableDefaultVoice == true then
                    v1 = LocalPlayer:FindFirstChildOfClass("AudioDeviceInput") == a2
                end
            end

            if v1 then
                return false
            end
        elseif Utils.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService)
            and Utils.isVoiceChatAudioDeviceInput(a2) then
            return false
        end
    end

    return a2.Player == Players.LocalPlayer
end

function u95:_getDeveloperAudioInstancesFolder() -- Line: 742; upvalues: CoreGui (val)
    if self._developerAudioInstancesFolder then
        return self._developerAudioInstancesFolder
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "MicConsumerRegistry"
    Folder.Parent = CoreGui
    self._developerAudioInstancesFolder = Folder

    return Folder
end

function u95:_registerDeveloperDevice(a2) -- Line: 754; types: self: table, a2: userdata
    local v1 = "dev_" .. tostring((a2:GetDebugId()))

    if self._consumers[v1] then
        return
    end

    local v2 = self:_getDeveloperAudioInstancesFolder()
    local AudioAnalyzer = Instance.new("AudioAnalyzer")
    AudioAnalyzer.Parent = v2
    local Wire = Instance.new("Wire")
    Wire.SourceInstance = a2
    Wire.TargetInstance = AudioAnalyzer
    Wire.Parent = v2

    if not self:RegisterConsumer({
        consumerType = "DeveloperAudioDevice",
        id = v1,
        device = a2,
        analyzer = AudioAnalyzer,
        wire = Wire,
    }) then
        Wire:Destroy()
        AudioAnalyzer:Destroy()
    end
end

function u95:_unregisterDeveloperDevice(a2) -- Line: 784; types: self: table, a2: userdata
    self:UnregisterConsumer("dev_" .. (tostring((a2:GetDebugId()))))
end

function u95.SetupDeveloperDeviceTracking(a1)
    -- Line: 789
    -- upvalues: GetFFlagMicConsumerRegistry (val), CoreGui (val), FFlagMicRegistryIgnoreDefaultVoiceDevice (val)
    -- upvalues: FFlagUseAudioDeviceInputAddedSignal (val), SoundService (val)
    if not GetFFlagMicConsumerRegistry() then
        return
    end

    local function onDeviceAdded(a1_2)
        -- Line: 794
        -- upvalues: a1 (val), CoreGui (upval), FFlagMicRegistryIgnoreDefaultVoiceDevice (upval)
        -- types: a1_2: userdata
        if a1._developerDeviceConnections[a1_2] or a1_2:IsDescendantOf(CoreGui) then
            return
        end

        if a1:_isDeveloperDevice(a1_2) then
            a1:_registerDeveloperDevice(a1_2)
        end

        local v1 = {}
        table.insert(
            v1,
            ((a1_2:GetPropertyChangedSignal("Player")):Connect(function()
                -- Line: 809
                -- upvalues: a1 (upval), a1_2 (val)
                if a1:_isDeveloperDevice(a1_2) then
                    a1:_registerDeveloperDevice(a1_2)
                    return
                end

                a1:_unregisterDeveloperDevice(a1_2)
            end))
        )

        table.insert(
            v1,
            (a1_2.AncestryChanged:Connect(function(a1_3, a2)
                -- Line: 818
                -- upvalues: a1 (upval), a1_2 (val), FFlagMicRegistryIgnoreDefaultVoiceDevice (upval)
                if a2 ~= nil then
                    if FFlagMicRegistryIgnoreDefaultVoiceDevice then
                        if a1:_isDeveloperDevice(a1_2) then
                            a1:_registerDeveloperDevice(a1_2)
                            return
                        end

                        a1:_unregisterDeveloperDevice(a1_2)
                    end

                    return
                end

                a1:_unregisterDeveloperDevice(a1_2)

                local v1 = a1._developerDeviceConnections[a1_2]

                if not v1 then
                    return
                end

                for i, j in v1 do
                    j:Disconnect()
                end

                a1._developerDeviceConnections[a1_2] = nil
            end))
        )

        a1._developerDeviceConnections[a1_2] = v1
    end

    table.insert(
        a1._connections,
        if not FFlagUseAudioDeviceInputAddedSignal then
            SoundService.AudioInstanceAdded:Connect(function(a1) -- Line: 847; upvalues: onDeviceAdded (val)
                if a1:IsA("AudioDeviceInput") then
                    onDeviceAdded(a1)
                end
            end)
        else
            SoundService.AudioDeviceInputAdded:Connect(function(a1) -- Line: 843; upvalues: onDeviceAdded (val)
                onDeviceAdded(a1)
            end)
    )

    for i, j in game:GetDescendants() do
        if j:IsA("AudioDeviceInput") then
            onDeviceAdded(j)
        end
    end
end

function u95:SetMicActiveForAllConsumers(a2, a3)
    -- Line: 862
    -- upvalues: GetFFlagMicConsumerRegistry (val), FFlagMicPermissionCheckOnConsumerUnmute (val)
    -- upvalues: GetFFlagJoinWithoutMicPermissions (val), PERMISSION_STATE (val), PermissionsProtocol (val)
    -- upvalues: FFlagAgeCheckJoinIntentUnmutes (val)
    -- types: self: table, a2: boolean, a3: string?
    if not GetFFlagMicConsumerRegistry() then
        return
    end

    if a2 then
        if self.isPlayerWatchingAd then
            self.log:trace("SetMicActiveForAllConsumers: blocked by ad-mute")
            return
        end

        if FFlagMicPermissionCheckOnConsumerUnmute and not self._hasConsumerMicPermission then
            self:_requestConsumerMicPermission(a3)
            return
        end

        if not FFlagMicPermissionCheckOnConsumerUnmute and GetFFlagJoinWithoutMicPermissions() then
            if self.permissionState == PERMISSION_STATE.LISTEN_ONLY then
                self.log:debug("SetMicActiveForAllConsumers: permission denied")

                if not self._hasShownPermDeniedToast
                    and self.callbacks.emitOnMicPermissionDeniedToast then
                    self._hasShownPermDeniedToast = true
                    self.callbacks.emitOnMicPermissionDeniedToast()
                end

                return
            end

            if self.permissionState == PERMISSION_STATE.PENDING_MIC then
                self.log:debug("SetMicActiveForAllConsumers: requesting permission")

                local emitGetPermissions = self.callbacks.emitGetPermissions
                local v1 = {PermissionsProtocol.Permissions.MICROPHONE_ACCESS}

                emitGetPermissions(
                    function(a1) -- Line: 888; upvalues: self (val), PERMISSION_STATE (upval), a2 (val), a3 (val)
                        local LISTEN_AND_TALK = if not a1.hasMicPermissions then
                            PERMISSION_STATE.LISTEN_ONLY
                        else
                            PERMISSION_STATE.LISTEN_AND_TALK
                        self.permissionState = LISTEN_AND_TALK

                        self:SetMicActiveForAllConsumers(a2, a3)
                    end,
                    v1,
                    false
                )

                return
            end
        end
    end

    local _micIndicatorReady = a2 and self._micIndicatorReady
    local v2 = nil

    for i, j in self._consumers, v2 do
        if j.device then
            j.device.Active = _micIndicatorReady
        end
    end

    self.localMuted = not a2
    self.muteChanged:Fire(self.localMuted)

    if a2 and not self._hasShownPrivacyToast then
        local v3 = false

        for k, n in self._consumers do
            if n.consumerType == "VoiceChat" then
                v3 = true
                break
            end
        end

        v2 = not FFlagAgeCheckJoinIntentUnmutes or 0 < self._consumerCount

        if not v3 and v2 and self.callbacks.emitOnMicFirstUnmutePrivacy then
            self._hasShownPrivacyToast = true
            self.callbacks.emitOnMicFirstUnmutePrivacy()
        end
    end

    if a2 then
        self.talkingChanged:Fire(self.isTalking)
        self.callbacks.emitOnShowDataConsentToast()
    elseif self._lastLevel ~= 0 then
        self._lastLevel = 0
        self.levelChanged:Fire(0)
    end

    self:_assertDeviceStateConsistency()
end

function u95:_requestConsumerMicPermission(a2)
    -- Line: 945
    -- upvalues: PermissionsProtocol (val), GetFFlagDebugVoiceChatMicPermissionCliBypass (val)
    -- types: self: table, a2: string?
    if self._isRequestingConsumerMicPermission then
        return
    end

    self._isRequestingConsumerMicPermission = true

    local function onResult(a1)
        -- Line: 951
        -- upvalues: self (val), PermissionsProtocol (upval), a2 (val)
        -- types: a1: string?
        self._isRequestingConsumerMicPermission = false
        self.log:debug("Consumer mic permission status {}", a1)

        local v1 = true

        if a1 ~= PermissionsProtocol.Status.AUTHORIZED then
            v1 = a1 == PermissionsProtocol.Status.UNSUPPORTED
        end

        if not v1 then
            if self.callbacks.emitOnMicPermissionDeniedToast then
                self.callbacks.emitOnMicPermissionDeniedToast()
            end

            return
        end

        self._hasConsumerMicPermission = true

        if self._activeConsumerType ~= nil and self._activeConsumerType ~= "VoiceChat" then
            self:SetMicActiveForAllConsumers(true, a2)
        end
    end

    if GetFFlagDebugVoiceChatMicPermissionCliBypass() then
        onResult(PermissionsProtocol.Status.AUTHORIZED)
        return
    end

    ;(self.callbacks.requestPermissions({PermissionsProtocol.Permissions.MICROPHONE_ACCESS})):andThen(
        function(a1) -- Line: 977; upvalues: onResult (val)
            onResult(if not a1 then nil else a1.status)
        end,
        function(a1) -- Line: 979; upvalues: self (val), onResult (val)
            self.log:warning("Consumer mic permission request failed: {}", (tostring(a1)))
            onResult(nil)
        end
    )
end

function u95:Disconnect() -- Line: 985; upvalues: GetFFlagMicConsumerRegistry (val)
    local v1 = nil
    local v2 = nil

    for i, j in self._connections, v1, v2 do
        j:Disconnect()
    end

    self._connections = {}

    if self.localMeteringTask then
        task.cancel(self.localMeteringTask)

        self.localMeteringTask = nil
    end

    if GetFFlagMicConsumerRegistry() then
        self:_stopLevelDetectionTask()

        v1 = nil
        v2 = nil
        local v3 = self

        for k, n in self._developerDeviceConnections, v1, v2 do
            for m, i5 in n do
                i5:Disconnect()
            end
        end

        v3._developerDeviceConnections = {}
        v1 = nil
        v2 = nil

        for i6, i7 in v3._consumers, v1, v2 do
            if i7.wire then
                i7.wire:Destroy()
            end

            if i7.analyzer then
                i7.analyzer:Destroy()
            end
        end

        v3._consumers = {}
        v3._consumerCount = 0

        if v3._developerAudioInstancesFolder then
            v3._developerAudioInstancesFolder:Destroy()

            v3._developerAudioInstancesFolder = nil
        end
    end
end

function u95:_assertDeviceStateConsistency() -- Line: 1020; upvalues: GetFFlagMicConsumerRegistry (val), Players (val)
    local _micIndicatorReady = false

    if self.localMuted == false then
        _micIndicatorReady = not GetFFlagMicConsumerRegistry() or self._micIndicatorReady
    end

    for i in self.callbacks.getAudioDevices() do
        if i.Player
            and i.Player == Players.LocalPlayer
            and i.Active ~= _micIndicatorReady then
            self.log:warning("MicManager consistency: device.Active={} expected={} localMuted={}", i.Active, _micIndicatorReady, self.localMuted)
        end
    end

    if GetFFlagMicConsumerRegistry() then
        for j, k in self._consumers do
            if k.device and k.device.Active ~= _micIndicatorReady then
                self.log:warning("MicManager consistency (consumer {}): device.Active={} expected={} localMuted={}", k.id, k.device.Active, _micIndicatorReady, self.localMuted)
            end
        end

        if self._consumerCount == 0 and self.localMuted ~= nil then
            self.log:warning("MicManager consistency: no consumers but localMuted={}", self.localMuted)
        end
    end
end

return u95