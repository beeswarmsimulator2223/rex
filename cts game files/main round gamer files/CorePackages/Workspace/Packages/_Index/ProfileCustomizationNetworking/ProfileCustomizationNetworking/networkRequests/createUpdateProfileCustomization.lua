-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileCustomizationNetworking.ProfileCustomizationNetworking.networkRequests.createUpdateProfileCustomization
-- Decompile time: 1.00 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 30; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "UpdateProfileCustomization",
        function(a1, a2) -- Line: 33; upvalues: API_URL (upval); types: a2: table
            local v1 = {
                profileCustomization = {
                    profileEntity = a2.profileEntity,
                    pinnedComponents = a2.pinnedComponents,
                    customizedComponents = a2.customizedComponents,
                },
            }
            return (((((a1(API_URL):path("profile-platform-api")):path("v1")):path("profiles")):path("customization")):path("update")):body(v1)
        end
    )
end