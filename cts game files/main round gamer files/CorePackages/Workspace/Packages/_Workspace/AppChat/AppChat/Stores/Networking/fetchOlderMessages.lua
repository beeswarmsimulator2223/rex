-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Networking.fetchOlderMessages
-- Decompile time: 5.08 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Promise = require(Parent.Promise)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local GetConversationMessageListStore = require(AppChat.Stores.GetConversationMessageListStore)
local ingestOlderMessages = require(AppChat.Stores.Ingestion.ingestOlderMessages)

return function(a1)
    -- Line: 28
    -- upvalues: GetConversationMessageListStore (val), Promise (val), AppChatNetworking (val)
    -- upvalues: ingestOlderMessages (val), FFlagAppChatRefreshHistoryOnPush (val)
    -- types: a1: string
    local nextPageCursor
    local u3 = GetConversationMessageListStore(false)
    local v1 = u3.getMetadata(a1, false)

    if not v1 then
        if not v1 then
            nextPageCursor = nil
        else
            nextPageCursor = v1.nextPageCursor

            if not nextPageCursor then
                nextPageCursor = nil
            end
        end

        u3.setLoading(a1, true)

        return ((AppChatNetworking.http.GetConversationMessages(nil, a1, nextPageCursor)):andThen(function(a1_2)
            -- Line: 40
            -- upvalues: ingestOlderMessages (upval), a1 (val), FFlagAppChatRefreshHistoryOnPush (upval), u3 (val)
            -- upvalues: nextPageCursor (val)
            local responseBody = a1_2 and a1_2.responseBody
            local messages = responseBody and responseBody.messages or {}
            local next_cursor = if not responseBody then nil else responseBody.next_cursor
            local v1 = ingestOlderMessages(a1, messages, next_cursor)

            if FFlagAppChatRefreshHistoryOnPush then
                u3.confirmHistoryPage(a1, nextPageCursor, v1, messages)
            end

            return {response = a1_2, ingestedIds = v1}
        end)):catch(function(a1_2) -- Line: 52; upvalues: u3 (val), a1 (val), Promise (upval)
            u3.setLoading(a1, false)
            return Promise.reject(a1_2)
        end)
    end

    if not v1.isLoading and not v1.fetchedOldest then
        if not v1 then
            nextPageCursor = nil
        else
            nextPageCursor = v1.nextPageCursor

            if not nextPageCursor then
                nextPageCursor = nil
            end
        end

        u3.setLoading(a1, true)

        return ((AppChatNetworking.http.GetConversationMessages(nil, a1, nextPageCursor)):andThen(function(a1_2)
            -- Line: 40
            -- upvalues: ingestOlderMessages (upval), a1 (val), FFlagAppChatRefreshHistoryOnPush (upval), u3 (val)
            -- upvalues: nextPageCursor (val)
            local responseBody = a1_2 and a1_2.responseBody
            local messages = responseBody and responseBody.messages or {}
            local next_cursor = if not responseBody then nil else responseBody.next_cursor
            local v1 = ingestOlderMessages(a1, messages, next_cursor)

            if FFlagAppChatRefreshHistoryOnPush then
                u3.confirmHistoryPage(a1, nextPageCursor, v1, messages)
            end

            return {response = a1_2, ingestedIds = v1}
        end)):catch(function(a1_2) -- Line: 52; upvalues: u3 (val), a1 (val), Promise (upval)
            u3.setLoading(a1, false)
            return Promise.reject(a1_2)
        end)
    end

    return Promise.resolve({ingestedIds = {}})
end