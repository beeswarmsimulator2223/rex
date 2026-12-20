-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserProfileSettingsNetworking.UserProfileSettingsNetworking.networkRequests.createGetUserProfileSettings
-- Decompile time: 0.68 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 8; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.GET(
        "GetUserProfileSettings",
        function(a1) -- Line: 11; upvalues: API_URL (upval)
            return ((((a1(API_URL):path("user-profile-api")):path("v1")):path("user")):path("profiles")):path("settings")
        end
    )
end