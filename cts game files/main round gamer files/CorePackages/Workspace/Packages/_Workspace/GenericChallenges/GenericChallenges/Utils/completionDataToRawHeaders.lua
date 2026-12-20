-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Utils.completionDataToRawHeaders
-- Decompile time: 1.39 ms

local constants = require(script.Parent.constants)
local Parent = (script:FindFirstAncestor("GenericChallenges")).Parent
local Base64 = require(Parent.AuthCommon).Utils.Base64
local HttpService = game:GetService("HttpService")

return function(a1) -- Line: 11; upvalues: constants (val), Base64 (val), HttpService (val); types: a1: table
    assert(a1.challengeId ~= nil, "challenge id must not be nil")
    assert(a1.challengeType ~= nil, "challenge type must not be nil")
    assert(a1.metadata ~= nil, "metadata must not be nil")

    local v1 = {}
    v1[constants.challengeIdHeader] = a1.challengeId
    v1[constants.challengeTypeHeader] = a1.challengeType
    v1[constants.challengeMetadataHeader] = (Base64.Encode(HttpService:JSONEncode(a1.metadata)))

    return v1
end