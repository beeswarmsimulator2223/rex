-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Networking.queueConversationDetailsFetch
-- Decompile time: 4.41 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Promise = require(Parent.Promise)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FIntAppChatReactionsRefetchDebounceMs = require(AppChat.Flags.FIntAppChatReactionsRefetchDebounceMs)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local u31 = (require(AppChat.Logger)):new(script.Name)
local getResponseBody = require(AppChat.Stores.Ingestion.getResponseBody)
local ingestConversationListPage = require(AppChat.Stores.Ingestion.ingestConversationListPage)
local searchIntroducedConversationIds = require(AppChat.Stores.searchIntroducedConversationIds)
local getUnixTimestampMillis = require(AppChat.Utils.getUnixTimestampMillis)
local u50 = {}

return function(a1)
    -- Line: 23
    -- upvalues: u50 (val), Promise (val), FIntAppChatReactionsRefetchDebounceMs (val), GetConversationStore (val)
    -- upvalues: GetFFlagIsSquadEnabled (val), AppChatNetworking (val), getResponseBody (val)
    -- upvalues: getUnixTimestampMillis (val), searchIntroducedConversationIds (val), ingestConversationListPage (val)
    -- upvalues: u31 (val)
    -- types: a1: string
    local v1 = u50[a1]

    if v1 ~= nil then
        return v1
    end

    local v2 = ((Promise.new(function(a1) -- Line: 29; upvalues: FIntAppChatReactionsRefetchDebounceMs (upval)
        task.delay(FIntAppChatReactionsRefetchDebounceMs / 1000, a1)
    end)):andThen(function()
        -- Line: 32
        -- upvalues: u50 (upval), a1 (val), GetConversationStore (upval), GetFFlagIsSquadEnabled (upval)
        -- upvalues: AppChatNetworking (upval), getResponseBody (upval), getUnixTimestampMillis (upval)
        -- upvalues: searchIntroducedConversationIds (upval), ingestConversationListPage (upval)
        u50[a1] = nil

        if GetConversationStore(false).getConversation(a1, false) == nil then
            return nil
        end

        local v1 = {check_for_group_up = GetFFlagIsSquadEnabled()}

        return (AppChatNetworking.http.GetConversations(nil, a1, v1)):andThen(function(a1_2)
            -- Line: 38
            -- upvalues: GetConversationStore (upval), a1 (upval), getResponseBody (upval)
            -- upvalues: getUnixTimestampMillis (upval), searchIntroducedConversationIds (upval)
            -- upvalues: ingestConversationListPage (upval)
            local v1 = GetConversationStore(false)
            local v2 = v1.getConversation(a1, false)

            if v2 == nil then
                return
            end

            local v3 = getResponseBody(a1_2)
            local v4 = if v3 == nil then
                nil
            else
                if v3.conversations == nil then nil else v3.conversations[1]
            local v5 = getUnixTimestampMillis
            local v6 = v5(if v4 == nil then nil else v4.updated_at) or 0
            v5 = getUnixTimestampMillis(v2.lastUpdated) or 0

            if searchIntroducedConversationIds.has(a1) and v6 <= v5 then
                return
            end

            ingestConversationListPage.ingestConversationResponses(v1, v3)
        end)
    end)):catch(function(a1_2) -- Line: 57; upvalues: u31 (upval), a1 (val)
        u31:warning("Failed to fetch conversation details for conversationId: {}, error: {}", a1, (tostring(a1_2)))
    end)
    u50[a1] = v2

    return v2
end