-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Flags.GetFFlagEnableSeamlessVoiceFeature
-- Decompile time: 8.04 ms

local VoiceChatCore = script:FindFirstAncestor("VoiceChatCore")
local Constants = require(VoiceChatCore.Constants)

game:DefineFastFlag("EnableSeamlessVoiceFeature", false)
game:DefineFastFlag("EnableConnectDisconnect", false)
game:DefineFastFlag("EnableHearingWithoutMicPermissions", false)
game:DefineFastFlag("EnableDeferVoiceConnection", false)
game:DefineFastFlag("EnableJoinVoiceIsMutedMic", false)
game:DefineFastFlag("EnableJoinVoiceTooltip", false)
game:DefineFastFlag("EnableInitialJoinVoiceButton", false)
game:DefineFastFlag("EnableHideJoinToastSubtitle", false)

local u56 = {}

u56[Constants.SeamlessVoiceFeatures.ConnectDisconnect] = function() -- Line: 22
    return game:GetFastFlag("EnableConnectDisconnect")
end

u56[Constants.SeamlessVoiceFeatures.HearingWithoutMicPermissions] = function() -- Line: 25
    return game:GetFastFlag("EnableHearingWithoutMicPermissions")
end

u56[Constants.SeamlessVoiceFeatures.JoinVoiceIsMutedMic] = function() -- Line: 28
    return game:GetFastFlag("EnableJoinVoiceIsMutedMic")
end

u56[Constants.SeamlessVoiceFeatures.JoinVoiceTooltip] = function() -- Line: 31
    return game:GetFastFlag("EnableJoinVoiceTooltip")
end

u56[Constants.SeamlessVoiceFeatures.InitialJoinVoice] = function() -- Line: 34
    return game:GetFastFlag("EnableInitialJoinVoiceButton")
end

u56[Constants.SeamlessVoiceFeatures.DeferConnection] = function() -- Line: 37
    return game:GetFastFlag("EnableDeferVoiceConnection")
end

u56[Constants.SeamlessVoiceFeatures.HideJoinToastSubtitle] = function() -- Line: 40
    return game:GetFastFlag("EnableHideJoinToastSubtitle")
end

return function(a1) -- Line: 45; upvalues: u56 (val)
    if type(a1) == "string" then
        a1 = {a1}
    end

    if a1 ~= nil and #a1 ~= 0 and game:GetFastFlag("EnableSeamlessVoiceFeature") then
        local v1

        for k, v in pairs(a1) do
            v1 = u56[v]

            if v1 and v1() then
                continue
            end

            return false
        end

        return true
    end

    return game:GetFastFlag("EnableSeamlessVoiceFeature")
end