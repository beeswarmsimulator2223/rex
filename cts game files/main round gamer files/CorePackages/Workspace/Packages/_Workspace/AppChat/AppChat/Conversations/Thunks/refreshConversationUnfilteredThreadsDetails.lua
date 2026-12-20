-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.refreshConversationUnfilteredThreadsDetails
-- Decompile time: 3.66 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local u13 = (require(AppChat.Logger)):new(script.Name)
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local AppChatNetworking = require(Parent.AppChatNetworking)

require(AppChat.Models.ConversationChannels)

local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local seedConversationTopModalFromRequest = require(AppChat.Sdui.seedConversationTopModalFromRequest)

return function(a1, a2)
    -- Line: 16
    -- upvalues: getDeepValue2 (val), u13 (val), getOtherParticipants (val), AppChatNetworking (val)
    -- upvalues: seedConversationTopModalFromRequest (val)
    -- types: a1: string, a2: boolean?
    return function(a1_2)
        -- Line: 17
        -- upvalues: getDeepValue2 (upval), a1 (val), u13 (upval), getOtherParticipants (upval)
        -- upvalues: AppChatNetworking (upval), a2 (val), seedConversationTopModalFromRequest (upval)
        local v1
        local v2 = a1_2:getState()
        local v3 = getDeepValue2(v2, (("ChatAppReducer.Conversations.%*"):format(a1)))

        if not v3 then
            u13:warning((("refreshConversationUnfilteredThreadsDetails: Conversation %* not found"):format(a1)))
            return
        end

        local v4 = a1
        local LocalUserId = v2.LocalUserId

        if v3.source == "friends" then
            v1 = getOtherParticipants(v3, LocalUserId)

            if #v1 ~= 1 then
                u13:warning((("refreshConversationUnfilteredThreadsDetails: Friends Conversation %* has invalid number of participants %*"):format(a1, #v1)))
                return
            end

            v4 = v1[1]
        end

        if v3.source ~= "channels" and v3.source ~= "friends" then
            u13:warning((("refreshConversationUnfilteredThreadsDetails: Conversation %* has invalid source %*"):format(a1, v3.source)))
            return
        end

        v1 = a1_2:dispatch(
            (AppChatNetworking.rodux.GetModalSequence.API({
                modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationTopModal,
                isInExperience = a2,
                conversationId = if v3.source ~= "channels" then nil else v4,
                friendId = if v3.source ~= "friends" then nil else v4,
            }))
        )
        ;(seedConversationTopModalFromRequest(v1, a1)):catch(function(a1) -- Line: 48; upvalues: u13 (upval)
            u13:warning((("refreshConversationUnfilteredThreadsDetails: Error in GetModalSequence -> conversationTopModal request. Error: %*"):format((tostring(a1)))))
        end)

        local API_2 = AppChatNetworking.rodux.GetModalSequence.API
        ;(a1_2:dispatch(
            (API_2({
                modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationOverlay,
                isInExperience = a2,
                conversationId = if v3.source ~= "channels" then nil else v4,
                friendId = if v3.source ~= "friends" then nil else v4,
            }))
        )):catch(function(a1) -- Line: 63; upvalues: u13 (upval)
            u13:warning((("refreshConversationUnfilteredThreadsDetails: Error in GetModalSequence -> conversationOverlay request. Error: %*"):format((tostring(a1)))))
        end)
    end
end