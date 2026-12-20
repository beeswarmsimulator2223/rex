-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsStore.queueMessageReactionsFetch
-- Decompile time: 2.33 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Promise = require(Parent.Promise)
local FIntAppChatReactionsRefetchDebounceMs = require(AppChat.Flags.FIntAppChatReactionsRefetchDebounceMs)
local fetchMessageReactions = require(script.Parent.fetchMessageReactions)
local u18 = {}

local function fetchBatch(a1, a2)
    -- Line: 24
    -- upvalues: u18 (val), fetchMessageReactions (val), Promise (val)
    -- types: a1: string, a2: table
    local v1
    u18[a1] = nil
    local v2 = {}
    local v3 = #a2

    for i = 1, v3, 20 do
        v1 = math.min(i + 20 - 1, #a2)
        table.insert(
            v2,
            (fetchMessageReactions(
                a1,
                (table.move(
                    a2,
                    i,
                    v1,
                    1,
                    {}
                ))
            ))
        )
    end

    return Promise.all(v2)
end

return function(a1, a2)
    -- Line: 39
    -- upvalues: u18 (val), Promise (val), FIntAppChatReactionsRefetchDebounceMs (val), fetchBatch (val)
    -- types: a1: string, a2: string
    local v1 = u18[a1]

    if v1 == nil then
        local u4 = {}
        local v2 = {
            messageIds = u4,
            promise = (Promise.new(function(a1) -- Line: 45; upvalues: FIntAppChatReactionsRefetchDebounceMs (upval)
                task.delay(FIntAppChatReactionsRefetchDebounceMs / 1000, a1)
            end)):andThen(function() -- Line: 47; upvalues: fetchBatch (upval), a1 (val), u4 (val)
                return fetchBatch(a1, u4)
            end),
        }
        u18[a1] = v2
        v1 = v2
    end

    if not table.find(v1.messageIds, a2) then
        table.insert(v1.messageIds, a2)
    end

    return v1.promise
end