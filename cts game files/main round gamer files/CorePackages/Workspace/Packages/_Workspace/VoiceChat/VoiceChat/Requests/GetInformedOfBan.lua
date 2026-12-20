-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.Requests.GetInformedOfBan
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("VoiceChat")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 10; upvalues: Url (val)
    return a1(string.format("%sv1/moderation/informed-of-ban", Url.VOICE_URL), "GET")
end