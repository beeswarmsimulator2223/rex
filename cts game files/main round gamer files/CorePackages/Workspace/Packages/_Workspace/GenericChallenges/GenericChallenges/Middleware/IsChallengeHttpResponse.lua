-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.IsChallengeHttpResponse
-- Decompile time: 1.46 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local constants = require(GenericChallenges.Utils.constants)

return function(a1, a2) -- Line: 7; upvalues: constants (val); types: a1: number, a2: table
    local v1 = false

    if a1 == constants.forbiddenStatusCode then
        v1 = false

        if a2[constants.challengeTypeHeader] ~= nil then
            v1 = false

            if a2[constants.challengeIdHeader] ~= nil then
                v1 = a2[constants.challengeMetadataHeader] ~= nil
            end
        end
    end

    return v1
end