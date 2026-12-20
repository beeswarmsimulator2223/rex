-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Requests.GetShowPhoneVerificationUpsell
-- Decompile time: 1.94 ms

local VoiceChatCore = script:FindFirstAncestor("VoiceChatCore")
local Constants = require(VoiceChatCore.Constants)

return function(a1, a2, a3, a4) -- Line: 4; upvalues: Constants (val); types: a2: string, a3: string, a4: number?
    assert(type(a2) == "string", "GetShowPhoneVerificationUpsell request expects universeId to be a string")

    local v1 = string.format("%s/v1/phone-verification/configuration?layerName=%s&experienceId=%s", Constants.UPSELL_CARD_URL, a3, a2)

    if a4 and a4 > 0 then
        v1 = v1 .. "&sessionStartTime=" .. a4
    end

    return a1(v1, "GET")
end