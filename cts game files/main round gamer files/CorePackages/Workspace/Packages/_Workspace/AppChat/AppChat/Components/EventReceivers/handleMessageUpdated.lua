-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.handleMessageUpdated
-- Decompile time: 1.59 ms

local AppChat = script:FindFirstAncestor("AppChat")
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)
local queueConversationDetailsFetch = require(AppChat.Stores.Networking.queueConversationDetailsFetch)
local queueMessageReactionsFetch = require(AppChat.Stores.GetMessageReactionsStore.queueMessageReactionsFetch)

require(script.Parent.CommunicationChannelsTypes)

return function(a1)
    -- Line: 13
    -- upvalues: GetConversationStore (val), queueConversationDetailsFetch (val), GetMessageReactionsStore (val)
    -- upvalues: queueMessageReactionsFetch (val)
    if not table.find(a1.Updated, "Reactions") then
        return
    end

    if GetConversationStore(false).getConversation(a1.ChannelId, false) ~= nil then
        queueConversationDetailsFetch(a1.ChannelId)
    end

    if GetMessageReactionsStore(false).hasMessageReactions(a1.MessageId) then
        queueMessageReactionsFetch(a1.ChannelId, a1.MessageId)
    end
end