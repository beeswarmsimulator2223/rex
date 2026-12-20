-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetReactionsStore
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createReactionsStore = require(script.createReactionsStore)

return Signals.createComputed(function() -- Line: 7; upvalues: createReactionsStore (val)
    return createReactionsStore()
end)