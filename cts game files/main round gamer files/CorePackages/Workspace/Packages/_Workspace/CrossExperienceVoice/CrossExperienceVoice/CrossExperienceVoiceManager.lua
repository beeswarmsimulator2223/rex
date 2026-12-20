-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.CrossExperienceVoiceManager
-- Decompile time: 41.24 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local ExperienceService = game:GetService("ExperienceService")
local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local dependencies = require(CrossExperienceVoice.dependencies)
local Promise = dependencies.Promise
local CrossExperience = dependencies.CrossExperience
local Communication = CrossExperience.Communication
local SharedFlags = dependencies.SharedFlags
local LuauPolyfill = dependencies.LuauPolyfill
local Constants = require(CrossExperienceVoice.Common.Constants)
local CrossExperienceVoiceAnalytics = require(CrossExperienceVoice.CrossExperienceVoiceAnalytics)
local Logger = require(CrossExperienceVoice.Logger)
local Flags = require(CrossExperienceVoice.Flags)
local createPersistenceMiddleware = CrossExperience.Middlewares.createPersistenceMiddleware
local u53 = {}
u53.__index = u53
local getFFlagJoinCrossExpVoiceWithPartyId = SharedFlags.getFFlagJoinCrossExpVoiceWithPartyId
local getFFlagEnableCrossExpVoiceMemoryCheck = SharedFlags.getFFlagEnableCrossExpVoiceMemoryCheck
local GetFFlagEnableCrossExperienceVoiceCaptureMute = SharedFlags.GetFFlagEnableCrossExperienceVoiceCaptureMute
local FStringTimeoutLoadingLocalPlayerInBackgroundDM = SharedFlags.FStringTimeoutLoadingLocalPlayerInBackgroundDM
local EngineFeature = game:GetEngineFeature("AudioFocusManagement")
local EngineFeature_2 = game:GetEngineFeature("RecordJoinAttemptIdForCEV")
local FIntPartyVoiceJoinRequestPulseCheckTimeout = SharedFlags.FIntPartyVoiceJoinRequestPulseCheckTimeout
local BACKGROUND_DM_STATUS = CrossExperience.Constants.BACKGROUND_DM_STATUS
local AUDIO_FOCUS_MANAGEMENT = CrossExperience.Constants.AUDIO_FOCUS_MANAGEMENT
local LOCAL_PLAYER_LOADING_TIMEOUT_ENUM = CrossExperience.Constants.LOCAL_PLAYER_LOADING_TIMEOUT_ENUM
local CEV_JOIN_ATTEMPT_ID_KEY = CrossExperience.Constants.CEV_JOIN_ATTEMPT_ID_KEY
local u81 = createPersistenceMiddleware({storeKey = CrossExperience.Constants.STORAGE_CEV_STORE_KEY})
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local FFlagFixCrossExperienceVoiceExecutePrint = SharedFlags.FFlagFixCrossExperienceVoiceExecutePrint
local u92 = game:DefineFastString("CrossExpVoicePlaceId", (tostring(Constants.DEFAULT_EXPERIENCE_PLACE_ID)))

local function u93() -- Line: 57
end

local function v1() -- Line: 132; upvalues: CrossExperience (val)
    if game.PlaceId == 0 then
        return CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP
    end

    return CrossExperience.Constants.EXPERIENCE_TYPE_UGC
end

function u53.new() -- Line: 138; upvalues: CrossExperience (val), CrossExperienceVoiceAnalytics (val), u53 (val)
    local v1 = {
        isInitialized = false,
        isConnected = false,
        shouldIgnoreMemoryWarning = false,
        hasExperienceStarted = false,
        observersInitialized = false,
        isActiveDM = true,
        connections = {},
        ExperienceJoined = Instance.new("BindableEvent"),
        ExperienceJoinFailed = Instance.new("BindableEvent"),
        ExperienceLeft = Instance.new("BindableEvent"),
        JoinFeasibilityCheckPerformed = Instance.new("BindableEvent"),
        JoinRequestPulseCheck = Instance.new("BindableEvent"),
        JoinRequested = Instance.new("BindableEvent"),
        JoinRequestSubmitted = Instance.new("BindableEvent"),
        MemoryLow = Instance.new("BindableEvent"),
        VoiceEuModalConsented = Instance.new("BindableEvent"),
        VoiceEuModalRefused = Instance.new("BindableEvent"),
        cevEventManager = CrossExperience.EventManager.new(if game.PlaceId ~= 0 then CrossExperience.Constants.EXPERIENCE_TYPE_UGC else CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP, false),
        voiceAnalytics = CrossExperienceVoiceAnalytics.default,
    }
    setmetatable(v1, u53)

    return v1
end

function u53:logPartyVoiceTimeout() -- Line: 171
    self.voiceAnalytics:logPartyVoiceTimeout(self.currentPartyId)
end

function u53:initialize()
    -- Line: 175
    -- upvalues: ExperienceService (val), CrossExperience (val), Logger (val), Flags (val)
    -- upvalues: FStringTimeoutLoadingLocalPlayerInBackgroundDM (val), LOCAL_PLAYER_LOADING_TIMEOUT_ENUM (val)
    -- upvalues: Players (val), getFFlagEnableCrossExpVoiceMemoryCheck (val), NotificationService (val)
    self.voiceAnalytics:initialize(self.cevEventManager)

    if self.isInitialized == true then
        return
    end

    table.insert(
        self.connections,
        (ExperienceService:RegisterForExperienceJoin(function()
            -- Line: 184
            -- upvalues: CrossExperience (upval), self (val)
            local EXPERIENCE_TYPE_LUAAPP = if game.PlaceId ~= 0 then
                CrossExperience.Constants.EXPERIENCE_TYPE_UGC
            else
                CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP

            if EXPERIENCE_TYPE_LUAAPP == CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP then
                self.isActiveDM = false
            end
        end))
    )

    table.insert(
        self.connections,
        (ExperienceService:RegisterForExperienceLeave(function()
            -- Line: 194
            -- upvalues: CrossExperience (upval), self (val)
            local EXPERIENCE_TYPE_LUAAPP = if game.PlaceId ~= 0 then
                CrossExperience.Constants.EXPERIENCE_TYPE_UGC
            else
                CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP

            if EXPERIENCE_TYPE_LUAAPP == CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP then
                self.isActiveDM = true
            end
        end))
    )

    table.insert(
        self.connections,
        (ExperienceService.OnCrossExperienceStarted:Connect(function(a1, a2)
            -- Line: 204
            -- upvalues: self (val), Logger (upval), CrossExperience (upval), Flags (upval)
            -- upvalues: FStringTimeoutLoadingLocalPlayerInBackgroundDM (upval)
            -- upvalues: LOCAL_PLAYER_LOADING_TIMEOUT_ENUM (upval), Players (upval)
            -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (upval)
            self.voiceAnalytics:logPartyVoiceOnCrossExperienceStartedSignalReceived(self.hasExperienceStarted, self.isActiveDM)

            if self.hasExperienceStarted then
                return
            end

            if self.observersInitialized then
                Logger:info("Observers already initialized, skipping duplicate setup")
                return
            end

            self.observersInitialized = true
            Logger:info("Initializing observers for the first time")

            self.cevEventManager:addObserver(
                CrossExperience.Constants.EVENTS.PARTY_VOICE_STATUS_CHANGED,
                function(a1)
                    -- Line: 224
                    -- upvalues: self (upval), Flags (upval), CrossExperience (upval)
                    -- upvalues: FStringTimeoutLoadingLocalPlayerInBackgroundDM (upval)
                    -- upvalues: LOCAL_PLAYER_LOADING_TIMEOUT_ENUM (upval)
                    local EXPERIENCE_TYPE_LUAAPP
                    self.voiceAnalytics:logPartyVoiceStateChangeHandlerRun(self.isActiveDM, a1)

                    if not self.isActiveDM then
                        return
                    end

                    if not Flags.FFlagFireErrorRCCTimeoutSignal then
                        if not Flags.FFlagPartyVoiceLogActiveDM then
                            if a1.status
                                == CrossExperience.Constants.VOICE_STATUS.VOICE_CONNECTED then
                                self.voiceAnalytics:logPartyVoiceConnectedState(a1, self.currentPartyId, "")
                            end

                            self.voiceAnalytics:logPartyVoiceStatusChanged(a1, self.currentPartyId, "")
                        else
                            EXPERIENCE_TYPE_LUAAPP = if not self.isActiveDM then
                                CrossExperience.Constants.EXPERIENCE_TYPE_UGC
                            else
                                CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP

                            if a1.status
                                == CrossExperience.Constants.VOICE_STATUS.VOICE_CONNECTED then
                                self.voiceAnalytics:logPartyVoiceConnectedState(a1, self.currentPartyId, EXPERIENCE_TYPE_LUAAPP)
                            end

                            self.voiceAnalytics:logPartyVoiceStatusChanged(a1, self.currentPartyId, EXPERIENCE_TYPE_LUAAPP)
                        end
                    elseif a1.status == CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT then
                        self.voiceAnalytics:logPartyVoiceTimeout(self.currentPartyId)
                    elseif not Flags.FFlagPartyVoiceLogActiveDM then
                        if a1.status == CrossExperience.Constants.VOICE_STATUS.VOICE_CONNECTED then
                            self.voiceAnalytics:logPartyVoiceConnectedState(a1, self.currentPartyId, "")
                        end

                        self.voiceAnalytics:logPartyVoiceStatusChanged(a1, self.currentPartyId, "")
                    else
                        EXPERIENCE_TYPE_LUAAPP = if not self.isActiveDM then
                            CrossExperience.Constants.EXPERIENCE_TYPE_UGC
                        else
                            CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP

                        if a1.status == CrossExperience.Constants.VOICE_STATUS.VOICE_CONNECTED then
                            self.voiceAnalytics:logPartyVoiceConnectedState(a1, self.currentPartyId, EXPERIENCE_TYPE_LUAAPP)
                        end

                        self.voiceAnalytics:logPartyVoiceStatusChanged(a1, self.currentPartyId, EXPERIENCE_TYPE_LUAAPP)
                    end

                    if FStringTimeoutLoadingLocalPlayerInBackgroundDM
                        == LOCAL_PLAYER_LOADING_TIMEOUT_ENUM.Disable then
                        if a1.status
                                == CrossExperience.Constants.VOICE_STATUS.ERROR_VOICE_DISCONNECTED
                            or Flags.FFlagFireErrorRCCTimeoutSignal
                                and a1.status
                                    == CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT then
                            self:leave()
                        end
                    elseif a1.status
                            == CrossExperience.Constants.VOICE_STATUS.ERROR_BACKGROUND_DM_LOAD_LOCALPLAYER_TIMEOUT
                        or a1.status
                            == CrossExperience.Constants.VOICE_STATUS.ERROR_VOICE_DISCONNECTED
                        or Flags.FFlagFireErrorRCCTimeoutSignal
                            and a1.status
                                == CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT then
                        self:leave()
                    end
                end
            )

            self.cevEventManager:addObserver(
                CrossExperience.Constants.EVENTS.PARTY_VOICE_GAME_JOIN_FAILED,
                function(a1) -- Line: 275; upvalues: self (upval), Players (upval)
                    self.ExperienceJoinFailed:Fire()

                    local UserId = if not Players.LocalPlayer then
                        0
                    else
                        Players.LocalPlayer.UserId
                    local v1 = "PARTY_VOICE_GAME_JOIN_FAILED:-1"

                    if a1 and a1.state then
                        v1 = "PARTY_VOICE_GAME_JOIN_FAILED:" .. tostring(a1.state)
                    end

                    self.voiceAnalytics:logPartyVoiceJoinFailure(self.currentPartyId, v1, UserId)
                end
            )

            if getFFlagEnableCrossExpVoiceMemoryCheck() then
                self.cevEventManager:addObserver(
                    CrossExperience.Constants.EVENTS.PARTY_VOICE_MEMORY_LOW,
                    function() -- Line: 286; upvalues: self (upval)
                        self:ignoreMemoryWarning()

                        if not self.shouldIgnoreMemoryWarning then
                            self.MemoryLow:Fire()

                            self.shouldIgnoreMemoryWarning = true
                        end
                    end
                )
            end

            self.ExperienceJoined:Fire()

            self.hasExperienceStarted = true
        end))
    )

    table.insert(
        self.connections,
        (ExperienceService.OnCrossExperienceStopped:Connect(function(a1, a2) -- Line: 301; upvalues: self (val)
            self:disconnect()
            self.ExperienceLeft:Fire()
            self:resetCEVMemStorage()
        end))
    )

    table.insert(
        self.connections,
        (NotificationService.RobloxEventReceived:Connect(function(a1) -- Line: 313; upvalues: self (val)
            if a1.detailType == "SignOut" then
                self:onUserLogout()
            end
        end))
    )

    self.isInitialized = true
end

function u53:onUserLogout() -- Line: 322
    if self.hasExperienceStarted then
        self:leave()
    end

    if self.isConnected then
        self:disconnect()
        self.ExperienceLeft:Fire()
        self:resetCEVMemStorage()
    end
end

function u53.getIsConnected(a1) -- Line: 333
    return a1.isConnected
end

function u53.setAsDisconnected(a1) -- Line: 337
    a1.isConnected = false
    a1.hasExperienceStarted = false

    if a1.ExperienceLeft then
        a1.ExperienceLeft:Fire()
    end
end

function u53:setAsConnected() -- Line: 345
    if not self.isInitialized then
        self:initialize()
    end

    self.isConnected = true
    self.hasExperienceStarted = true

    self.ExperienceJoined:Fire()
end

function u53.getIsBackgroundDMActive(a1)
    -- Line: 354
    -- upvalues: Promise (val), Communication (val), CrossExperience (val), BACKGROUND_DM_STATUS (val)
    return Promise.new(function(a1, a2)
        -- Line: 355
        -- upvalues: Communication (upval), CrossExperience (upval), BACKGROUND_DM_STATUS (upval)
        Communication.execute(
            CrossExperience.Constants.COMMUNICATIONS.EXECUTE_GET_BACKGROUND_DM_STATE,
            {},
            function(a1_2) -- Line: 359; upvalues: a1 (val), BACKGROUND_DM_STATUS (upval)
                local v1 = true

                if a1_2.status ~= BACKGROUND_DM_STATUS.ACTIVE then
                    v1 = a1_2.status == BACKGROUND_DM_STATUS.BACKGROUND
                end

                a1(v1)
            end,
            function() -- Line: 362; upvalues: a2 (val)
                a2()
            end
        )
    end)
end

function u53.getPartyVoiceDebugStats(a1)
    -- Line: 370
    -- upvalues: Promise (val), Communication (val), CrossExperience (val)
    if not game:GetEngineFeature("VoiceChatDevConsoleTab2Enabled") then
        return Promise.resolve({})
    end

    return Promise.new(function(a1, a2) -- Line: 375; upvalues: Communication (upval), CrossExperience (upval)
        Communication.execute(
            CrossExperience.Constants.COMMUNICATIONS.EXECUTE_GET_PARTY_VOICE_DEBUG_STATS,
            {},
            function(a1_2) -- Line: 379; upvalues: a1 (val)
                a1(a1_2)
            end,
            function() -- Line: 382; upvalues: a2 (val)
                a2()
            end
        )
    end)
end

function u53.performJoinFeasibilityCheck(a1)
    -- Line: 389
    -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (val), CrossExperience (val)
    -- upvalues: FFlagFixCrossExperienceVoiceExecutePrint (val), Logger (val)
    if not getFFlagEnableCrossExpVoiceMemoryCheck() then
        return true
    end

    local success, err = pcall(function() -- Line: 393
        return game:GetService("PerformanceControlService")
    end)

    if success and err then
        local success_2, err_2 = pcall(function() -- Line: 402; upvalues: err (val), CrossExperience (upval)
            return err:IsCrossExperienceLaunchFeasible(CrossExperience.Constants.EXPERIENCE_TYPE_VOICE)
        end)

        if success_2 then
            a1.JoinFeasibilityCheckPerformed:Fire(err_2)
            return err_2
        end

        if not FFlagFixCrossExperienceVoiceExecutePrint then
            Logger:warn("performJoinFeasibilityCheck() - failed to check feasibility", err_2)
        else
            Logger:warning("performJoinFeasibilityCheck() - failed to check feasibility", err_2)
        end

        a1.JoinFeasibilityCheckPerformed:Fire(false)

        return false
    end

    a1.JoinFeasibilityCheckPerformed:Fire(false)

    return false
end

function u53.ignoreMemoryWarning(a1)
    -- Line: 422
    -- upvalues: getFFlagEnableCrossExpVoiceMemoryCheck (val), Communication (val), CrossExperience (val), u93 (val)
    if not getFFlagEnableCrossExpVoiceMemoryCheck() then
        return
    end

    Communication.execute(
        CrossExperience.Constants.COMMUNICATIONS.EXECUTE_PARTY_VOICE_IGNORE_LOW_MEMORY,
        {},
        u93,
        u93
    )
end

function u53.join(a1, a2)
    -- Line: 435
    -- upvalues: u92 (val), FFlagFixCrossExperienceVoiceExecutePrint (val), Logger (val), HttpService (val)
    -- upvalues: MemStorageService (val), CEV_JOIN_ATTEMPT_ID_KEY (val), Players (val), CrossExperience (val)
    -- upvalues: FIntPartyVoiceJoinRequestPulseCheckTimeout (val), clearTimeout (val), setTimeout (val)
    -- upvalues: getFFlagJoinCrossExpVoiceWithPartyId (val), ExperienceService (val), EngineFeature_2 (val)
    -- types: a1: table, a2: table
    if a2.shouldIgnoreMemoryWarning then
        a1.shouldIgnoreMemoryWarning = true
    end

    if not a1.isInitialized then
        a1:initialize()
    end

    local u11 = tonumber(u92)

    if a1.isConnected and not a2.force then
        if not FFlagFixCrossExperienceVoiceExecutePrint then
            print("CrossExperienceVoiceManager:join() - already connected, returning early.")
        else
            Logger:info("CrossExperienceVoiceManager:join() - already connected, returning early.")
        end

        a1.JoinRequestSubmitted:Fire(true)

        return
    end

    if game:GetEngineFeature("CEVGetBackgroundState") then
        local v1, v2 = a1:getIsBackgroundDMActive():await()

        if v1 and v2 and not a2.force then
            a1:setAsConnected()
            a1.JoinRequestSubmitted:Fire(true)

            return
        end
    end

    a1.currentCevJoinAttemptId = HttpService:GenerateGUID(false)
    pcall(function() -- Line: 469; upvalues: MemStorageService (upval), CEV_JOIN_ATTEMPT_ID_KEY (upval), a1 (val)
        MemStorageService:SetItem(CEV_JOIN_ATTEMPT_ID_KEY, a1.currentCevJoinAttemptId)
    end)

    local voiceAnalytics = a1.voiceAnalytics
    local v3 = {
        isConnected = a1.isConnected,
        targetPlaceId = u11,
        partyId = a2.partyId,
        userId = if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId,
    }
    local EXPERIENCE_TYPE_LUAAPP = if not a1.isActiveDM then
        CrossExperience.Constants.EXPERIENCE_TYPE_UGC
    else
        CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP
    v3.activeDm = EXPERIENCE_TYPE_LUAAPP

    voiceAnalytics:logPartyVoiceJoinAttempt(v3)
    a1.JoinRequested:Fire()

    if FIntPartyVoiceJoinRequestPulseCheckTimeout > 0 then
        if a1.joinRequestPulseCheckId then
            clearTimeout(a1.joinRequestPulseCheckId)

            a1.joinRequestPulseCheckId = nil
        end

        a1.joinRequestPulseCheckId = setTimeout(
            function() -- Line: 489; upvalues: a1 (val)
                a1.JoinRequestPulseCheck:Fire()
            end,
            FIntPartyVoiceJoinRequestPulseCheckTimeout
        )
    end

    a1.isConnected = true

    if not getFFlagJoinCrossExpVoiceWithPartyId() then
        local success_3, err_2 = pcall(function()
            -- Line: 536
            -- upvalues: Logger (upval), ExperienceService (upval), CrossExperience (upval), u11 (val)
            -- upvalues: EngineFeature_2 (upval), a1 (val)
            Logger:info("CrossExperienceVoiceManager:join() - starting cross experience voice")

            ExperienceService:StartCrossExperience(
                CrossExperience.Constants.EXPERIENCE_TYPE_VOICE,
                {
                    placeId = u11,
                    joinAttemptId = if not EngineFeature_2 then nil else a1.currentCevJoinAttemptId,
                }
            )
        end)

        if not success_3 then
            if not FFlagFixCrossExperienceVoiceExecutePrint then
                Logger:warn("Failed to join cross experience voice: ", err_2)
            else
                Logger:warning("Failed to join cross experience voice: ", err_2)
            end

            a1.isConnected = false
            a1.currentPartyId = nil
        end

        a1.JoinRequestSubmitted:Fire(a1.isConnected)

        return
    end

    if a2 and a2.partyId then
        a1.currentPartyId = a2.partyId
        local success_2, err = pcall(function()
            -- Line: 514
            -- upvalues: Logger (upval), a2 (val), ExperienceService (upval), CrossExperience (upval), u11 (val)
            -- upvalues: EngineFeature_2 (upval), a1 (val)
            Logger:info("CrossExperienceVoiceManager:join() - starting cross experience voice with partyId " .. a2.partyId)

            ExperienceService:StartCrossExperience(
                CrossExperience.Constants.EXPERIENCE_TYPE_VOICE,
                {
                    partyId = a2.partyId,
                    placeId = u11,
                    joinAttemptId = if not EngineFeature_2 then nil else a1.currentCevJoinAttemptId,
                }
            )
        end)

        if not success_2 then
            if not FFlagFixCrossExperienceVoiceExecutePrint then
                Logger:warn("Failed to join cross experience voice with partyId " .. a2.partyId, err)
            else
                Logger:warning("Failed to join cross experience voice with partyId " .. a2.partyId, err)
            end

            a1.voiceAnalytics:logPartyVoiceJoinFailure(a2.partyId, err, if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId)

            a1.currentPartyId = nil
        end

        a1.JoinRequestSubmitted:Fire(a1.isConnected)

        return
    end

    if not FFlagFixCrossExperienceVoiceExecutePrint then
        Logger:warn("CrossExperienceVoiceManager:join() - params.partyId is required to join cross experience voice")
    else
        Logger:warning("CrossExperienceVoiceManager:join() - params.partyId is required to join cross experience voice")
    end

    a1.isConnected = false
    a1.currentPartyId = nil

    a1.JoinRequestSubmitted:Fire(a1.isConnected)
end

function u53.changeInputDevice(a1, a2, a3)
    -- Line: 558
    -- upvalues: Communication (val), CrossExperience (val), u93 (val)
    -- types: a1: table, a2: string, a3: string
    Communication.execute(
        CrossExperience.Constants.COMMUNICATIONS.EXECUTE_CHANGE_PARTY_VOICE_INPUT_DEVICE,
        {deviceName = a2, deviceGuid = a3},
        u93,
        u93
    )
end

function u53.changeOutputDevice(a1, a2, a3)
    -- Line: 565
    -- upvalues: Communication (val), CrossExperience (val), u93 (val)
    -- types: a1: table, a2: string, a3: string
    Communication.execute(
        CrossExperience.Constants.COMMUNICATIONS.EXECUTE_CHANGE_PARTY_VOICE_OUTPUT_DEVICE,
        {deviceName = a2, deviceGuid = a3},
        u93,
        u93
    )
end

function u53.muteVoiceParticipant(a1, a2)
    -- Line: 572
    -- upvalues: CrossExperience (val)
    -- types: a1: table, a2: number
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.MUTE_PARTY_VOICE_PARTICIPANT,
        {userId = a2}
    )

    a1.voiceAnalytics:logPartyVoiceMuteParticipant(a1.currentPartyId, a2)
end

function u53.unmuteVoiceParticipant(a1, a2)
    -- Line: 580
    -- upvalues: CrossExperience (val)
    -- types: a1: table, a2: number
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.UNMUTE_PARTY_VOICE_PARTICIPANT,
        {userId = a2}
    )

    a1.voiceAnalytics:logPartyVoiceUnmuteParticipant(a1.currentPartyId, a2)
end

function u53.enableVoiceChanger(a1, a2) -- Line: 588; upvalues: CrossExperience (val); types: a1: table, a2: number
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.ENABLE_PARTY_VOICE_CHANGER,
        {userId = a2}
    )
end

function u53.disableVoiceChanger(a1, a2) -- Line: 596; upvalues: CrossExperience (val); types: a1: table, a2: number
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.DISABLE_PARTY_VOICE_CHANGER,
        {userId = a2}
    )
end

function u53.setVoicePack(a1, a2) -- Line: 604; upvalues: CrossExperience (val); types: a1: table, a2: string
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.SET_PARTY_VOICE_PACK,
        {voicePackName = a2}
    )
end

function u53.enableHearMyself(a1, a2) -- Line: 612; upvalues: CrossExperience (val); types: a1: table, a2: number
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.ENABLE_PARTY_VOICE_CHANGER_FEEDBACK,
        {userId = a2}
    )
end

function u53.disableHearMyself(a1, a2) -- Line: 618; upvalues: CrossExperience (val); types: a1: table, a2: number
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.DISABLE_PARTY_VOICE_CHANGER_FEEDBACK,
        {userId = a2}
    )
end

function u53.blockVoiceParticipant(a1, a2)
    -- Line: 624
    -- upvalues: CrossExperience (val)
    -- types: a1: table, a2: number
    if a1.isConnected then
        a1.cevEventManager:notify(
            CrossExperience.Constants.EVENTS.PARTY_VOICE_BLOCK_PARTICIPANT,
            {userId = a2}
        )

        a1.voiceAnalytics:logPartyVoiceBlockParticipant(a1.currentPartyId, a2)
    end
end

function u53.unblockVoiceParticipant(a1, a2)
    -- Line: 634
    -- upvalues: CrossExperience (val)
    -- types: a1: table, a2: number
    if a1.isConnected then
        a1.cevEventManager:notify(
            CrossExperience.Constants.EVENTS.PARTY_VOICE_UNBLOCK_PARTICIPANT,
            {userId = a2}
        )

        a1.voiceAnalytics:logPartyVoiceUnblockParticipant(a1.currentPartyId, a2)
    end
end

function u53.dumpDebugData(a1) -- Line: 644; upvalues: CrossExperience (val)
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.DEBUG_COMMAND,
        {name = "dump_session"}
    )
end

function u53:leave() -- Line: 650; upvalues: ExperienceService (val), CrossExperience (val), clearTimeout (val)
    ExperienceService:StopCrossExperience(
        CrossExperience.Constants.EXPERIENCE_TYPE_VOICE,
        {}
    )

    if self.joinRequestPulseCheckId then
        clearTimeout(self.joinRequestPulseCheckId)

        self.joinRequestPulseCheckId = nil
    end

    self.voiceAnalytics:reset()
end

function u53.rejoinVoice(a1) -- Line: 661; upvalues: CrossExperience (val)
    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.PARTY_VOICE_RECONNECT_REQUESTED,
        {}
    )
end

function u53:resetCEVMemStorage() -- Line: 665; upvalues: MemStorageService (val), CEV_JOIN_ATTEMPT_ID_KEY (val)
    self.currentCevJoinAttemptId = nil
    pcall(function() -- Line: 667; upvalues: MemStorageService (upval), CEV_JOIN_ATTEMPT_ID_KEY (upval)
        MemStorageService:RemoveItem(CEV_JOIN_ATTEMPT_ID_KEY)
    end)
end

function u53:disconnect() -- Line: 672; upvalues: Logger (val), clearTimeout (val), u81 (val)
    self.isConnected = false
    self.currentPartyId = nil
    self.hasExperienceStarted = false
    self.shouldIgnoreMemoryWarning = false

    Logger:info("Disconnecting, resetting observers")

    self.observersInitialized = false

    if self.joinRequestPulseCheckId then
        clearTimeout(self.joinRequestPulseCheckId)

        self.joinRequestPulseCheckId = nil
    end

    u81.clean()
end

function u53.getAudioFocusService(a1) -- Line: 690; upvalues: EngineFeature (val)
    if not EngineFeature then
        return nil
    end

    local success, err = pcall(function() -- Line: 696
        return game:GetService("AudioFocusService")
    end)

    if success and err then
        return err
    end

    return nil
end

function u53.getCurrentAudioContext(a1) -- Line: 706
    local v1 = a1:getAudioFocusService()

    if v1 == nil then
        return -1
    end

    return v1:GetFocusedContextId()
end

function u53.toggleAudioFocus(a1) -- Line: 715; upvalues: AUDIO_FOCUS_MANAGEMENT (val)
    local v1 = a1:getAudioFocusService()

    if v1 == nil then
        return
    end

    local v2 = false
    local v3 = false

    for k, v in pairs((v1:GetRegisteredContexts())) do
        if k == AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID then
            v2 = true
        end

        if k == AUDIO_FOCUS_MANAGEMENT.UGC.CONTEXT_ID then
            v3 = true
        end
    end

    if v2 and v3 then
        v1:AcquireFocus(not (v1:GetFocusedContextId() ~= AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID) and AUDIO_FOCUS_MANAGEMENT.UGC.CONTEXT_ID or AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID)
    end
end

function u53.muteAll(a1, a2)
    -- Line: 744
    -- upvalues: GetFFlagEnableCrossExperienceVoiceCaptureMute (val), CrossExperience (val)
    -- types: a1: table, a2: string?
    if not GetFFlagEnableCrossExperienceVoiceCaptureMute() then
        return
    end

    if a1.isConnected then
        a1.cevEventManager:notify(
            CrossExperience.Constants.EVENTS.PARTY_VOICE_MUTE_ALL,
            {context = a2}
        )
    end
end

function u53.unmuteAll(a1, a2)
    -- Line: 755
    -- upvalues: GetFFlagEnableCrossExperienceVoiceCaptureMute (val), CrossExperience (val)
    -- types: a1: table, a2: string?
    if not GetFFlagEnableCrossExperienceVoiceCaptureMute() then
        return
    end

    if a1.isConnected then
        a1.cevEventManager:notify(
            CrossExperience.Constants.EVENTS.PARTY_VOICE_UNMUTE_ALL,
            {context = a2}
        )
    end
end

function u53.signalCevReadinessSync(a1) -- Line: 766; upvalues: CrossExperience (val)
    if not game:GetEngineFeature("CevReadinessSync") then
        return
    end

    a1.cevEventManager:notify(
        CrossExperience.Constants.EVENTS.FOREGROUND_UI_READY,
        {}
    )
end

u53.default = u53.new()

return u53