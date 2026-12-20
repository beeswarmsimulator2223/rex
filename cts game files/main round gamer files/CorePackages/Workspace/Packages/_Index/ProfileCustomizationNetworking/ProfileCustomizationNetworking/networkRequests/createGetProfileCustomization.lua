-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileCustomizationNetworking.ProfileCustomizationNetworking.networkRequests.createGetProfileCustomization
-- Decompile time: 0.66 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 15; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "GetProfileCustomization",
        function(a1, a2) -- Line: 18; upvalues: API_URL (upval); types: a2: table
            local v1 = {profileEntities = {a2.profileEntity}}
            return (((((a1(API_URL):path("profile-platform-api")):path("v1")):path("profiles")):path("customization")):path("get")):body(v1)
        end
    )
end