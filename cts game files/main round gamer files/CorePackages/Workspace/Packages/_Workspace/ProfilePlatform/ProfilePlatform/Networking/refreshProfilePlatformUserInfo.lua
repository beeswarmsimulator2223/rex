-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.refreshProfilePlatformUserInfo
-- Decompile time: 1.46 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Types.Component)

local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)

function GetProfilePlatform(a1) -- Line: 10; upvalues: Enums (val), getProfilePlatform (val); types: a1: string
    local v1 = {
        {component = Enums.Components.UserProfileHeader},
        {component = Enums.Components.About},
    }
    table.insert(
        v1,
        {component = Enums.Components.ProfileBackground}
    )

    return getProfilePlatform.API({
        includeComponentOrdering = false,
        profileId = a1,
        profileType = Enums.ProfileTypes.User,
        components = v1,
    })
end

return GetProfilePlatform