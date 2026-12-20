-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getMomentsTrendingStore
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createMomentsTrendingStore = require(script.Parent.createMomentsTrendingStore)

return Signals.createComputed(function(a1) -- Line: 8; upvalues: createMomentsTrendingStore (val)
    return createMomentsTrendingStore()
end)