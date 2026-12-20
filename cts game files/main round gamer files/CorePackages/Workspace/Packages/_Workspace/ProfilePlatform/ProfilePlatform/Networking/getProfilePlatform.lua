-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.getProfilePlatform
-- Decompile time: 1.41 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local myRoduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)
local Parent = ProfilePlatform.Parent
local Http = require(Parent.Http)

require(ProfilePlatform.Common.Enums)

local FFlagProfilePlatformEnableLazyLoadingComponents = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableLazyLoadingComponents)
require(Parent.SocialCommon)
require(ProfilePlatform.Types.Component)

return myRoduxNetworking.POST(
    "GetProfile",
    function(a1, a2)
        -- Line: 27
        -- upvalues: Http (val), FFlagProfilePlatformEnableLazyLoadingComponents (val)
        -- types: a2: table
        return (((a1(Http.Url.APIS_URL .. "profile-platform-api"):path("v1")):path("profiles")):path("get")):body({
            profileType = a2.profileType,
            profileId = a2.profileId,
            components = a2.components,
            includeComponentOrdering = a2.includeComponentOrdering,
            onlyEssentialComponents = if not FFlagProfilePlatformEnableLazyLoadingComponents then nil else a2.onlyEssentialComponents,
        })
    end
)