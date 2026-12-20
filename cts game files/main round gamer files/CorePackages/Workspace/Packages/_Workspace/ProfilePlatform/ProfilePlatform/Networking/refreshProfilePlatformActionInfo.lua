-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.refreshProfilePlatformActionInfo
-- Decompile time: 1.94 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Enums = require(ProfilePlatform.Common.Enums)
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)

require(ProfilePlatform.Types.Component)

local FFlagProfilePlatformAddCurrentlyPlaying = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)
local FFlagProfilePlatformRefreshActionsRespectPolicies = require(ProfilePlatform.Flags.FFlagProfilePlatformRefreshActionsRespectPolicies)
local FFlagProfilePlatformGracefulVisibility = require(ProfilePlatform.Flags.FFlagProfilePlatformGracefulVisibility)

function GetProfilePlatform(a1, a2)
    -- Line: 16
    -- upvalues: FFlagProfilePlatformRefreshActionsRespectPolicies (val), Enums (val)
    -- upvalues: FFlagProfilePlatformAddCurrentlyPlaying (val), FFlagProfilePlatformGracefulVisibility (val)
    -- upvalues: getProfilePlatform (val)
    -- types: a1: string
    local v1 = if not FFlagProfilePlatformRefreshActionsRespectPolicies or a2 == nil then
        {isActionsV2Supported = true, component = Enums.Components.Actions}
    else
        a2
    local v2 = {{component = Enums.Components.UserProfileHeader}, v1}

    if FFlagProfilePlatformAddCurrentlyPlaying then
        table.insert(
            v2,
            {component = Enums.Components.CurrentlyPlaying}
        )
    end

    if FFlagProfilePlatformGracefulVisibility then
        table.insert(
            v2,
            {component = Enums.Components.Friends}
        )
    end

    return getProfilePlatform.API({
        includeComponentOrdering = false,
        profileId = a1,
        profileType = Enums.ProfileTypes.User,
        components = v2,
    })
end

return GetProfilePlatform