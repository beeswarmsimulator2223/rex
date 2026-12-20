-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUserPermissions.RoduxUserPermissions.Reducers.UserPermissionsReducer
-- Decompile time: 0.83 ms

local Parent = script.Parent.Parent
local Types = Parent.Types
local isPhoneVerified = require(Parent.Reducers.isPhoneVerified)
local userSettings = require(Parent.Reducers.userSettings)
local userSettingsMetadata = require(Parent.Reducers.userSettingsMetadata)

require(Types.ReducerTypes)

local u19 = {isPhoneVerified = false, userSettings = {}, userSettingsMetadata = {}}

return function(a1)
    -- Line: 15
    -- upvalues: u19 (val), isPhoneVerified (val), userSettings (val), userSettingsMetadata (val)
    return function(a1_2, a2)
        -- Line: 16
        -- upvalues: u19 (upval), isPhoneVerified (upval), a1 (val), userSettings (upval), userSettingsMetadata (upval)
        local v1 = a1_2 or u19
        local v2 = isPhoneVerified(a1)
        local v3 = userSettings(a1)
        local v4 = userSettingsMetadata(a1)

        return {
            isPhoneVerified = v2(v1.isPhoneVerified, a2),
            userSettings = v3(v1.userSettings, a2),
            userSettingsMetadata = v4(v1.userSettingsMetadata, a2),
        }
    end
end