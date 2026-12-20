-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationViewModelStore
-- Decompile time: 9.32 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local GetConversationMessageListStore = require(AppChat.Stores.GetConversationMessageListStore)
local createConversationViewModelStore = require(script.createConversationViewModelStore)

return Signals.createComputed(function()
    -- Line: 13
    -- upvalues: GetConversationStore (val), GetConversationMessageStore (val), GetConversationMessageListStore (val)
    -- upvalues: createConversationViewModelStore (val)
    return createConversationViewModelStore(GetConversationStore(false), GetConversationMessageStore(false), (GetConversationMessageListStore(false)))
end)