-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsStore
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)
local createMessageReactionsStore = require(script.createMessageReactionsStore)

return Signals.createComputed(function(a1) -- Line: 9; upvalues: createMessageReactionsStore (val)
    return createMessageReactionsStore()
end)