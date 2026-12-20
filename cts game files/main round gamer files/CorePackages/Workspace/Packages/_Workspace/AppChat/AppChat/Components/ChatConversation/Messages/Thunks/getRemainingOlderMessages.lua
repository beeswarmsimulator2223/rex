-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Messages.Thunks.getRemainingOlderMessages
-- Decompile time: 3.21 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local RoduxNetworking = require(AppChat.Http.RoduxNetworking)
local Promise = require(Parent.Promise)
local u23 = (require(AppChat.Logger)):new(script.Name)
local getNewestWithNilPreviousMessageId = require(AppChat.Components.ChatConversation.Utils.getNewestWithNilPreviousMessageId)

return function(a1, a2)
    -- Line: 11
    -- upvalues: u23 (val), Promise (val), AppChatNetworking (val), RoduxNetworking (val)
    -- upvalues: getNewestWithNilPreviousMessageId (val)
    -- types: a1: function, a2: string
    u23:info("Maybe getting older messages for {}", a2)
    return function(a1_2)
        -- Line: 13
        -- upvalues: Promise (upval), a2 (val), AppChatNetworking (upval), RoduxNetworking (upval), u23 (upval)
        -- upvalues: getNewestWithNilPreviousMessageId (upval), a1 (val)
        local ChatAppReducer = a1_2:getState().ChatAppReducer

        if ChatAppReducer and ChatAppReducer.Conversations then
            local v1 = ChatAppReducer.Conversations[a2]
            local v2 = (AppChatNetworking.rodux.GetOlderMessages.getStatus(a1_2:getState(), a2))
                == RoduxNetworking.Enum.NetworkStatus.Fetching

            if not v1 then
                u23:info("Canceling since conversation id {} is not in local state", a2)
                return Promise.resolve()
            end

            if v2 then
                u23:info("Canceling since we are already fetching older messages for conversation id {}", a2)
                return Promise.resolve()
            end

            if not v1.fetchedOldestMessage then
                return a1(a2, getNewestWithNilPreviousMessageId(v1.messages), v1.nextCursor)
            end

            u23:info("Canceling since we have already fetched the oldest message for conversation id {}", a2)

            return Promise.resolve()
        end

        return Promise.resolve()
    end
end