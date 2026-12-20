-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.Voice.participants
-- Decompile time: 3.42 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Dictionary = require(Parent.llama).Dictionary
local None = require(Parent.llama).None
local Rodux = require(Parent.Rodux)
local VOICE_STATE = require(Parent.VoiceChat).Constants.VOICE_STATE
local Actions = ExpChat.Actions
local VoiceParticipantAdded = require(Actions.VoiceParticipantAdded)
local VoiceParticipantRemoved = require(Actions.VoiceParticipantRemoved)
local VoiceStateChanged = require(Actions.VoiceStateChanged)
local VoiceParticipantsChanged = require(Actions.VoiceParticipantsChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[VoiceParticipantAdded.name] = function(a1, a2) -- Line: 22; upvalues: Dictionary (val); types: a1: table
    local userId = a2.userId
    return Dictionary.join(
        a1,
        {[userId] = a1[userId] or "Hidden"}
    )
end

v1[VoiceParticipantRemoved.name] = function(a1, a2)
    -- Line: 32
    -- upvalues: Dictionary (val), None (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {[a2.userId] = None}
    )
end

v1[VoiceParticipantsChanged.name] = function(a1, a2) -- Line: 39; upvalues: VOICE_STATE (val)
    local INACTIVE
    local newParticipants = a2.newParticipants
    local v1 = table.clone(a1)
    local v2 = nil
    local v3 = nil

    for i, j in newParticipants, v2, v3 do
        INACTIVE = VOICE_STATE.INACTIVE

        if not j.subscriptionCompleted then
            INACTIVE = VOICE_STATE.CONNECTING
        elseif j.isMutedLocally then
            INACTIVE = VOICE_STATE.LOCAL_MUTED
        elseif j.isMuted then
            INACTIVE = VOICE_STATE.MUTED
        elseif j.isSignalActive then
            INACTIVE = VOICE_STATE.TALKING
        end

        v1[tostring(i)] = INACTIVE
    end

    return v1
end

v1[VoiceStateChanged.name] = function(a1, a2) -- Line: 59; upvalues: Dictionary (val); types: a1: table
    if not a1[a2.userId] then
        return a1
    end

    local join = Dictionary.join
    local v1 = {}
    v1[a2.userId] = a2.newState

    return join(a1, v1)
end

return createReducer(
    {},
    v1
)