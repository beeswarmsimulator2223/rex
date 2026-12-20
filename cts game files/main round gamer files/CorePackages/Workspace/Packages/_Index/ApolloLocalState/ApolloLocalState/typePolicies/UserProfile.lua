-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.typePolicies.UserProfile
-- Decompile time: 1.17 ms

local Parent = script:FindFirstAncestor("ApolloLocalState").Parent
local Cryo = require(Parent.Cryo)
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local FFlagUserProfileMergeCachedNames = require(Parent.SharedFlags).FFlagUserProfileMergeCachedNames
local makeDefaultReadPolicy = require(script.Parent.utils.makeDefaultReadPolicy)
local v1 = if not FFlagUserProfilePlatformProfile then
    nil
else
    function(a1, a2, a3) -- Line: 8; upvalues: Cryo (val)
        if a2 and a2.platformName ~= nil and a3 and a3.platformName == nil then
            return Cryo.Dictionary.join(
                a3,
                {platformName = a2.platformName}
            )
        end

        return a3
    end

if FFlagUserProfileMergeCachedNames then
    function v1(a1, a2, a3) -- Line: 16; upvalues: Cryo (val)
        if a2 and a3 then
            return Cryo.Dictionary.join(a2, a3)
        end

        return a3
    end
end

return {
    fields = {
        platformProfileId = {read = if not FFlagUserProfilePlatformProfile then makeDefaultReadPolicy("") else nil},
        names = {merge = v1},
    },
}