-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.CrossExperienceVoiceAnalytics
-- Decompile time: 10.25 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local Players = game:GetService("Players")
local Analytics = require(CrossExperienceVoice.Analytics)
local Flags = require(CrossExperienceVoice.Flags)
local LoggingProtocol = dependencies.LoggingProtocol
local CrossExperience = dependencies.CrossExperience
local getMemStorageKey = CrossExperience.Utils.getMemStorageKey
local u23 = {}
u23.__index = u23
local CEV_JOIN_ATTEMPT_ID_KEY = CrossExperience.Constants.CEV_JOIN_ATTEMPT_ID_KEY

function u23.new() -- Line: 82; upvalues: Analytics (val), u23 (val)
    local v1 = {isInitialized = false, connections = {}, analytics = Analytics.Analytics()}
    setmetatable(v1, u23)

    return v1
end

function u23.initialize(a1, a2) -- Line: 94
    a1.eventManager = a2
    a1.isInitialized = true
end

function u23:fireCEVAnalyticsEvent(a2, a3)
    -- Line: 99
    -- upvalues: getMemStorageKey (val), CEV_JOIN_ATTEMPT_ID_KEY (val)
    -- types: self: table, a2: string
    local v1 = a3 or {}
    v1.cevJoinAttemptId = getMemStorageKey(CEV_JOIN_ATTEMPT_ID_KEY)
    v1.clientTimeStamp = os.time()

    self.analytics.fireAnalyticsEvent(a2, v1)
end

function u23.logPartyVoiceTimeout(a1, a2)
    -- Line: 106
    -- upvalues: Analytics (val), CrossExperience (val), Players (val)
    -- types: a1: table, a2: string?
    if not a1.isInitialized then
        return
    end

    a1:fireCEVAnalyticsEvent(
        Analytics.EventNames.PartyVoiceStateChanged,
        {
            partyId = a2 or "",
            status = CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT,
            previousStatus = a1.previousStatus or "",
            userId = if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId,
        }
    )
end

function u23.logPartyVoiceStatusChanged(a1, a2, a3, a4)
    -- Line: 119
    -- upvalues: Flags (val), Analytics (val)
    -- types: a1: table, a3: string?, a4: string?
    if not a1.isInitialized then
        return
    end

    if a1.previousStatus ~= a2.status then
        if not Flags.FFlagEnablePartyVoiceStatusChangedDetailAnalytics then
            a1:fireCEVAnalyticsEvent(
                Analytics.EventNames.PartyVoiceStateChanged,
                {
                    partyId = a3 or "",
                    status = a2.status,
                    previousStatus = a1.previousStatus or "",
                    voiceChannelId = a2.voiceChannelId,
                    voiceSessionId = a2.voiceSessionId,
                    userId = a2.userId,
                }
            )
        elseif not Flags.FFlagPartyVoiceLogActiveDM then
            a1:fireCEVAnalyticsEvent(
                Analytics.EventNames.PartyVoiceStateChanged,
                {
                    activeDm = "",
                    partyId = a3 or "",
                    status = a2.status,
                    detail = a2.detail or "",
                    previousStatus = a1.previousStatus or "",
                    voiceChannelId = a2.voiceChannelId,
                    voiceSessionId = a2.voiceSessionId,
                    userId = a2.userId,
                }
            )
        else
            a1:fireCEVAnalyticsEvent(
                Analytics.EventNames.PartyVoiceStateChanged,
                {
                    partyId = a3 or "",
                    status = a2.status,
                    detail = a2.detail or "",
                    previousStatus = a1.previousStatus or "",
                    voiceChannelId = a2.voiceChannelId,
                    voiceSessionId = a2.voiceSessionId,
                    userId = a2.userId,
                    activeDm = a4 or "",
                }
            )
        end
    end

    a1.previousStatus = a2.status
end

function u23.logPartyVoiceConnectedState(a1, a2, a3, a4)
    -- Line: 171
    -- upvalues: Flags (val), Analytics (val)
    -- types: a1: table, a3: string?, a4: string?
    if not a1.isInitialized then
        return
    end

    if not Flags.FFlagPartyVoiceLogActiveDM then
        a1:fireCEVAnalyticsEvent(
            Analytics.EventNames.PartyVoiceConnectedParticipantsOnJoin,
            {
                activeDm = "",
                userId = if not a2.userId then 0 else a2.userId,
                partyId = a3 or "",
                status = if not a2.status then "" else a2.status,
                voiceChannelId = if not a2.voiceChannelId then "" else a2.voiceChannelId,
                voiceSessionId = if not a2.voiceSessionId then "" else a2.voiceSessionId,
                voicePlaySessionId = if not a2.voicePlaySessionId then "" else a2.voicePlaySessionId,
                participants = if not a2.participants then "" else a2.participants,
                numberActive = a2.numberActive or 0,
            }
        )
    else
        a1:fireCEVAnalyticsEvent(
            Analytics.EventNames.PartyVoiceConnectedParticipantsOnJoin,
            {
                userId = if not a2.userId then 0 else a2.userId,
                partyId = a3 or "",
                status = if not a2.status then "" else a2.status,
                voiceChannelId = if not a2.voiceChannelId then "" else a2.voiceChannelId,
                voiceSessionId = if not a2.voiceSessionId then "" else a2.voiceSessionId,
                voicePlaySessionId = if not a2.voicePlaySessionId then "" else a2.voicePlaySessionId,
                participants = if not a2.participants then "" else a2.participants,
                numberActive = a2.numberActive or 0,
                activeDm = a4 or "",
            }
        )
    end

    a1:logLaunchFlowEndEvent()
end

function u23.logPartyVoiceJoinAttempt(a1, a2) -- Line: 209; upvalues: Flags (val), Analytics (val)
    if not a1.isInitialized then
        return
    end

    if not Flags.FFlagPartyVoiceLogActiveDM then
        a1:fireCEVAnalyticsEvent(
            Analytics.EventNames.PartyVoiceJoinAttempt,
            {
                activeDm = "",
                userId = if not a2.userId then 0 else a2.userId,
                partyId = if not a2.partyId then "" else a2.partyId,
                targetPlaceId = if not a2.targetPlaceId then 0 else a2.targetPlaceId,
                isConnected = if not a2.isConnected then false else a2.isConnected,
            }
        )
    else
        a1:fireCEVAnalyticsEvent(
            Analytics.EventNames.PartyVoiceJoinAttempt,
            {
                userId = if not a2.userId then 0 else a2.userId,
                partyId = if not a2.partyId then "" else a2.partyId,
                targetPlaceId = if not a2.targetPlaceId then 0 else a2.targetPlaceId,
                isConnected = if not a2.isConnected then false else a2.isConnected,
                activeDm = if not a2.activeDm then "" else a2.activeDm,
            }
        )
    end

    a1:logLaunchFlowBeginEvent()
end

function u23.logLaunchFlowBeginEvent(a1) -- Line: 234; upvalues: LoggingProtocol (val)
    LoggingProtocol.default:logEvent("party_voice_launch_flow_begin")
end

function u23.logLaunchFlowEndEvent(a1) -- Line: 238; upvalues: LoggingProtocol (val)
    LoggingProtocol.default:logEvent("party_voice_launch_flow_end")
end

function u23.logPartyVoiceJoinFailure(a1, a2, a3, a4)
    -- Line: 242
    -- upvalues: Analytics (val)
    -- types: a1: table, a2: string, a3: string?, a4: number?
    if not a1.isInitialized then
        return
    end

    a1:fireCEVAnalyticsEvent(
        Analytics.EventNames.PartyVoiceJoinFailure,
        {partyId = a2, errorMessage = a3 or "", userId = a4 or 0}
    )
end

function u23.logPartyVoiceUnmuteParticipant(a1, a2, a3)
    -- Line: 254
    -- upvalues: Analytics (val)
    -- types: a1: table, a2: string, a3: number
    if not a1.isInitialized then
        return
    end

    a1:fireCEVAnalyticsEvent(
        Analytics.EventNames.PartyVoiceUnmuteParticipant,
        {partyId = a2, userId = a3 or 0}
    )
end

function u23.logPartyVoiceMuteParticipant(a1, a2, a3)
    -- Line: 265
    -- upvalues: Analytics (val)
    -- types: a1: table, a2: string, a3: number
    if not a1.isInitialized then
        return
    end

    a1:fireCEVAnalyticsEvent(
        Analytics.EventNames.PartyVoiceMuteParticipant,
        {partyId = a2, userId = a3 or 0}
    )
end

function u23.logPartyVoiceBlockParticipant(a1, a2, a3)
    -- Line: 276
    -- upvalues: Analytics (val)
    -- types: a1: table, a2: string, a3: number
    if not a1.isInitialized then
        return
    end

    a1:fireCEVAnalyticsEvent(
        Analytics.EventNames.PartyVoiceBlockParticipant,
        {partyId = a2, userId = a3 or 0}
    )
end

function u23.logPartyVoiceUnblockParticipant(a1, a2, a3)
    -- Line: 287
    -- upvalues: Analytics (val)
    -- types: a1: table, a2: string, a3: number
    if not a1.isInitialized then
        return
    end

    a1:fireCEVAnalyticsEvent(
        Analytics.EventNames.PartyVoiceUnblockParticipant,
        {partyId = a2, userId = a3 or 0}
    )
end

function u23.logPartyVoiceOnCrossExperienceStartedSignalReceived(a1, a2, a3)
    -- Line: 298
    -- upvalues: Analytics (val)
    -- types: a1: table, a2: boolean, a3: boolean
    if not a1.isInitialized then
        return
    end

    a1:fireCEVAnalyticsEvent(
        Analytics.EventNames.PartyVoiceOnCrossExperienceStartedSignalReceived,
        {hasExperienceStarted = a2, isActiveDM = a3}
    )
end

function u23.logPartyVoiceStateChangeHandlerRun(a1, a2, a3)
    -- Line: 311
    -- upvalues: Analytics (val)
    -- types: a1: table, a2: boolean
    if not a1.isInitialized then
        return
    end

    a1:fireCEVAnalyticsEvent(
        Analytics.EventNames.PartyVoiceStateChangeHandlerRun,
        {isActiveDM = a2, status = a3.status, detail = a3.detail or ""}
    )
end

function u23.reset(a1) -- Line: 325
    a1.previousStatus = nil
end

u23.default = u23.new()

return u23