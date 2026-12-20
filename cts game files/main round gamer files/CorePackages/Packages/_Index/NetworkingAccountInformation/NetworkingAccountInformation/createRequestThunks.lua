-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingAccountInformation.NetworkingAccountInformation.createRequestThunks
-- Decompile time: 0.42 ms

local Parent = script.Parent
local networkRequests = Parent.networkRequests
local createGetPhoneInformation = require(networkRequests.createGetPhoneInformation)

require(Parent.Types.networkRequestsTypes)

return function(a1) -- Line: 6; upvalues: createGetPhoneInformation (val)
    return {GetPhoneInformation = createGetPhoneInformation(a1)}
end