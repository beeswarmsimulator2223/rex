-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingAccountSettings.NetworkingAccountSettings.createRequestThunks
-- Decompile time: 0.74 ms

local Parent = script.Parent
local networkRequests = Parent.networkRequests
local createGetEmailSettings = require(networkRequests.createGetEmailSettings)

require(Parent.Types.networkRequestsTypes)

return function(a1) -- Line: 6; upvalues: createGetEmailSettings (val)
    return {GetEmailSettings = createGetEmailSettings(a1)}
end