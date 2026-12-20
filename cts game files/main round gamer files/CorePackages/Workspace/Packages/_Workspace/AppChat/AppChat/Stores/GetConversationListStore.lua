-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationListStore
-- Decompile time: 1.20 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetConversationViewModelStore = require(AppChat.Stores.GetConversationViewModelStore)
local createConversationListStore = require(script.createConversationListStore)

return Signals.createComputed(function()
    -- Line: 14
    -- upvalues: createConversationListStore (val), GetConversationStore (val), GetConversationViewModelStore (val)
    return createConversationListStore(GetConversationStore(false), GetConversationViewModelStore(false))
end)