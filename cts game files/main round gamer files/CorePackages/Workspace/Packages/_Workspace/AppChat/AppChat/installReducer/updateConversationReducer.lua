-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.installReducer.updateConversationReducer
-- Decompile time: 9.58 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.Models.ConversationChannels)

local Conversation = require(AppChat.Models.Conversation)

local function set(a1, a2, a3) -- Line: 10; types: a1: table
    if a1[a2] == a3 then
        return a1
    end

    local v1 = table.clone(a1)
    v1[a2] = a3

    return v1
end

local function updateConversationMessages(a1, a2, a3) -- Line: 22; types: a3: string
    local v1 = {}

    for i, j in a1[a3]:CreateIterator() do
        if not a2[a3]:Get(i) then
            table.insert(v1, j)
        end
    end

    if #v1 > 0 then
        a2[a3] = (a2[a3]:Insert((table.unpack(v1))))
    end
end

local function updateConversationField(a1, a2, a3) -- Line: 40; types: a3: string
    if a2[a3] == nil then
        a2[a3] = a1[a3]
    end
end

return function(a1, a2)
    -- Line: 50
    -- upvalues: Conversation (val), updateConversationMessages (val)
    -- types: a1: table
    local v1, v2, v3

    if a2.conversationType == Conversation.Type.ONE_TO_ONE_CONVERSATION then
        v1 = Conversation.IdForFakeOneOnOne(a2.participants)

        if a1[v1] ~= nil and a1[v1] ~= a2 then
            v2 = a1

            if v2[v1] ~= nil then
                v3 = table.clone(v2)
                v3[v1] = nil
                a1 = v3
            else
                a1 = v2
            end
        end
    end

    local id = a2.id

    if a1[id] ~= a2 then
        local v4 = table.clone(a1)
        v4[id] = a2
        v1 = v4
    else
        v1 = a1
    end

    v2 = a1[a2.id]
    v3 = v1[a2.id]

    if v3 and v2 then
        updateConversationMessages(v2, v3, "messages")
        updateConversationMessages(v2, v3, "sendingMessages")

        if v3.previousCursor == nil then
            v3.previousCursor = v2.previousCursor
        end

        if v3.nextCursor == nil then
            v3.nextCursor = v2.nextCursor
        end

        if v3.fetchedOldestMessage == nil then
            v3.fetchedOldestMessage = v2.fetchedOldestMessage
        end
    end

    return v1
end