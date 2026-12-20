-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingAccountInformation.NetworkingAccountInformation.networkRequests.createGetPhoneInformation
-- Decompile time: 0.71 ms

local Parent = script.Parent.Parent
require(Parent.Types.networkRequestsTypes)

local ACCOUNT_INFORMATION_URL = require(Parent.ACCOUNT_INFORMATION_URL)

return function(a1) -- Line: 7; upvalues: ACCOUNT_INFORMATION_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetPhoneInformation"},
        function(a1) -- Line: 10; upvalues: ACCOUNT_INFORMATION_URL (upval)
            return (a1(ACCOUNT_INFORMATION_URL):path("v1")):path("phone")
        end
    )
end