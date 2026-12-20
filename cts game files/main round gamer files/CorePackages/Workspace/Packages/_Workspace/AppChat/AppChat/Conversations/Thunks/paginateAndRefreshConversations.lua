-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.paginateAndRefreshConversations
-- Decompile time: 6.47 ms

local paginateAndRefreshConversations
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local getDeepValue = require(AppChat.Utils.getDeepValue)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local hasConversationChanged = require(AppChat.Conversations.hasConversationChanged)
local getShouldRefetchMessages = require(AppChat.Conversations.getShouldRefetchMessages)
local u31 = require(AppChat.Logger):new("paginateAndRefreshConversations")
local paginateForNewerMessages = require(AppChat.Conversations.Thunks.paginateForNewerMessages)

function paginateAndRefreshConversations(a1)
    -- Line: 27
    -- upvalues: AppChatNetworking (val), getDeepValue (val), ConversationChannels (val), hasConversationChanged (val)
    -- upvalues: getShouldRefetchMessages (val), u31 (val), paginateForNewerMessages (val)
    -- upvalues: paginateAndRefreshConversations (val)
    -- types: a1: string?
    return function(a1_2)
        -- Line: 28
        -- upvalues: AppChatNetworking (upval), a1 (val), getDeepValue (upval), ConversationChannels (upval)
        -- upvalues: hasConversationChanged (upval), getShouldRefetchMessages (upval), u31 (upval)
        -- upvalues: paginateForNewerMessages (upval), paginateAndRefreshConversations (upval)
        -- types: a1_2: table
        local u3 = a1_2:getState()
        return ((a1_2:dispatch((AppChatNetworking.rodux.GetUserConversations.API(a1)))):andThen(function(a1)
            -- Line: 35
            -- upvalues: getDeepValue (upval), u3 (val), ConversationChannels (upval), hasConversationChanged (upval)
            -- upvalues: getShouldRefetchMessages (upval), u31 (upval), a1_2 (val), paginateForNewerMessages (upval)
            -- upvalues: paginateAndRefreshConversations (upval)
            local v1, v2

            for i, j in a1.responseBody.conversations do
                v1 = getDeepValue(u3, (("ChatAppReducer.Conversations.%*"):format((tostring(j.id)))))
                v2 = ConversationChannels.fromChannelsApi(j)

                if not hasConversationChanged({new = v2, existing = v1}) then
                    return
                elseif getShouldRefetchMessages({new = v2, existing = v1}) then
                    u31:debug("Fetching missing messages for conversation: {}", v2.id)
                    a1_2:dispatch((paginateForNewerMessages(v2)))
                end
            end

            local next_cursor = a1.responseBody.next_cursor

            if next_cursor and next_cursor ~= "" and typeof(next_cursor) == "string" then
                return a1_2:dispatch((paginateAndRefreshConversations(next_cursor)))
            end
        end)):catch(function(a1) -- Line: 63
            warn("Failure in paginateAndRefreshConversations: ", (tostring(a1)))
            return a1
        end)
    end
end

return function()
    -- Line: 70
    -- upvalues: AppChatNetworking (val), getDeepValue (val), ConversationChannels (val), hasConversationChanged (val)
    -- upvalues: getShouldRefetchMessages (val), u31 (val), paginateForNewerMessages (val)
    -- upvalues: paginateAndRefreshConversations (val)
    return function(a1)
        -- Line: 71
        -- upvalues: AppChatNetworking (upval), getDeepValue (upval), ConversationChannels (upval)
        -- upvalues: hasConversationChanged (upval), getShouldRefetchMessages (upval), u31 (upval)
        -- upvalues: paginateForNewerMessages (upval), paginateAndRefreshConversations (upval)
        -- types: a1: table
        local u1 = nil
        return a1:dispatch(function(a1)
            -- Line: 28
            -- upvalues: AppChatNetworking (upval), u1 (val), getDeepValue (upval), ConversationChannels (upval)
            -- upvalues: hasConversationChanged (upval), getShouldRefetchMessages (upval), u31 (upval)
            -- upvalues: paginateForNewerMessages (upval), paginateAndRefreshConversations (upval)
            -- types: a1: table
            local u3 = a1:getState()
            return ((a1:dispatch((AppChatNetworking.rodux.GetUserConversations.API(u1)))):andThen(function(a1_2)
                -- Line: 35
                -- upvalues: getDeepValue (upval), u3 (val), ConversationChannels (upval)
                -- upvalues: hasConversationChanged (upval), getShouldRefetchMessages (upval), u31 (upval), a1 (val)
                -- upvalues: paginateForNewerMessages (upval), paginateAndRefreshConversations (upval)
                local v1, v2

                for i, j in a1_2.responseBody.conversations do
                    v1 = getDeepValue(u3, (("ChatAppReducer.Conversations.%*"):format((tostring(j.id)))))
                    v2 = ConversationChannels.fromChannelsApi(j)

                    if not hasConversationChanged({new = v2, existing = v1}) then
                        return
                    elseif getShouldRefetchMessages({new = v2, existing = v1}) then
                        u31:debug("Fetching missing messages for conversation: {}", v2.id)
                        a1:dispatch((paginateForNewerMessages(v2)))
                    end
                end

                local next_cursor = a1_2.responseBody.next_cursor

                if next_cursor and next_cursor ~= "" and typeof(next_cursor) == "string" then
                    return a1:dispatch((paginateAndRefreshConversations(next_cursor)))
                end
            end)):catch(function(a1) -- Line: 63
                warn("Failure in paginateAndRefreshConversations: ", (tostring(a1)))
                return a1
            end)
        end)
    end
end