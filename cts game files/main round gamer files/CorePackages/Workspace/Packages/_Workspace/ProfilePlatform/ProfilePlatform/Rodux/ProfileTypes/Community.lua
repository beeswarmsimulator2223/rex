-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Rodux.ProfileTypes.Community
-- Decompile time: 1.57 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Rodux = require(Parent.Rodux)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Common.Types)

local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)
local mergeProfileStateAndResponse = require(ProfilePlatform.Rodux.ProfileTypes.mergeProfileStateAndResponse)
local createReducer = Rodux.createReducer
local v1 = {}

v1[getProfilePlatform.Succeeded.name] = function(a1, a2)
    -- Line: 13
    -- upvalues: Enums (val), mergeProfileStateAndResponse (val)
    -- types: a2: table
    local responseBody = a2.responseBody

    if responseBody.profileType ~= Enums.ProfileTypes.Community then
        return a1
    end

    return mergeProfileStateAndResponse(a1, responseBody)
end

return createReducer(
    {},
    v1
)