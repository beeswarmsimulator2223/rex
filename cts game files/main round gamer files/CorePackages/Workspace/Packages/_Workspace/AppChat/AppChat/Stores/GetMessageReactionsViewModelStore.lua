-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsViewModelStore
-- Decompile time: 0.86 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)
local createMessageReactionsViewModelStore = require(script.createMessageReactionsViewModelStore)

return Signals.createComputed(function()
    -- Line: 12
    -- upvalues: createMessageReactionsViewModelStore (val), GetMessageReactionsStore (val)
    return createMessageReactionsViewModelStore(GetMessageReactionsStore(false))
end)