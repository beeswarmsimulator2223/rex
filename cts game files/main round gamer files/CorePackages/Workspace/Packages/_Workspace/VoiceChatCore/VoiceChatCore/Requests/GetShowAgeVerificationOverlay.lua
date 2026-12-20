-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Requests.GetShowAgeVerificationOverlay
-- Decompile time: 2.04 ms

local VoiceChatCore = script:FindFirstAncestor("VoiceChatCore")
local Constants = require(VoiceChatCore.Constants)

local function createQueryParams(a1) -- Line: 9; types: a1: table
    local v1 = ""
    local v2 = 0
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = v1 .. (if not (v2 > 0) then "" else "&") .. i .. "=" .. j
        v2 = v2 + 1
    end

    if v2 == 0 then
        return ""
    end

    return "?" .. v1
end

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: Constants (val), createQueryParams (val)
    -- types: a2: string, a3: string, a4: boolean?
    assert(type(a3) == "string", "GetShowAgeVerificationOverlay request expects placeId to be a string")
    assert(type(a2) == "string", "GetShowAgeVerificationOverlay request expects universeId to be a string")

    local v1 = true

    if type(a4) ~= "boolean" then
        v1 = type(a4) == "nil"
    end

    assert(v1, "GetShowAgeVerificationOverlay request expects hasMicPermissions to be a boolean or nil")

    local v2 = {}

    if a4 ~= nil then
        v2.userHasDisabledMicDevicePermissions = tostring(not a4)
    end

    if a3 ~= "" and a3 ~= nil then
        v2.placeId = a3
    end

    return a1(string.format("%s/v1/settings/verify/show-age-verification-overlay/%s%s", Constants.VOICE_URL, a2, (createQueryParams(v2))), "GET")
end