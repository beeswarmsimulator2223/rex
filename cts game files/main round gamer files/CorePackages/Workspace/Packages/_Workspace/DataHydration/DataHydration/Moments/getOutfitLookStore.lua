-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getOutfitLookStore
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createOutfitLookStore = require(script.Parent.createOutfitLookStore)

return Signals.createComputed(function(a1) -- Line: 10; upvalues: createOutfitLookStore (val)
    return createOutfitLookStore()
end)