-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore
-- Decompile time: 0.99 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createMomentsStore = require(script.createMomentsStore)

return Signals.createComputed(function(a1) -- Line: 7; upvalues: createMomentsStore (val)
    return createMomentsStore()
end)