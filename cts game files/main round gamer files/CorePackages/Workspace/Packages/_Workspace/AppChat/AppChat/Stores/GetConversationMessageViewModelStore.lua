-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationMessageViewModelStore
-- Decompile time: 0.59 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local GetConversationMessageListStore = require(AppChat.Stores.GetConversationMessageListStore)
local createConversationMessageViewModelStore = require(script.createConversationMessageViewModelStore)

return Signals.createComputed(function()
    -- Line: 13
    -- upvalues: GetConversationMessageStore (val), GetConversationMessageListStore (val)
    -- upvalues: createConversationMessageViewModelStore (val)
    return createConversationMessageViewModelStore(GetConversationMessageStore(false), (GetConversationMessageListStore(false)))
end)