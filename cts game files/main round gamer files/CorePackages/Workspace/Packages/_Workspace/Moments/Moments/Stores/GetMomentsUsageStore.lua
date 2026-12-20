-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsUsageStore
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createMomentsUsageStore = require(script.createMomentsUsageStore)

return Signals.createComputed(function(a1) -- Line: 11; upvalues: createMomentsUsageStore (val)
    return createMomentsUsageStore()
end)