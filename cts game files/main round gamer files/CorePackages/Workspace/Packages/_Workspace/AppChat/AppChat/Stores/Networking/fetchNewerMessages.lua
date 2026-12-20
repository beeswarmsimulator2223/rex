-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Networking.fetchNewerMessages
-- Decompile time: 1.44 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local ingestNewerMessages = require(AppChat.Stores.Ingestion.ingestNewerMessages)
local GetConversationMessageListStore = require(AppChat.Stores.GetConversationMessageListStore)

return function(a1)
    -- Line: 26
    -- upvalues: AppChatNetworking (val), ingestNewerMessages (val), FFlagAppChatRefreshHistoryOnPush (val)
    -- upvalues: GetConversationMessageListStore (val)
    -- types: a1: string
    return (AppChatNetworking.http.GetConversationMessages(nil, a1, nil)):andThen(function(a1_2)
        -- Line: 27
        -- upvalues: ingestNewerMessages (upval), a1 (val), FFlagAppChatRefreshHistoryOnPush (upval)
        -- upvalues: GetConversationMessageListStore (upval)
        local responseBody = a1_2 and a1_2.responseBody
        local messages = responseBody and responseBody.messages or {}
        local v1 = ingestNewerMessages(a1, messages)

        if FFlagAppChatRefreshHistoryOnPush then
            GetConversationMessageListStore(false).confirmHistoryPage(a1, nil, v1, messages)
        end

        return {response = a1_2, ingestedIds = v1}
    end)
end