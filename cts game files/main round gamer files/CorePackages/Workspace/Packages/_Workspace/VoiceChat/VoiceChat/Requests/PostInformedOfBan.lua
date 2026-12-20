-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.Requests.PostInformedOfBan
-- Decompile time: 1.34 ms

local Parent = (script:FindFirstAncestor("VoiceChat")).Parent
local Url = require(Parent.Http).Url
local HttpService = game:GetService("HttpService")

return function(a1, a2) -- Line: 11; upvalues: Url (val), HttpService (val)
    assert(type(a2) == "boolean", "PostInformedOfBan request expects informedOfBan to be a boolean")
    return a1(
        string.format("%sv1/moderation/informed-of-ban", Url.VOICE_URL),
        "POST",
        (HttpService:JSONEncode({informedOfBan = a2}))
    )
end