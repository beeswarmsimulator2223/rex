-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingCurrentlyWearing.NetworkingCurrentlyWearing
-- Decompile time: 0.51 ms

local networkRequests = script.networkRequests
local createGetCurrentlyWearing = require(networkRequests.createGetCurrentlyWearing)
local createGetItemDetails = require(networkRequests.createGetItemDetails)

return {
    config = function(a1) -- Line: 9; upvalues: createGetCurrentlyWearing (val), createGetItemDetails (val)
        return {
            GetCurrentlyWearing = createGetCurrentlyWearing(a1),
            GetItemDetails = createGetItemDetails(a1),
        }
    end,
}