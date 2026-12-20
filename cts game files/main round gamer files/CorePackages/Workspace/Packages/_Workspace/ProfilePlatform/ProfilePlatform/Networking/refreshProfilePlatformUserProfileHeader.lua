-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.refreshProfilePlatformUserProfileHeader
-- Decompile time: 1.43 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Enums = require(ProfilePlatform.Common.Enums)
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)

function GetProfilePlatform(a1) -- Line: 7; upvalues: getProfilePlatform (val), Enums (val); types: a1: string
    return getProfilePlatform.API({
        includeComponentOrdering = false,
        profileId = a1,
        profileType = Enums.ProfileTypes.User,
        components = {{component = Enums.Components.UserProfileHeader}},
    })
end

return GetProfilePlatform