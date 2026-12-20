-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.installReducer.installReducer
-- Decompile time: 0.54 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local Rodux = dependencies.Rodux
local RoduxNetworking = dependencies.RoduxNetworking
local RoduxAliases = dependencies.RoduxAliases

return function() -- Line: 8; upvalues: Rodux (val), RoduxAliases (val), RoduxNetworking (val)
    return Rodux.combineReducers({
        Aliases = RoduxAliases.installReducer(),
        NetworkStatus = RoduxNetworking.installReducer(),
    })
end