-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseActivation.getUniverseActivationStore
-- Decompile time: 0.75 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createUniverseActivationStore = require(script.Parent.createUniverseActivationStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createUniverseActivationStore (val)
    return createUniverseActivationStore()
end)