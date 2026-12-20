-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.Requests.PostUserOptIn
-- Decompile time: 1.66 ms

local Parent = (script:FindFirstAncestor("VoiceChat")).Parent
local HttpService = game:GetService("HttpService")
local Url = require(Parent.Http).Url

return function(a1, a2, a3) -- Line: 15; upvalues: Url (val), HttpService (val)
    local v1
    assert(type(a2) == "boolean", "UserOptIn request expects isUserOptIn to be a boolean")

    local v2 = string.format("%sv1/settings/user-opt-in/", Url.VOICE_URL)

    if a3 == nil then
        v1 = HttpService:JSONEncode({isUserOptIn = a2})
    else
        assert(type(a3) == "boolean", "UserOptIn request expects isOptedInThroughUpsell to be a boolean")

        v1 = HttpService:JSONEncode({isUserOptIn = a2, isOptedInThroughUpsell = a3})
    end

    return a1(
        v2,
        "POST",
        {postBody = v1}
    )
end