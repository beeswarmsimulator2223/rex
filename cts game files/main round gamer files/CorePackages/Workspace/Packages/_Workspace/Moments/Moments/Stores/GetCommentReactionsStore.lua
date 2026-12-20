-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetCommentReactionsStore
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createCommentReactionsStore = require(script.createCommentReactionsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createCommentReactionsStore (val)
    return createCommentReactionsStore()
end)