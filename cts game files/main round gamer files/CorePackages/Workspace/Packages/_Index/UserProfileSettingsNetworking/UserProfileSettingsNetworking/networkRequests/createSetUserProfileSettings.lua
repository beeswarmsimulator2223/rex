-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserProfileSettingsNetworking.UserProfileSettingsNetworking.networkRequests.createSetUserProfileSettings
-- Decompile time: 0.93 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 12; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "SetUserProfileSettings",
        function(a1, a2) -- Line: 15; upvalues: API_URL (upval); types: a2: table
            return (((((a1(API_URL):path("user-profile-api")):path("v1")):path("user")):path("profiles")):path("settings")):body({userProfileSettings = {isInExperienceNameEnabled = a2.isInExperienceNameEnabled}})
        end
    )
end