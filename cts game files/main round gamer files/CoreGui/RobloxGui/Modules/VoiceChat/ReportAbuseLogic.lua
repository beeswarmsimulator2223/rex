-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.ReportAbuseLogic
-- Decompile time: 1.01 ms

require(script.Parent.VoiceChatServiceManager)

local u5 = {voice = "voice", text = "text", other = "other"}

function GetDefaultMethodOfAbuse(a1, a2) -- Line: 14; upvalues: u5 (val); types: a1: table?
    if a1 then
        if (a2:getRecentUsersInteractionData())[tostring(a1.UserId)] then
            return u5.voice
        end

        return u5.text
    end

    if a2:GetMutedAnyone() then
        return u5.voice
    end

    return u5.text
end

return {MethodsOfAbuse = u5, GetDefaultMethodOfAbuse = GetDefaultMethodOfAbuse}