-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Analytics.EventStreamActionList
-- Decompile time: 4.01 ms

local Parent = script:FindFirstAncestor("CrossExperienceVoice").Parent
local Cryo = require(Parent.Cryo)
local Dash = require(Parent.Dash)
local Enums = require(Parent.SocialLuaAnalytics).Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local EventNames = require(script.Parent.EventNames)
local v1 = {cevJoinAttemptId = Dash.identity, clientTimeStamp = Dash.identity}
local v2 = {}
v2[EventNames.PartyVoiceStateChanged] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceStateChanged,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {
            userId = Dash.identity,
            partyId = Dash.identity,
            detail = Dash.identity,
            voiceSessionId = Dash.identity,
            voiceChannelId = Dash.identity,
            status = Dash.identity,
            previousStatus = Dash.identity,
            activeDm = Dash.identity,
        }
    ),
}
v2[EventNames.PartyVoiceJoinAttempt] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceJoinAttempt,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {
            userId = Dash.identity,
            partyId = Dash.identity,
            targetPlaceId = Dash.identity,
            isConnected = Dash.identity,
            activeDm = Dash.identity,
        }
    ),
}
v2[EventNames.PartyVoiceJoinFailure] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceJoinFailure,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {
            userId = Dash.identity,
            partyId = Dash.identity,
            errorMessage = Dash.identity,
        }
    ),
}
v2[EventNames.PartyVoiceConnectedParticipantsOnJoin] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceConnectedParticipantsOnJoin,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {
            userId = Dash.identity,
            partyId = Dash.identity,
            status = Dash.identity,
            voiceChannelId = Dash.identity,
            voiceSessionId = Dash.identity,
            voicePlaySessionId = Dash.identity,
            participants = Dash.identity,
            numberActive = Dash.identity,
            activeDm = Dash.identity,
        }
    ),
}
v2[EventNames.PartyVoiceUnmuteParticipant] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceUnmuteParticipant,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {userId = Dash.identity, partyId = Dash.identity}
    ),
}
v2[EventNames.PartyVoiceMuteParticipant] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceMuteParticipant,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {userId = Dash.identity, partyId = Dash.identity}
    ),
}
v2[EventNames.PartyVoiceBlockParticipant] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceBlockParticipant,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {userId = Dash.identity, partyId = Dash.identity}
    ),
}
v2[EventNames.PartyVoiceUnblockParticipant] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceUnblockParticipant,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {userId = Dash.identity, partyId = Dash.identity}
    ),
}
v2[EventNames.PartyVoiceOnCrossExperienceStartedSignalReceived] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceOnCrossExperienceStartedSignalReceived,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {hasExperienceStarted = Dash.identity, isActiveDM = Dash.identity}
    ),
}
v2[EventNames.PartyVoiceStateChangeHandlerRun] = {
    context = Contexts.PartyVoice,
    eventType = EventTypes.PartyVoiceStateChangeHandlerRun,
    formatRulesForAdditionalInfo = Cryo.Dictionary.union(
        v1,
        {
            isActiveDM = Dash.identity,
            status = Dash.identity,
            detail = Dash.identity,
        }
    ),
}

return v2