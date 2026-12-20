-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.GlobalVoiceManager
-- Decompile time: 3.24 ms

local Parent = script:FindFirstAncestor("VoiceChat").Parent
local VoiceChatCore = require(Parent.VoiceChatCore)
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local CrossExperience = require(Parent.CrossExperience)
local SharedFlags = require(Parent.SharedFlags)
local default = VoiceChatCore.CoreVoiceManager.default
local default_2 = CrossExperienceVoice.CrossExperienceVoiceManager.default
local AUDIO_FOCUS_MANAGEMENT = CrossExperience.Constants.AUDIO_FOCUS_MANAGEMENT
local u25 = SharedFlags.GetFFlagEnableCrossExpVoice()
local u27 = SharedFlags.GetFFlagEnableCrossExperienceVoiceCaptureMute()
local u28 = {}
u28.__index = u28

function u28.new() -- Line: 38; upvalues: u28 (val)
    local v1 = {}
    setmetatable(v1, u28)

    return v1
end

function u28.isPublicVoiceFocused(a1) -- Line: 44; upvalues: u25 (val), default_2 (val), AUDIO_FOCUS_MANAGEMENT (val)
    return not u25
        or (default_2:getCurrentAudioContext()) == AUDIO_FOCUS_MANAGEMENT.UGC.CONTEXT_ID
end

function u28.isPrivateVoiceFocused(a1) -- Line: 49; upvalues: u25 (val), default_2 (val), AUDIO_FOCUS_MANAGEMENT (val)
    return u25 and (default_2:getCurrentAudioContext()) == AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID
end

function u28:MuteAll(a2)
    -- Line: 54
    -- upvalues: u27 (val), default_2 (val), default (val)
    -- types: self: table, a2: string?
    if self:isPrivateVoiceFocused() and u27 then
        default_2:muteAll(a2)
    end

    if self:isPublicVoiceFocused() and default:UserVoiceEnabled() and default:IsInitialized() then
        default:MuteAll(true, a2)
    end
end

function u28.UnmuteAll(a1, a2)
    -- Line: 64
    -- upvalues: u27 (val), default_2 (val), default (val)
    -- types: a1: table, a2: string?
    if a1:isPrivateVoiceFocused() and u27 then
        default_2:unmuteAll(a2)
    end

    if a1:isPublicVoiceFocused() and default:UserVoiceEnabled() and default:IsInitialized() then
        default:MuteAll(false, a2)
    end
end

u28.default = u28.new()

return u28