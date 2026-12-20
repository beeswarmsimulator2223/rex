-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getMomentsStore
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createMomentsStore = require(script.Parent.createMomentsStore)

return Signals.createComputed(function(a1) -- Line: 8; upvalues: createMomentsStore (val)
    return createMomentsStore()
end)