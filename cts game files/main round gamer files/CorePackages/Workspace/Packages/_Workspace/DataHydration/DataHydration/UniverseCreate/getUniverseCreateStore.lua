-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseCreate.getUniverseCreateStore
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createUniverseCreateStore = require(script.Parent.createUniverseCreateStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createUniverseCreateStore (val)
    return createUniverseCreateStore()
end)