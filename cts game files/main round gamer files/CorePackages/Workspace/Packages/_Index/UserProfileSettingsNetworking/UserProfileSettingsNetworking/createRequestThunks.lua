-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserProfileSettingsNetworking.UserProfileSettingsNetworking.createRequestThunks
-- Decompile time: 0.64 ms

local networkRequests = script.Parent.networkRequests
local createGetUserProfileSettings = require(networkRequests.createGetUserProfileSettings)
local createSetUserProfileSettings = require(networkRequests.createSetUserProfileSettings)

return function(a1)
    -- Line: 6
    -- upvalues: createGetUserProfileSettings (val), createSetUserProfileSettings (val)
    -- types: a1: table
    return {
        GetUserProfileSettings = createGetUserProfileSettings(a1),
        SetUserProfileSettings = createSetUserProfileSettings(a1),
    }
end