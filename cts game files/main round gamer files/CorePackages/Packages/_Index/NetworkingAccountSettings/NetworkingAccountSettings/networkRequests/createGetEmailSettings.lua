-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingAccountSettings.NetworkingAccountSettings.networkRequests.createGetEmailSettings
-- Decompile time: 0.78 ms

local Parent = script.Parent.Parent
require(Parent.Types.networkRequestsTypes)

local ACCOUNT_SETTINGS_URL = require(Parent.ACCOUNT_SETTINGS_URL)

return function(a1) -- Line: 6; upvalues: ACCOUNT_SETTINGS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetEmailSettings"},
        function(a1) -- Line: 9; upvalues: ACCOUNT_SETTINGS_URL (upval)
            return (a1(ACCOUNT_SETTINGS_URL):path("v1")):path("email")
        end
    )
end