-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Messages.Thunks.getAllRemainingOlderMessages
-- Decompile time: 3.14 ms

local fetchNextBatch
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local RoduxNetworking = require(AppChat.Http.RoduxNetworking)
local Promise = require(Parent.Promise)
local u23 = (require(AppChat.Logger)):new(script.Name)
local getNewestWithNilPreviousMessageId = require(AppChat.Components.ChatConversation.Utils.getNewestWithNilPreviousMessageId)
local u35 = game:DefineFastInt("AppChatMessageFetchRetryDelayMs", 500)

function fetchNextBatch(a1, a2, a3, a4, a5)
    -- Line: 15
    -- upvalues: u23 (val), Promise (val), AppChatNetworking (val), RoduxNetworking (val), u35 (val)
    -- upvalues: fetchNextBatch (val), getNewestWithNilPreviousMessageId (val)
    -- types: a2: function, a3: string, a4: number, a5: number
    if a4 <= a5 then
        u23:info("Max depth reached ({}), stopping recursive message fetching", a5)
        return Promise.resolve()
    end

    local ChatAppReducer = a1:getState().ChatAppReducer

    if ChatAppReducer and ChatAppReducer.Conversations then
        local v1 = ChatAppReducer.Conversations[a3]

        if not v1 then
            u23:info("Conversation not found, stopping recursive message fetching")
            return Promise.resolve()
        end

        if v1.fetchedOldestMessage then
            u23:info("Already fetched oldest message, stopping recursive message fetching")
            return Promise.resolve()
        end

        if (AppChatNetworking.rodux.GetOlderMessages.getStatus(a1:getState(), a3))
            == RoduxNetworking.Enum.NetworkStatus.Fetching then
            u23:info("Messages are currently being fetched, waiting before trying again")
            return (Promise.delay(u35 / 1000)):andThen(function()
                -- Line: 51
                -- upvalues: fetchNextBatch (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val)
                return fetchNextBatch(a1, a2, a3, a4, a5)
            end)
        end

        local v2 = getNewestWithNilPreviousMessageId(v1.messages)
        u23:info("Fetching batch {} of older messages for conversation {}", a5, a3)

        return (a1:dispatch((a2(a3, v2, v1.nextCursor)))):andThen(function()
            -- Line: 61
            -- upvalues: u23 (upval), a5 (val), fetchNextBatch (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            u23:info("Fetched batch {}, continuing to fetch next batch", a5)
            return fetchNextBatch(a1, a2, a3, a4, a5 + 1)
        end)
    end

    u23:info("No conversations in state, stopping recursive message fetching")

    return Promise.resolve()
end

return function(a1, a2, a3)
    -- Line: 67
    -- upvalues: u23 (val), fetchNextBatch (val), Promise (val)
    -- types: a1: function, a2: string, a3: number
    u23:info("Starting to fetch all remaining older messages for conversation {}", a2)
    return function(a1_2)
        -- Line: 69
        -- upvalues: fetchNextBatch (upval), a1 (val), a2 (val), a3 (val), u23 (upval), Promise (upval)
        return (fetchNextBatch(a1_2, a1, a2, a3, 0)):catch(function(a1)
            -- Line: 70
            -- upvalues: u23 (upval), Promise (upval)
            u23:warning("Error fetching all remaining older messages: {}", a1)
            return Promise.reject(a1)
        end)
    end
end