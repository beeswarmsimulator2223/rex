-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseSearch.getUniverseSearchStore
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createUniverseSearchStore = require(script.Parent.createUniverseSearchStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createUniverseSearchStore (val)
    return createUniverseSearchStore()
end)