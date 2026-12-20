-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.PostRecordUserSeenGeneralModal
-- Decompile time: 1.54 ms

local Parent = (script:FindFirstAncestor("VoiceChat")).Parent
local Url = require(Parent.Http).Url
local HttpService = game:GetService("HttpService")

return function(a1, a2) -- Line: 11; upvalues: HttpService (val), Url (val)
    assert(type(a2) == "string", "PostRecordUserSeenGeneralModal request expects modalId to be a string")
    return a1(
        string.format("%s/v1/settings/record-user-seen-modal", Url.VOICE_URL),
        "POST",
        (HttpService:JSONEncode({modalId = a2}))
    )
end