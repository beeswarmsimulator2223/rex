-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ServerManagement.getServerManagementStore
-- Decompile time: 0.56 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createServerManagementStore = require(script.Parent.createServerManagementStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createServerManagementStore (val)
    return createServerManagementStore()
end)