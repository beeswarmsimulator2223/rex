-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Reducers.voiceState
-- Decompile time: 3.86 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local FFlagEnableVoiceChatStorybookFix = require(RobloxGui.Modules.Flags.FFlagEnableVoiceChatStorybookFix)
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local VOICE_STATE = if not FFlagEnableVoiceChatStorybookFix() then
    require(script.Parent.Parent.VoiceChatServiceManager).default.VOICE_STATE
else
    require(CorePackages.Workspace.Packages.VoiceChat).Constants.VOICE_STATE
local ParticipantAdded = require(script.Parent.Parent.Actions.ParticipantAdded)
local ParticipantRemoved = require(script.Parent.Parent.Actions.ParticipantRemoved)
local VoiceStateChanged = require(script.Parent.Parent.Actions.VoiceStateChanged)
local VoiceEnabledChanged = require(script.Parent.Parent.Actions.VoiceEnabledChanged)
local ParticipantsChanged = require(script.Parent.Parent.Actions.ParticipantsChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[VoiceEnabledChanged.name] = function(a1, a2) -- Line: 26; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {voiceEnabled = a2.enabled}
    )
end

v1[ParticipantAdded.name] = function(a1, a2) -- Line: 32; upvalues: VOICE_STATE (ref), Cryo (val)
    local userId = a2.userId
    return Cryo.Dictionary.join(
        a1,
        {[userId] = a1[userId] or VOICE_STATE.HIDDEN}
    )
end

v1[ParticipantRemoved.name] = function(a1, a2) -- Line: 42; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = Cryo.None

    return join(a1, v1)
end

v1[ParticipantsChanged.name] = function(a1, a2) -- Line: 49; upvalues: VOICE_STATE (ref)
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

v1[VoiceStateChanged.name] = function(a1, a2) -- Line: 69; upvalues: Cryo (val)
    if not a1[a2.userId] then
        return a1
    end

    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = a2.newState

    return join(a1, v1)
end

return (createReducer(
    {},
    v1
))