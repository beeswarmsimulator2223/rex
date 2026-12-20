-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileCustomizationNetworking.ProfileCustomizationNetworking.createRequestThunks
-- Decompile time: 0.57 ms

local networkRequests = script.Parent.networkRequests
local createUpdateProfileCustomization = require(networkRequests.createUpdateProfileCustomization)
local createGetProfileCustomization = require(networkRequests.createGetProfileCustomization)

return function(a1)
    -- Line: 6
    -- upvalues: createUpdateProfileCustomization (val), createGetProfileCustomization (val)
    -- types: a1: table
    return {
        UpdateProfileCustomization = createUpdateProfileCustomization(a1),
        GetProfileCustomization = createGetProfileCustomization(a1),
    }
end