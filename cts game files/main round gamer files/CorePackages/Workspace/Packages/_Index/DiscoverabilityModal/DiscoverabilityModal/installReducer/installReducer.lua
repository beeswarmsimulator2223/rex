-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.installReducer.installReducer
-- Decompile time: 1.03 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local Rodux = dependencies.Rodux
local RoduxNetworking = dependencies.RoduxNetworking
local RoduxUserPermissions = dependencies.RoduxUserPermissions

return function() -- Line: 8; upvalues: Rodux (val), RoduxUserPermissions (val), RoduxNetworking (val)
    return Rodux.combineReducers({
        UserPermissions = RoduxUserPermissions.installReducer(),
        NetworkStatus = RoduxNetworking.installReducer(),
    })
end