-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Utils.decodeChallengeMetadata
-- Decompile time: 1.31 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local HttpService = game:GetService("HttpService")
local Base64 = require(Parent.AuthCommon).Utils.Base64

require(GenericChallenges.Types.ChallengeMetadata)

return function(a1) -- Line: 15; upvalues: HttpService (val), Base64 (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        local success, err = pcall(function() -- Line: 20; upvalues: HttpService (upval), Base64 (upval), a1 (val)
            return HttpService:JSONDecode((Base64.Decode(a1)))
        end)

        if success and typeof(err) == "table" then
            return err
        end

        return nil
    end

    return nil
end