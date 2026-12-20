-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUserPermissions.RoduxUserPermissions
-- Decompile time: 1.38 ms

local Parent = script.Parent
local Dash = require(Parent.Dash)
local RoduxNetworking = require(Parent.RoduxNetworking)
local NetworkingUserSettings = require(Parent.NetworkingUserSettings)
local NetworkingAccountInformation = require(Parent.NetworkingAccountInformation)
local UserPermissionsReducer = require(script.Reducers.UserPermissionsReducer)

return {
    config = function(a1)
        -- Line: 9
        -- upvalues: Dash (val), NetworkingUserSettings (val), RoduxNetworking (val), NetworkingAccountInformation (val)
        -- upvalues: UserPermissionsReducer (val)
        local u20 = Dash.join(
            a1,
            {
                networkingUserSettings = NetworkingUserSettings.config({roduxNetworking = RoduxNetworking.mock()}),
                networkingAccountInformation = NetworkingAccountInformation.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        return {
            installReducer = function() -- Line: 20; upvalues: UserPermissionsReducer (upval), u20 (ref)
                return UserPermissionsReducer(u20)
            end,
        }
    end,
}