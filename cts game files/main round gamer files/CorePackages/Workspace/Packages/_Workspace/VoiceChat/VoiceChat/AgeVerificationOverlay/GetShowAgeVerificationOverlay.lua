-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.GetShowAgeVerificationOverlay
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("VoiceChat")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2, a3) -- Line: 10; upvalues: Url (val)
    assert(type(a3) == "string", "GetShowAgeVerificationOverlay request expects placeId to be a string")
    assert(type(a2) == "string", "GetShowAgeVerificationOverlay request expects universeId to be a string")

    return a1(string.format("%s/v1/settings/verify/show-age-verification-overlay/%s", Url.VOICE_URL, if a3 == "" then a2 else if a3 == nil then a2 else a2 .. "?placeId=" .. a3), "GET")
end