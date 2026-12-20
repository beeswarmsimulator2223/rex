-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.paginateForNewerMessages
-- Decompile time: 8.05 ms

local fetchOlderMessages
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local u19 = require(AppChat.Logger):new("AppChat.paginateForNewerMessages")

require(AppChat.Models.ConversationChannels)

local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)
local u33 = game:DefineFastInt("AppChatNewMessageFetchMaxDepth", 10)

local function isMessageAlreadyInConversation(a1, a2) -- Line: 20; types: a2: string
    return a1.messages:Get(a2) ~= nil
end

function fetchOlderMessages(a1, a2, a3)
    -- Line: 25
    -- upvalues: FFlagAppChatEnableReactions (val), GetMessageReactionsStore (val), u33 (val), u19 (val)
    -- upvalues: AppChatNetworking (val), fetchOlderMessages (val)
    -- types: a3: number
    return function(a1_2)
        -- Line: 32
        -- upvalues: FFlagAppChatEnableReactions (upval), a2 (val), GetMessageReactionsStore (upval), a3 (val)
        -- upvalues: u33 (upval), u19 (upval), a1 (val), AppChatNetworking (upval), fetchOlderMessages (upval)
        if FFlagAppChatEnableReactions and a2.responseBody then
            GetMessageReactionsStore(false).ingestMessageReactions(a2.responseBody.messages)
        end

        if u33 <= a3 then
            u19:warning("Reached max depth {} of fetching new messages", u33)
            return
        end

        local responseBody = a2.responseBody

        if not responseBody then
            return
        end

        local messages = responseBody.messages
        local id = messages and #messages > 0 and messages[#messages].id or nil

        if id == nil then
            u19:warning("No messages in response")
            return
        end

        assert(id, "FFlagLuauTinyControlFlowAnalysis")

        local next_cursor = responseBody.next_cursor
            and not (responseBody.next_cursor == "") and responseBody.next_cursor
            or nil

        if next_cursor == nil then
            u19:debug("No more messages to fetch")
            return
        end

        if a1.messages:Get(id) ~= nil then
            u19:debug("Last message already in conversation, we've caught up")
            return
        end

        u19:trace("Fetching for the next page of messages using cursor: {}", next_cursor)

        return ((a1_2:dispatch((AppChatNetworking.rodux.GetOlderMessages.API(a1.id, next_cursor)))):andThen(function(a1_3)
            -- Line: 72
            -- upvalues: a1_2 (val), fetchOlderMessages (upval), a1 (upval), a3 (upval)
            return a1_2:dispatch((fetchOlderMessages(a1, a1_3, a3 + 1)))
        end)):catch(function(a1) -- Line: 75; upvalues: u19 (upval)
            u19:warning("AppChatNetworking failure in fetchOlderMessages of refreshing new messages: {}", a1)
        end)
    end
end

return function(a1)
    -- Line: 81
    -- upvalues: u19 (val), AppChatNetworking (val), FFlagAppChatEnableReactions (val), GetMessageReactionsStore (val)
    -- upvalues: u33 (val), fetchOlderMessages (val)
    return function(a1_2)
        -- Line: 82
        -- upvalues: u19 (upval), a1 (val), AppChatNetworking (upval), FFlagAppChatEnableReactions (upval)
        -- upvalues: GetMessageReactionsStore (upval), u33 (upval), fetchOlderMessages (upval)
        u19:info("Starting to fetch newest messages for conversation: {}", a1.id)
        return ((a1_2:dispatch((AppChatNetworking.rodux.GetOlderMessages.API(a1.id, nil)))):andThen(function(a1_3)
            -- Line: 88
            -- upvalues: a1_2 (val), a1 (upval), FFlagAppChatEnableReactions (upval), GetMessageReactionsStore (upval)
            -- upvalues: u33 (upval), u19 (upval), AppChatNetworking (upval), fetchOlderMessages (upval)
            local u2 = a1
            local u3 = 0

            return a1_2:dispatch(function(a1)
                -- Line: 32
                -- upvalues: FFlagAppChatEnableReactions (upval), a1_3 (val), GetMessageReactionsStore (upval), u3 (val)
                -- upvalues: u33 (upval), u19 (upval), u2 (val), AppChatNetworking (upval), fetchOlderMessages (upval)
                if FFlagAppChatEnableReactions and a1_3.responseBody then
                    GetMessageReactionsStore(false).ingestMessageReactions(a1_3.responseBody.messages)
                end

                if u33 <= u3 then
                    u19:warning("Reached max depth {} of fetching new messages", u33)
                    return
                end

                local responseBody = a1_3.responseBody

                if not responseBody then
                    return
                end

                local messages = responseBody.messages
                local id = messages and #messages > 0 and messages[#messages].id or nil

                if id == nil then
                    u19:warning("No messages in response")
                    return
                end

                assert(id, "FFlagLuauTinyControlFlowAnalysis")

                local next_cursor = responseBody.next_cursor
                    and not (responseBody.next_cursor == "") and responseBody.next_cursor
                    or nil

                if next_cursor == nil then
                    u19:debug("No more messages to fetch")
                    return
                end

                if u2.messages:Get(id) ~= nil then
                    u19:debug("Last message already in conversation, we've caught up")
                    return
                end

                u19:trace("Fetching for the next page of messages using cursor: {}", next_cursor)

                return ((a1:dispatch((AppChatNetworking.rodux.GetOlderMessages.API(u2.id, next_cursor)))):andThen(function(a1_2)
                    -- Line: 72
                    -- upvalues: a1 (val), fetchOlderMessages (upval), u2 (upval), u3 (upval)
                    return a1:dispatch((fetchOlderMessages(u2, a1_2, u3 + 1)))
                end)):catch(function(a1) -- Line: 75; upvalues: u19 (upval)
                    u19:warning("AppChatNetworking failure in fetchOlderMessages of refreshing new messages: {}", a1)
                end)
            end)
        end)):catch(function(a1) -- Line: 91; upvalues: u19 (upval)
            u19:warning("AppChatNetworking failure in refreshing first batch of new messages: {}", a1)
        end)
    end
end