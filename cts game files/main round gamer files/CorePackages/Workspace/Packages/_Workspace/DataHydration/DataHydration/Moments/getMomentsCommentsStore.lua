-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getMomentsCommentsStore
-- Decompile time: 0.66 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createMomentsCommentsStore = require(script.Parent.createMomentsCommentsStore)

return Signals.createComputed(function(a1) -- Line: 9; upvalues: createMomentsCommentsStore (val)
    return createMomentsCommentsStore()
end)