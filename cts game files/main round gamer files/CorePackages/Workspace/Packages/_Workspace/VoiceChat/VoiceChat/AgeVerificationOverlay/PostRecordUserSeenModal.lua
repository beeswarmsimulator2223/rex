-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.PostRecordUserSeenModal
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("VoiceChat")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 10; upvalues: Url (val)
    return a1(
        string.format("%s/v1/settings/record-user-seen-upsell-modal", Url.VOICE_URL),
        "POST",
        {postBody = "{}"}
    )
end