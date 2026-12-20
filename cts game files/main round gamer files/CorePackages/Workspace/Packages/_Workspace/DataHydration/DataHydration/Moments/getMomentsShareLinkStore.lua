-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getMomentsShareLinkStore
-- Decompile time: 1.13 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createMomentsShareLinkStore = require(script.Parent.createMomentsShareLinkStore)

return Signals.createComputed(function(a1) -- Line: 9; upvalues: createMomentsShareLinkStore (val)
    return createMomentsShareLinkStore()
end)