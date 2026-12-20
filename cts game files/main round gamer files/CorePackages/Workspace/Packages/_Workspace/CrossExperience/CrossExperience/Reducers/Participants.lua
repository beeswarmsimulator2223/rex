-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Reducers.Participants
-- Decompile time: 39.36 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local dependencies = require(CrossExperience.dependencies)
local Rodux = dependencies.Rodux
local Cryo = dependencies.Cryo
local ParticipantAdded = require(CrossExperience.Actions).ParticipantAdded
local ParticipantRemoved = require(CrossExperience.Actions).ParticipantRemoved
local ParticipantIsActive = require(CrossExperience.Actions).ParticipantIsActive
local ParticipantIsInactive = require(CrossExperience.Actions).ParticipantIsInactive
local ParticipantWasMuted = require(CrossExperience.Actions).ParticipantWasMuted
local ParticipantWasUnmuted = require(CrossExperience.Actions).ParticipantWasUnmuted
local VoiceChangerWasEnabled = require(CrossExperience.Actions).VoiceChangerWasEnabled
local VoiceChangerWasDisabled = require(CrossExperience.Actions).VoiceChangerWasDisabled
local VoicePackWasSet = require(CrossExperience.Actions).VoicePackWasSet
local VoiceChangerFeedbackWasEnabled = require(CrossExperience.Actions).VoiceChangerFeedbackWasEnabled
local VoiceChangerFeedbackWasDisabled = require(CrossExperience.Actions).VoiceChangerFeedbackWasDisabled
local ParticipantAudioFocusChanged = require(CrossExperience.Actions).ParticipantAudioFocusChanged
local ExperienceJoined = require(CrossExperience.Actions).ExperienceJoined
local ExperienceLeft = require(CrossExperience.Actions).ExperienceLeft
local RestoreState = require(CrossExperience.Actions).RestoreState
local MuteParticipant = require(CrossExperience.Actions).MuteParticipant
local UnmuteParticipant = require(CrossExperience.Actions).UnmuteParticipant

require(CrossExperience.Types)

local Utils = require(CrossExperience.Utils)
local u84 = {participants = {}, activeUserIds = {}, publicVoiceFocusedUserIds = {}}

local function v1(a1) -- Line: 56; upvalues: u84 (val), Utils (val)
    local v1 = u84

    if a1 then
        v1.participants = Utils.stringMapToNumberMap(a1.participants)
        v1.activeUserIds = a1.activeUserIds
        v1.publicVoiceFocusedUserIds = Utils.stringMapToNumberMap(a1.publicVoiceFocusedUserIds)
    end

    return v1
end

return function(a1)
    -- Line: 67
    -- upvalues: Rodux (val), u84 (val), Utils (val), ParticipantAdded (val), Cryo (val), ParticipantRemoved (val)
    -- upvalues: ParticipantWasMuted (val), ParticipantWasUnmuted (val), VoiceChangerWasEnabled (val)
    -- upvalues: VoiceChangerWasDisabled (val), VoicePackWasSet (val), VoiceChangerFeedbackWasEnabled (val)
    -- upvalues: VoiceChangerFeedbackWasDisabled (val), ParticipantIsActive (val), ParticipantIsInactive (val)
    -- upvalues: ExperienceJoined (val), RestoreState (val), ParticipantAudioFocusChanged (val), MuteParticipant (val)
    -- upvalues: UnmuteParticipant (val), ExperienceLeft (val)
    local createReducer = Rodux.createReducer
    local v1 = u84

    if a1 then
        v1.participants = Utils.stringMapToNumberMap(a1.participants)
        v1.activeUserIds = a1.activeUserIds
        v1.publicVoiceFocusedUserIds = Utils.stringMapToNumberMap(a1.publicVoiceFocusedUserIds)
    end

    local v2 = {}

    v2[ParticipantAdded.name] = function(a1, a2) -- Line: 70; upvalues: Cryo (upval)
        local participant = a2.payload.participant

        if a1.participants[participant.userId] then
            return a1
        end

        local v1 = table.clone(a1.participants)
        v1[participant.userId] = participant

        return Cryo.Dictionary.join(
            a1,
            {participants = v1}
        )
    end

    v2[ParticipantRemoved.name] = function(a1, a2) -- Line: 84; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if not a1.participants[userId] then
            return a1
        end

        local v1 = table.clone(a1.participants)
        local v2 = table.clone(a1.activeUserIds)
        local publicVoiceFocusedUserIds = a1.publicVoiceFocusedUserIds
        local v3 = table.find(v2, userId)
        v1[userId] = nil

        if publicVoiceFocusedUserIds[userId] then
            publicVoiceFocusedUserIds = table.clone(a1.publicVoiceFocusedUserIds)
            publicVoiceFocusedUserIds[userId] = nil
        end

        if v3 then
            table.remove(v2, v3)
        end

        return Cryo.Dictionary.join(
            a1,
            {
                participants = v1,
                activeUserIds = v2,
                publicVoiceFocusedUserIds = publicVoiceFocusedUserIds,
            }
        )
    end

    v2[ParticipantWasMuted.name] = function(a1, a2) -- Line: 113; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if not a1.participants[userId] then
            return a1
        end

        local participants = a1.participants
        local activeUserIds = a1.activeUserIds
        local v1 = table.find(activeUserIds, userId)

        if not participants[userId].isMuted then
            participants = table.clone(a1.participants)
            participants[userId].isMuted = true
        end

        if v1 then
            table.remove(table.clone(a1.activeUserIds), v1)
        end

        return Cryo.Dictionary.join(
            a1,
            {participants = participants, activeUserIds = activeUserIds}
        )
    end

    v2[ParticipantWasUnmuted.name] = function(a1, a2) -- Line: 140; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if a1.participants[userId] and a1.participants[userId].isMuted then
            local v1 = table.clone(a1.participants)
            v1[userId].isMuted = false

            return Cryo.Dictionary.join(
                a1,
                {participants = v1}
            )
        end

        return a1
    end

    v2[VoiceChangerWasEnabled.name] = function(a1, a2) -- Line: 156; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if not a1.participants[userId] then
            return a1
        end

        local v1 = table.clone(a1.participants)
        local v2 = table.clone(a1.participants[userId])
        v2.isVoiceChangerActive = true
        v1[userId] = v2

        return Cryo.Dictionary.join(
            a1,
            {participants = v1}
        )
    end

    v2[VoiceChangerWasDisabled.name] = function(a1, a2) -- Line: 175; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if not a1.participants[userId] then
            return a1
        end

        local v1 = table.clone(a1.participants)
        local v2 = table.clone(a1.participants[userId])
        v2.isVoiceChangerActive = false
        v1[userId] = v2

        return Cryo.Dictionary.join(
            a1,
            {participants = v1}
        )
    end

    v2[VoicePackWasSet.name] = function(a1, a2) -- Line: 194; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if not a1.participants[userId] then
            return a1
        end

        local v1 = table.clone(a1.participants)
        local v2 = table.clone(a1.participants[userId])
        v2.selectedVoicePack = a2.payload.voicePackName or "None"
        v1[userId] = v2

        return Cryo.Dictionary.union(
            a1,
            {participants = v1}
        )
    end

    v2[VoiceChangerFeedbackWasEnabled.name] = function(a1, a2) -- Line: 210; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if not a1.participants[userId] then
            return a1
        end

        local v1 = table.clone(a1.participants)
        local v2 = table.clone(a1.participants[userId])
        v2.isVoiceChangerHearMyselfActive = true
        v1[userId] = v2

        return Cryo.Dictionary.join(
            a1,
            {participants = v1}
        )
    end

    v2[VoiceChangerFeedbackWasDisabled.name] = function(a1, a2) -- Line: 229; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if not a1.participants[userId] then
            return a1
        end

        local v1 = table.clone(a1.participants)
        local v2 = table.clone(a1.participants[userId])
        v2.isVoiceChangerHearMyselfActive = false
        v1[userId] = v2

        return Cryo.Dictionary.join(
            a1,
            {participants = v1}
        )
    end

    v2[ParticipantIsActive.name] = function(a1, a2) -- Line: 248; upvalues: Cryo (upval)
        local userId = a2.payload.userId
        local v1 = table.clone(a1.activeUserIds)
        local v2 = table.find(v1, userId)

        if not v2 then
            table.insert(v1, userId)
        elseif v2 ~= #v1 then
            table.remove(v1, v2)
            table.insert(v1, userId)
        end

        return Cryo.Dictionary.join(
            a1,
            {activeUserIds = v1}
        )
    end

    v2[ParticipantIsInactive.name] = function(a1, a2) -- Line: 267; upvalues: Cryo (upval)
        local v1 = table.find(a1.activeUserIds, a2.payload.userId)

        if not v1 then
            return a1
        end

        local v2 = table.clone(a1.activeUserIds)
        table.remove(v2, v1)

        return Cryo.Dictionary.join(
            a1,
            {activeUserIds = v2}
        )
    end

    v2[ExperienceJoined.name] = function(a1, a2) -- Line: 283; upvalues: Cryo (upval)
        local payload = a2.payload

        if payload.participants and payload.activeUserIds then
            return Cryo.Dictionary.join(
                a1,
                {
                    participants = payload.participants,
                    activeUserIds = payload.activeUserIds,
                    publicVoiceFocusedUserIds = payload.publicVoiceFocusedUserIds,
                }
            )
        end

        return a1
    end

    v2[RestoreState.name] = function(a1, a2) -- Line: 295; upvalues: Cryo (upval)
        if a2.payload.Participants then
            return Cryo.Dictionary.join(
                {},
                a2.payload.Participants
            )
        end

        return a1
    end

    v2[ParticipantAudioFocusChanged.name] = function(a1, a2) -- Line: 302; upvalues: Cryo (upval)
        local contextIds = a2.payload.contextIds
        local v1 = table.clone(a1.publicVoiceFocusedUserIds)

        if contextIds then
            local v2

            for k, v in pairs(contextIds) do
                v2 = tonumber(k)

                if v2 then
                    if not (v == 1) then
                        v1[v2] = nil
                    else
                        v1[v2] = true
                    end
                end
            end
        end

        return Cryo.Dictionary.join(
            a1,
            {publicVoiceFocusedUserIds = v1}
        )
    end

    v2[MuteParticipant.name] = function(a1, a2) -- Line: 330; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if a1.participants[userId] and not a1.participants[userId].isMutedLocally then
            local v1 = table.clone(a1.participants)
            v1[userId].isMutedLocally = true

            return Cryo.Dictionary.join(
                a1,
                {participants = v1}
            )
        end

        return a1
    end

    v2[UnmuteParticipant.name] = function(a1, a2) -- Line: 343; upvalues: Cryo (upval)
        local userId = a2.payload.userId

        if a1.participants[userId] and a1.participants[userId].isMutedLocally == true then
            local v1 = table.clone(a1.participants)
            v1[userId].isMutedLocally = false

            return Cryo.Dictionary.join(
                a1,
                {participants = v1}
            )
        end

        return a1
    end

    v2[ExperienceLeft.name] = function() -- Line: 356
        return {participants = {}, activeUserIds = {}, publicVoiceFocusedUserIds = {}}
    end

    return createReducer(v1, v2)
end