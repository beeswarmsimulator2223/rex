-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.Voice.participantsMuted
-- Decompile time: 1.60 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Dictionary = require(Parent.llama).Dictionary
local None = require(Parent.llama).None
local Rodux = require(Parent.Rodux)
local Actions = ExpChat.Actions
local VoiceParticipantToggleMuted = require(Actions.VoiceParticipantToggleMuted)
local VoiceParticipantAdded = require(Actions.VoiceParticipantAdded)
local VoiceParticipantRemoved = require(Actions.VoiceParticipantRemoved)
local createReducer = Rodux.createReducer
local v1 = {}

v1[VoiceParticipantAdded.name] = function(a1, a2) -- Line: 19; upvalues: Dictionary (val); types: a1: table
    local userId = a2.userId
    return Dictionary.set(a1, userId, a1[userId] or false)
end

v1[VoiceParticipantRemoved.name] = function(a1, a2)
    -- Line: 27
    -- upvalues: Dictionary (val), None (val)
    -- types: a1: table
    return Dictionary.set(a1, a2.userId, None)
end

v1[VoiceParticipantToggleMuted.name] = function(a1, a2) -- Line: 32; upvalues: Dictionary (val); types: a1: table
    if a1[a2.userId] == nil then
        return a1
    end

    local join = Dictionary.join
    local v1 = {}
    v1[a2.userId] = a2.isMuted

    return join(a1, v1)
end

return createReducer(
    {},
    v1
)