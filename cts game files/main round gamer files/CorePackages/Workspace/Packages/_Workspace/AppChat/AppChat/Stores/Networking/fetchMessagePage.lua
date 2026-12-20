-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Networking.fetchMessagePage
-- Decompile time: 1.58 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local ingestMessagePage = require(AppChat.Stores.Ingestion.ingestMessagePage)
local GetConversationMessageListStore = if not FFlagAppChatRefreshHistoryOnPush then
    nil
else
    require(AppChat.Stores.GetConversationMessageListStore)

return function(a1, a2)
    -- Line: 24
    -- upvalues: AppChatNetworking (val), ingestMessagePage (val), FFlagAppChatRefreshHistoryOnPush (val)
    -- upvalues: GetConversationMessageListStore (val)
    -- types: a1: string, a2: string?
    return (AppChatNetworking.http.GetConversationMessages(nil, a1, a2)):andThen(function(a1_2)
        -- Line: 25
        -- upvalues: ingestMessagePage (upval), a1 (val), FFlagAppChatRefreshHistoryOnPush (upval)
        -- upvalues: GetConversationMessageListStore (upval), a2 (val)
        local responseBody = a1_2 and a1_2.responseBody
        local messages = responseBody and responseBody.messages or {}
        local v1 = ingestMessagePage(a1, messages)

        if FFlagAppChatRefreshHistoryOnPush then
            GetConversationMessageListStore(false).confirmHistoryPage(a1, a2, v1, messages)
        end

        return {response = a1_2, ingestedIds = v1}
    end)
end