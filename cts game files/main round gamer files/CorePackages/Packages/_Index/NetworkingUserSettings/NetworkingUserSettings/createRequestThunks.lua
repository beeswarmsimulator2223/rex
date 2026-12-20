-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingUserSettings.NetworkingUserSettings.createRequestThunks
-- Decompile time: 0.98 ms

local Parent = script.Parent
local networkRequests = Parent.networkRequests
local createGetUserSettings = require(networkRequests.createGetUserSettings)
local createUpdateUserSettings = require(networkRequests.createUpdateUserSettings)
local createGetUserSettingsMetadata = require(networkRequests.createGetUserSettingsMetadata)

require(Parent.Types.networkRequestsTypes)

return function(a1)
    -- Line: 8
    -- upvalues: createGetUserSettings (val), createUpdateUserSettings (val), createGetUserSettingsMetadata (val)
    return {
        GetUserSettings = createGetUserSettings(a1),
        UpdateUserSettings = createUpdateUserSettings(a1),
        GetUserSettingsMetadata = createGetUserSettingsMetadata(a1),
    }
end