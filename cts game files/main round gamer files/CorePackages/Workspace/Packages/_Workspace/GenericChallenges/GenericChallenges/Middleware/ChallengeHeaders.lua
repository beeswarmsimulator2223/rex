-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.ChallengeHeaders
-- Decompile time: 1.83 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local constants = require(GenericChallenges.Utils.constants)
local GenericType = require(GenericChallenges.Types.GenericType)
local Parent = GenericChallenges.Parent
local Base64 = require(Parent.AuthCommon).Utils.Base64
local HttpService = game:GetService("HttpService")
local u24 = {}
u24.__index = u24

function u24.new(a1)
    -- Line: 41
    -- upvalues: constants (val), Base64 (val), HttpService (val), GenericType (val), u24 (val)
    -- types: a1: table
    local v1 = {challengeId = a1[constants.challengeIdHeader]}
    local v2 = Base64.Decode(a1[constants.challengeMetadataHeader])
    v1.challengeMetadata = {
        raw = a1[constants.challengeMetadataHeader],
        decoded = v2,
        typed = HttpService:JSONDecode(v2),
    }
    v1.challengeType = {
        raw = a1[constants.challengeTypeHeader],
        typed = GenericType.fromRawValue(a1[constants.challengeTypeHeader]),
    }

    return (setmetatable(v1, u24))
end

return u24