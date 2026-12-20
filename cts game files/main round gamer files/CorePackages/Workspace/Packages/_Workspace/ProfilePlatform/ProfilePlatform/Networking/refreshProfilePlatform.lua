-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.refreshProfilePlatform
-- Decompile time: 2.24 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Cryo = require(Parent.Cryo)
local Enums = require(ProfilePlatform.Common.Enums)
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)

function refreshProfilePlatform(a1)
    -- Line: 15
    -- upvalues: Cryo (val), Enums (val), getProfilePlatform (val)
    -- types: a1: table
    return getProfilePlatform.API({
        includeComponentOrdering = false,
        profileType = a1.profileType,
        profileId = a1.profileId,
        components = Cryo.List.map(
            a1.components,
            function(a1) -- Line: 16; upvalues: Enums (upval)
                local v1 = {component = a1}

                if a1 == Enums.Components.Actions then
                    v1.isActionsV2Supported = true
                end

                return v1
            end
        ),
    })
end

return refreshProfilePlatform