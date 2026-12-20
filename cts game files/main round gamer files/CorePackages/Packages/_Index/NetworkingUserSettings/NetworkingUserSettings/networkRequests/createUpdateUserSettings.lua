-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingUserSettings.NetworkingUserSettings.networkRequests.createUpdateUserSettings
-- Decompile time: 1.03 ms

local Parent = script.Parent.Parent
local API_URL = require(Parent.API_URL)

require(Parent.Types.networkRequestsTypes)

return function(a1) -- Line: 5; upvalues: API_URL (val)
    return a1.roduxNetworking.POST(
        script.Name,
        function(a1, a2) -- Line: 10; upvalues: API_URL (upval)
            return (((a1(API_URL):path("user-settings-api")):path("v1")):path("user-settings")):body(a2)
        end
    )
end