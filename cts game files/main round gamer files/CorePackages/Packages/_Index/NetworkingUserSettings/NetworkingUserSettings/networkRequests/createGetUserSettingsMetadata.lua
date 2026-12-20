-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingUserSettings.NetworkingUserSettings.networkRequests.createGetUserSettingsMetadata
-- Decompile time: 1.02 ms

local Parent = script.Parent.Parent
local API_URL = require(Parent.API_URL)

require(Parent.Types.networkRequestsTypes)

return function(a1) -- Line: 5; upvalues: API_URL (val)
    return a1.roduxNetworking.GET(
        script.Name,
        function(a1) -- Line: 8; upvalues: API_URL (upval)
            return (((a1(API_URL):path("user-settings-api")):path("v1")):path("user-settings")):path("metadata")
        end
    )
end