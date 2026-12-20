-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Ingestion.ingestBatch
-- Decompile time: 1.95 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.MessageData.Types)

local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local GetConversationMessageListStore = require(AppChat.Stores.GetConversationMessageListStore)
local IngestOperation = require(script.Parent.IngestOperation)

return function(a1, a2, a3, a4)
    -- Line: 31
    -- upvalues: GetConversationMessageStore (val), GetConversationMessageListStore (val), IngestOperation (val)
    -- types: a1: string, a2: table, a4: string?
    local v1 = GetConversationMessageStore(false)
    local v2 = GetConversationMessageListStore(false)
    local v3 = {}
    local v4 = {}

    for i, j in a2 do
        if j and j.id then
            v3[j.id] = j
            table.insert(v4, j.id)
        end
    end

    if next(v3) ~= nil then
        v1.upsertMessages(v3)
    end

    if a3 == IngestOperation.AppendAndAdvanceCursor then
        v2.receivePage(a1, v4, a4)
        return v4
    end

    if a3 ~= IngestOperation.Append then
        if #v4 > 0 then
            v2.prependMessages(a1, v4)
        end

        return v4
    end

    if not (#v4 > 0) then
        return v4
    end

    v2.appendMessages(a1, v4)

    return v4
end