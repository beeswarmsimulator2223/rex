-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.VoiceChatAudioDeviceInput
-- Decompile time: 0.75 ms

local u0 = {}

function u0.tag(a1) -- Line: 10; types: a1: userdata
    a1:AddTag("RbxDefaultVoiceDevice")
end

function u0.isVoiceChatAudioDeviceInput(a1) -- Line: 14; types: a1: userdata
    return a1:HasTag("RbxDefaultVoiceDevice")
end

function u0.hasVoiceChatAudioDeviceInput(a1) -- Line: 18; upvalues: u0 (val); types: a1: table?
    if not a1 then
        return false
    end

    for i in a1 do
        if u0.isVoiceChatAudioDeviceInput(i) then
            return true
        end
    end

    return false
end

return u0