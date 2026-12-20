-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Networking.fetchConversationDetailsToSignals
-- Decompile time: 1.67 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local getResponseBody = require(AppChat.Stores.Ingestion.getResponseBody)
local ingestConversationListPage = require(AppChat.Stores.Ingestion.ingestConversationListPage)

return function(a1)
    -- Line: 22
    -- upvalues: AppChatNetworking (val), GetConversationStore (val), getResponseBody (val)
    -- upvalues: ingestConversationListPage (val)
    -- types: a1: string
    return (AppChatNetworking.http.GetConversations(nil, a1)):andThen(function(a1)
        -- Line: 26
        -- upvalues: GetConversationStore (upval), getResponseBody (upval), ingestConversationListPage (upval)
        local v1 = GetConversationStore(false)
        local v2 = getResponseBody(a1)

        ingestConversationListPage.ingestConversationResponses(v1, v2)

        return a1
    end)
end