-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.GamePermissions.getGamePermissionsStore
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createGamePermissionsStore = require(script.Parent.createGamePermissionsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createGamePermissionsStore (val)
    return createGamePermissionsStore()
end)