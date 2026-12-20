-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.ReceivedChatResponse
-- Decompile time: 1.73 ms

local AppChat = script:FindFirstAncestor("AppChat")
local ReceivedMessages = require(AppChat.Conversations.Actions.ReceivedMessages)
local MessageModel = require(AppChat.Models.MessageModel)
local reportAnalyticsForNewMessages = require(AppChat.Utils.reportAnalyticsForNewMessages)
local u25 = (require(AppChat.Logger)):new(script.Name)

return function(a1, a2, a3)
    -- Line: 9
    -- upvalues: MessageModel (val), reportAnalyticsForNewMessages (val), u25 (val), ReceivedMessages (val)
    return function(a1_2)
        -- Line: 10
        -- upvalues: MessageModel (upval), a2 (val), a1 (val), a3 (val), reportAnalyticsForNewMessages (upval)
        -- upvalues: u25 (upval), ReceivedMessages (upval)
        local v1 = MessageModel.fromSentChannelsApi(a2, a1, a3)

        if not v1 then
            return
        end

        reportAnalyticsForNewMessages(v1, a1)

        local v2 = a1_2:getState().ChatAppReducer.Conversations[a1]

        if not v2 then
            u25:warning("Dropping ReceivedChatResponse because conversation {} is no longer in state", a1)
            return
        end

        if 0 < (v2.messages:Length()) then
            v1.previousMessageId = v2.messages:Last().id
        end

        a1_2:dispatch(
            (ReceivedMessages(
                a1,
                {v1}
            ))
        )
    end
end