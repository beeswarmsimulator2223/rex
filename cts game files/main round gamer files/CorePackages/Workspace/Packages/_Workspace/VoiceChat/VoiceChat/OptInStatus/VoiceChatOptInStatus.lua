-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.OptInStatus.VoiceChatOptInStatus
-- Decompile time: 2.35 ms

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local SetVoiceChatOptInStatus = require(VoiceChat.OptInStatus.SetVoiceChatOptInStatus)
local Parent = VoiceChat.Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 6; upvalues: SetVoiceChatOptInStatus (val), Cryo (val)
    local v1 = a1 or {}

    if a2.type == SetVoiceChatOptInStatus.name then
        v1 = Cryo.Dictionary.join(
            v1,
            {isUserOptIn = a2.isUserOptIn}
        )
    end

    return v1
end