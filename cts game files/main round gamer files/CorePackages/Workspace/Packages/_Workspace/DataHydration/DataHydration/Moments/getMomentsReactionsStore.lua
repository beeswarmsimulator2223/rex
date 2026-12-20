-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getMomentsReactionsStore
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createMomentsReactionsStore = require(script.Parent.createMomentsReactionsStore)

return Signals.createComputed(function(a1) -- Line: 9; upvalues: createMomentsReactionsStore (val)
    return createMomentsReactionsStore()
end)