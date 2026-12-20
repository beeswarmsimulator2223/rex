-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetModeratedItemsStore
-- Decompile time: 0.96 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createModeratedItemsStore = require(script.createModeratedItemsStore)

return Signals.createComputed(function() -- Line: 7; upvalues: createModeratedItemsStore (val)
    return createModeratedItemsStore()
end)