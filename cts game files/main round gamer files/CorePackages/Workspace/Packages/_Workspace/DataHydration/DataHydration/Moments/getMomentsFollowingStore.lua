-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getMomentsFollowingStore
-- Decompile time: 1.07 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createMomentsFollowingStore = require(script.Parent.createMomentsFollowingStore)

return Signals.createComputed(function(a1) -- Line: 7; upvalues: createMomentsFollowingStore (val)
    return createMomentsFollowingStore()
end)