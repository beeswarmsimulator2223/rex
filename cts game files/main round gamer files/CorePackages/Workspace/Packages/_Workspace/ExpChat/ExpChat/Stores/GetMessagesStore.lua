-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetMessagesStore
-- Decompile time: 1.13 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local createMessagesStore = require(script.createMessagesStore)
local FFlagExpChatUseChatMuteStore = require(ExpChat.Flags.FFlagExpChatUseChatMuteStore)

return Signals.createComputed(function()
    -- Line: 9
    -- upvalues: FFlagExpChatUseChatMuteStore (val), ExpChat (val), createMessagesStore (val)
    return createMessagesStore(if not FFlagExpChatUseChatMuteStore then nil else require(ExpChat.Stores.GetGlobalMutedUsersStore)(false).getMutedGlobalUserIds)
end)