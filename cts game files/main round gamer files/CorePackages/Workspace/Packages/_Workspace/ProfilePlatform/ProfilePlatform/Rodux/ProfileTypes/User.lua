-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Rodux.ProfileTypes.User
-- Decompile time: 3.12 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Rodux = require(Parent.Rodux)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Common.Types)

local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)
local mergeProfileStateAndResponse = require(ProfilePlatform.Rodux.ProfileTypes.mergeProfileStateAndResponse)
local FFlagProfilePlatformGracefulVisibility = require(ProfilePlatform.Flags.FFlagProfilePlatformGracefulVisibility)

require(ProfilePlatform.Types.Component)

local createReducer = Rodux.createReducer
local v1 = {}

v1[getProfilePlatform.Succeeded.name] = function(a1, a2)
    -- Line: 24
    -- upvalues: Enums (val), FFlagProfilePlatformGracefulVisibility (val), mergeProfileStateAndResponse (val)
    -- types: a2: table
    local responseBody = a2.responseBody

    if responseBody.profileType ~= Enums.ProfileTypes.User then
        return a1
    end

    local v1 = nil

    if FFlagProfilePlatformGracefulVisibility and responseBody.onlyEssentialComponents ~= true then
        for i, j in if not a2.postBody then
            {}
        else
            if not a2.postBody.components then {} else a2.postBody.components do
            if j.component == Enums.Components.Friends
                and responseBody.components[Enums.Components.Friends] == nil then
                v1 = {Enums.Components.Friends}
                break
            end
        end
    end

    return mergeProfileStateAndResponse(a1, responseBody, v1)
end

return createReducer(
    {},
    v1
)