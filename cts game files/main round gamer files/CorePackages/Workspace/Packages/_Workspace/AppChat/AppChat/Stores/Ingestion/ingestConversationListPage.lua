-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Ingestion.ingestConversationListPage
-- Decompile time: 9.48 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.AppChatNetworking)

local Cryo = require(Parent.Cryo)
local SignalsExperimental = require(Parent.SignalsExperimental)
local ConversationChannels = require(AppChat.Models.ConversationChannels)

require(AppChat.Stores.GetConversationStore)

local getResponseBody = require(script.Parent.getResponseBody)
local buildValidMessages = require(script.Parent.buildValidMessages)
local ingestBatch = require(script.Parent.ingestBatch)
local IngestOperation = require(script.Parent.IngestOperation)
local FFlagAppChatIngestConversationMessages = require(AppChat.Flags.FFlagAppChatIngestConversationMessages)
local searchIntroducedConversationIds = require(AppChat.Stores.searchIntroducedConversationIds)
local FFlagAppChatAnyServerSideConversationSearch = require(AppChat.Flags.FFlagAppChatAnyServerSideConversationSearch)

local function isInitialCursor(a1) -- Line: 25; types: a1: string?
    local v1 = true

    if a1 ~= nil then
        v1 = a1 == ""
    end

    return v1
end

local function upsertConversationResponse(a1, a2)
    -- Line: 29
    -- upvalues: ConversationChannels (val), FFlagAppChatAnyServerSideConversationSearch (val)
    -- upvalues: SignalsExperimental (val), searchIntroducedConversationIds (val)
    -- upvalues: FFlagAppChatIngestConversationMessages (val), buildValidMessages (val), ingestBatch (val)
    -- upvalues: IngestOperation (val)
    if a2 ~= nil and a2.status ~= "failed" then
        if a2.source == ConversationChannels.Source.Channels
            and a2.type == ConversationChannels.Type.OneToOne
            and a2.participant_user_ids ~= nil then
            a1.removeConversation(ConversationChannels.getFriendConversationId(a2.participant_user_ids))
        end

        local u22 = ConversationChannels.fromChannelsApi(a2)

        if not FFlagAppChatAnyServerSideConversationSearch then
            a1.upsertConversation(u22)
        else
            SignalsExperimental.batch(function()
                -- Line: 53
                -- upvalues: a1 (val), u22 (val), searchIntroducedConversationIds (upval)
                a1.upsertConversation(u22)
                searchIntroducedConversationIds.remove(u22.id)
            end)
        end

        if FFlagAppChatIngestConversationMessages then
            local v1 = buildValidMessages(
                u22.id,
                a2.messages or {}
            )

            if #v1 > 0 then
                ingestBatch(u22.id, v1, IngestOperation.Prepend)
            end
        end
    end
end

return {
    beginFetch = function(a1, a2) -- Line: 92; upvalues: Cryo (val); types: a2: string?
        local setListStatus = a1.setListStatus
        local v1 = {isFetchingConversations = true}
        local v2 = true

        if a2 ~= nil then
            v2 = a2 == ""
        end

        v1.isFetchingNextPage = not v2
        v1.error = Cryo.None

        setListStatus(v1)
    end,
    ingestSuccess = function(a1, a2, a3)
        -- Line: 100
        -- upvalues: getResponseBody (val), upsertConversationResponse (val), Cryo (val)
        -- types: a2: string?
        local v1 = getResponseBody(a3)
        local next_cursor = if v1 == nil then nil else v1.next_cursor
        local v2 = if v1 == nil then
            0
        else
            if v1.conversations == nil then 0 else #v1.conversations
        local v3 = true

        if next_cursor ~= nil then
            v3 = next_cursor == ""
        end

        local v4 = a1.getListStatus(false)

        if v1 ~= nil and v1.conversations ~= nil then
            for i, j in v1.conversations do
                upsertConversationResponse(a1, j)
            end
        end

        local setListStatus = a1.setListStatus
        local v5 = {isFetchingConversations = false, isFetchingNextPage = false}
        local v6 = true

        if a2 ~= nil then
            v6 = a2 == ""
        end

        v5.hasFetchedInitialPage = if not v6 then v4.hasFetchedInitialPage else true
        v5.oldestConversationIsFetched = v3
        v5.isExhausted = v3
        v5.nextCursor = if not v3 then next_cursor else Cryo.None
        v5.error = Cryo.None

        setListStatus(v5)

        return {cursor = a2, nextCursor = next_cursor, conversationCount = v2, responseBody = v1}
    end,
    ingestFailure = function(a1, a2) -- Line: 132
        a1.setListStatus({isFetchingConversations = false, isFetchingNextPage = false, error = a2})
    end,
    ingestConversationResponses = function(a1, a2) -- Line: 79; upvalues: upsertConversationResponse (val)
        if a2 ~= nil and a2.conversations ~= nil then
            for i, j in a2.conversations do
                upsertConversationResponse(a1, j)
            end
        end
    end,
    ingestConversationDetails = upsertConversationResponse,
}