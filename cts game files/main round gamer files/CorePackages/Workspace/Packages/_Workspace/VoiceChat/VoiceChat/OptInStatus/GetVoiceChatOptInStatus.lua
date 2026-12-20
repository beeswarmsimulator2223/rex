-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.OptInStatus.GetVoiceChatOptInStatus
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("VoiceChat")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 10; upvalues: Url (val)
    return a1(string.format("%s/v1/settings/user-opt-in", Url.VOICE_URL), "GET")
end