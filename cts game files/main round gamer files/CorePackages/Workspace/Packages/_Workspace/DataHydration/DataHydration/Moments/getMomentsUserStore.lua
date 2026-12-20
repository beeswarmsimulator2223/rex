-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getMomentsUserStore
-- Decompile time: 0.66 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createMomentsUserStore = require(script.Parent.createMomentsUserStore)

return Signals.createComputed(function(a1) -- Line: 8; upvalues: createMomentsUserStore (val)
    return createMomentsUserStore()
end)