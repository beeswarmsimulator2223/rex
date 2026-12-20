-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.preparePushHistoryRefresh
-- Decompile time: 21.60 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Promise = require(Parent.Promise)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local GetConversationMessageListStore = require(AppChat.Stores.GetConversationMessageListStore)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local MessageStatus = require(AppChat.MessageData.Enums).MessageStatus
local ReconciledPushHistory = require(AppChat.Conversations.Actions.ReconciledPushHistory)
local u45 = (require(AppChat.Logger)):new(script.Name)

return function(a1)
    -- Line: 19
    -- upvalues: ConversationRoduxSeed (val), GetConversationMessageListStore (val), GetConversationMessageStore (val)
    -- upvalues: MessageStatus (val), Promise (val), AppChatNetworking (val), FFlagAppChatEnableReactions (val)
    -- upvalues: ReconciledPushHistory (val), u45 (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 20
        -- upvalues: a1 (val), ConversationRoduxSeed (upval), GetConversationMessageListStore (upval)
        -- upvalues: GetConversationMessageStore (upval), MessageStatus (upval), Promise (upval)
        -- upvalues: AppChatNetworking (upval), FFlagAppChatEnableReactions (upval), ReconciledPushHistory (upval)
        -- upvalues: u45 (upval)
        local function getConversation() -- Line: 21; upvalues: a1_2 (val), a1 (upval)
            local ChatAppReducer = a1_2:getState().ChatAppReducer

            if ChatAppReducer and ChatAppReducer.Conversations then
                return ChatAppReducer.Conversations[a1]
            end

            return nil
        end

        local ChatAppReducer = a1_2:getState().ChatAppReducer
        local v1 = if not ChatAppReducer then
            nil
        else
            if not ChatAppReducer.Conversations then nil else ChatAppReducer.Conversations[a1]

        if ConversationRoduxSeed.isFriendsPlaceholderConversation(a1, v1) then
            return nil
        end

        local u84 = GetConversationMessageListStore(false)
        local u76 = u84.getPushHistory(a1)

        if not u76 then
            return nil
        end

        local anchorId = u76.anchorId

        if not anchorId then
            local v2
            local v3 = u84.getOrderedIds(a1, false)
            local v4 = GetConversationMessageStore(false)
            anchorId = if not v1 then nil else v1.messages:GetIds()[1]

            for i = #v3, 1, -1 do
                v2 = v4.getMessage(v3[i], false)

                if v2
                    and v2.status ~= MessageStatus.Pending
                    and v2.status ~= MessageStatus.Failed then
                    anchorId = v3[i]
                    break
                end
            end

            u76.anchorId = anchorId
        end

        local u77 = {}
        u76.prepared = u77

        return function()
            -- Line: 55
            -- upvalues: u76 (val), u77 (val), u84 (val), a1 (upval), a1_2 (val), Promise (upval)
            -- upvalues: AppChatNetworking (upval), FFlagAppChatEnableReactions (upval), ReconciledPushHistory (upval)
            -- upvalues: anchorId (ref), u45 (upval)
            if u76.prepared == u77 and u84.isCurrentPushHistory(a1, u76) then
                local ChatAppReducer = a1_2:getState().ChatAppReducer

                if if not ChatAppReducer then
                    nil
                else
                    if not ChatAppReducer.Conversations then
                        nil
                    else
                        ChatAppReducer.Conversations[a1] then
                    local fetchPage
                    u76.prepared = nil
                    local u21 = nil
                    local u22 = {}
                    local u23 = nil
                    local u24 = nil
                    local u25 = nil

                    local function isCurrent()
                        -- Line: 68
                        -- upvalues: u84 (upval), a1 (upval), u76 (upval), u21 (ref), a1_2 (upval)
                        local v1 = u84.isCurrentPushHistory(a1, u76)

                        if v1 then
                            v1 = false

                            if u76.backfill ~= nil then
                                v1 = false

                                if u76.backfill.resume == u21 then
                                    local ChatAppReducer = a1_2:getState().ChatAppReducer
                                    v1 = (if not ChatAppReducer then
                                        nil
                                    else
                                        if not ChatAppReducer.Conversations then
                                            nil
                                        else
                                            ChatAppReducer.Conversations[a1])
                                        ~= nil
                                end
                            end
                        end

                        return v1
                    end

                    function fetchPage(a1_3)
                        -- Line: 74
                        -- upvalues: AppChatNetworking (upval), a1 (upval), u23 (ref)
                        -- upvalues: FFlagAppChatEnableReactions (upval), u84 (upval), u76 (upval), u21 (ref)
                        -- upvalues: a1_2 (upval), ReconciledPushHistory (upval), u24 (ref), u25 (ref), anchorId (upval)
                        -- upvalues: u22 (val), fetchPage (val)
                        -- types: a1_3: number
                        return (AppChatNetworking.http.GetConversationMessages(nil, a1, u23, FFlagAppChatEnableReactions)):andThen(function(a1_4)
                            -- Line: 77
                            -- upvalues: u84 (upval), a1 (upval), u76 (upval), u21 (upval), a1_2 (upval)
                            -- upvalues: ReconciledPushHistory (upval), u24 (upval), u25 (upval), anchorId (upval)
                            -- upvalues: u22 (upval), u23 (upval), a1_3 (val), fetchPage (upval)
                            local v1 = u84.isCurrentPushHistory(a1, u76)

                            if v1 then
                                v1 = false

                                if u76.backfill ~= nil then
                                    v1 = false

                                    if u76.backfill.resume == u21 then
                                        local ChatAppReducer = a1_2:getState().ChatAppReducer
                                        v1 = (if not ChatAppReducer then
                                            nil
                                        else
                                            if not ChatAppReducer.Conversations then
                                                nil
                                            else
                                                ChatAppReducer.Conversations[a1])
                                            ~= nil
                                    end
                                end
                            end

                            if not v1 then
                                return
                            end

                            local responseBody = a1_4.responseBody
                            local v2 = ReconciledPushHistory(a1, responseBody.messages, u24)
                            local messages = v2.messages
                            local v3 = messages[1]
                            u25 = u25 or (if not v3 then nil else v3.id)
                            local v4 = anchorId == nil

                            for i, j in messages do
                                if j.id == anchorId then
                                    v4 = true
                                    break
                                end
                            end

                            local v5 = messages[#messages]

                            if v5 then
                                a1_2:dispatch(v2)

                                u24 = v5.id
                            end

                            local next_cursor = responseBody.next_cursor
                            local v6 = u84.isCurrentPushHistory(a1, u76)

                            if v6 then
                                v6 = false

                                if u76.backfill ~= nil then
                                    v6 = false

                                    if u76.backfill.resume == u21 then
                                        local ChatAppReducer_2 = a1_2:getState().ChatAppReducer
                                        v6 = (if not ChatAppReducer_2 then
                                            nil
                                        else
                                            if not ChatAppReducer_2.Conversations then
                                                nil
                                            else
                                                ChatAppReducer_2.Conversations[a1])
                                            ~= nil
                                    end
                                end
                            end

                            if not v6 then
                                return
                            end

                            if not v4 and next_cursor and next_cursor ~= "" then
                                if u22[next_cursor] then
                                    u76.backfill = nil
                                    return nil
                                end

                                u23 = next_cursor
                                u22[next_cursor] = true

                                if a1_3 > 1 then
                                    return fetchPage(a1_3 - 1)
                                end

                                return nil
                            end

                            if u25 and u76.anchorId == anchorId then
                                u76.anchorId = u25
                            end

                            u76.backfill = nil

                            return nil
                        end)
                    end

                    local u28 = false

                    local function run(a1_3)
                        -- Line: 123
                        -- upvalues: u28 (ref), u84 (upval), a1 (upval), u76 (upval), u21 (ref), a1_2 (upval)
                        -- upvalues: Promise (upval), AppChatNetworking (upval), u23 (ref)
                        -- upvalues: FFlagAppChatEnableReactions (upval), ReconciledPushHistory (upval), u24 (ref)
                        -- upvalues: u25 (ref), anchorId (upval), u22 (val), fetchPage (val), u45 (upval)
                        -- types: a1_3: number
                        if not u28 then
                            local v1 = u84.isCurrentPushHistory(a1, u76)

                            if v1 then
                                v1 = false

                                if u76.backfill ~= nil then
                                    v1 = false

                                    if u76.backfill.resume == u21 then
                                        local ChatAppReducer = a1_2:getState().ChatAppReducer
                                        v1 = (if not ChatAppReducer then
                                            nil
                                        else
                                            if not ChatAppReducer.Conversations then
                                                nil
                                            else
                                                ChatAppReducer.Conversations[a1])
                                            ~= nil
                                    end
                                end
                            end

                            if v1 then
                                u28 = true
                                return (((AppChatNetworking.http.GetConversationMessages(nil, a1, u23, FFlagAppChatEnableReactions)):andThen(function(a1_4)
                                    -- Line: 77
                                    -- upvalues: u84 (upval), a1 (upval), u76 (upval), u21 (upval), a1_2 (upval)
                                    -- upvalues: ReconciledPushHistory (upval), u24 (upval), u25 (upval)
                                    -- upvalues: anchorId (upval), u22 (upval), u23 (upval), a1_3 (val)
                                    -- upvalues: fetchPage (upval)
                                    local v1 = u84.isCurrentPushHistory(a1, u76)

                                    if v1 then
                                        v1 = false

                                        if u76.backfill ~= nil then
                                            v1 = false

                                            if u76.backfill.resume == u21 then
                                                local ChatAppReducer = a1_2:getState().ChatAppReducer
                                                v1 = (if not ChatAppReducer then
                                                    nil
                                                else
                                                    if not ChatAppReducer.Conversations then
                                                        nil
                                                    else
                                                        ChatAppReducer.Conversations[a1])
                                                    ~= nil
                                            end
                                        end
                                    end

                                    if not v1 then
                                        return
                                    end

                                    local responseBody = a1_4.responseBody
                                    local v2 = ReconciledPushHistory(a1, responseBody.messages, u24)
                                    local messages = v2.messages
                                    local v3 = messages[1]
                                    u25 = u25 or (if not v3 then nil else v3.id)
                                    local v4 = anchorId == nil

                                    for i, j in messages do
                                        if j.id == anchorId then
                                            v4 = true
                                            break
                                        end
                                    end

                                    local v5 = messages[#messages]

                                    if v5 then
                                        a1_2:dispatch(v2)

                                        u24 = v5.id
                                    end

                                    local next_cursor = responseBody.next_cursor
                                    local v6 = u84.isCurrentPushHistory(a1, u76)

                                    if v6 then
                                        v6 = false

                                        if u76.backfill ~= nil then
                                            v6 = false

                                            if u76.backfill.resume == u21 then
                                                local ChatAppReducer_2 = a1_2:getState().ChatAppReducer
                                                v6 = (if not ChatAppReducer_2 then
                                                    nil
                                                else
                                                    if not ChatAppReducer_2.Conversations then
                                                        nil
                                                    else
                                                        ChatAppReducer_2.Conversations[a1])
                                                    ~= nil
                                            end
                                        end
                                    end

                                    if not v6 then
                                        return
                                    end

                                    if not v4 and next_cursor and next_cursor ~= "" then
                                        if u22[next_cursor] then
                                            u76.backfill = nil
                                            return nil
                                        end

                                        u23 = next_cursor
                                        u22[next_cursor] = true

                                        if a1_3 > 1 then
                                            return fetchPage(a1_3 - 1)
                                        end

                                        return nil
                                    end

                                    if u25 and u76.anchorId == anchorId then
                                        u76.anchorId = u25
                                    end

                                    u76.backfill = nil

                                    return nil
                                end)):catch(function(a1) -- Line: 129; upvalues: u45 (upval)
                                    u45:warning("Could not refresh message history after notification: {}", (tostring(a1)))
                                end)):finally(function() -- Line: 132; upvalues: u28 (upval)
                                    u28 = false
                                end)
                            end
                        end

                        return Promise.resolve()
                    end

                    function u21() -- Line: 136; upvalues: run (val)
                        return run(1)
                    end

                    u76.backfill = {
                        resume = u21,
                        acceptHeadPage = function(a1_3, a2)
                            -- Line: 141
                            -- upvalues: u25 (ref), u84 (upval), a1 (upval), u76 (upval), u21 (ref), a1_2 (upval)
                            -- upvalues: ReconciledPushHistory (upval)
                            if u25 and table.find(a2, u25) then
                                local v1 = u84.isCurrentPushHistory(a1, u76)

                                if v1 then
                                    v1 = false

                                    if u76.backfill ~= nil then
                                        v1 = false

                                        if u76.backfill.resume == u21 then
                                            local ChatAppReducer = a1_2:getState().ChatAppReducer
                                            v1 = (if not ChatAppReducer then
                                                nil
                                            else
                                                if not ChatAppReducer.Conversations then
                                                    nil
                                                else
                                                    ChatAppReducer.Conversations[a1])
                                                ~= nil
                                        end
                                    end
                                end

                                if v1 then
                                    a1_2:dispatch((ReconciledPushHistory(a1, a1_3, nil)))

                                    v1 = u84.isCurrentPushHistory(a1, u76)

                                    if v1 then
                                        v1 = false

                                        if u76.backfill ~= nil then
                                            v1 = false

                                            if u76.backfill.resume == u21 then
                                                local ChatAppReducer_2 = a1_2:getState().ChatAppReducer
                                                v1 = (if not ChatAppReducer_2 then
                                                    nil
                                                else
                                                    if not ChatAppReducer_2.Conversations then
                                                        nil
                                                    else
                                                        ChatAppReducer_2.Conversations[a1])
                                                    ~= nil
                                            end
                                        end
                                    end

                                    if v1 then
                                        u76.anchorId = a2[1]
                                        u76.backfill = nil
                                    end
                                end
                            end
                        end,
                    }

                    return (run(3))
                end
            end

            return Promise.resolve()
        end
    end
end