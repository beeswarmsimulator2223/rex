-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.populateConversationWithState
-- Decompile time: 4.42 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local Conversation = (require(AppChat.SocialLibraries)).Conversation
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local getConversationGameId = Conversation.getConversationGameId
local populateUserIdsWithState = require(script.Parent.populateUserIdsWithState)
local getThumbnailsForUserIds = require(AppChat.Users.getThumbnailsForUserIds)
local getLastMessageContent = require(script.Parent.getLastMessageContent)
local getConversationTimestamp = require(AppChat.Utils.getConversationTimestamp)

return function(a1, a2)
    -- Line: 33
    -- upvalues: Cryo (val), getConversationTimestamp (val), getConversationTitle (val), populateUserIdsWithState (val)
    -- upvalues: getLastMessageContent (val), getThumbnailsForUserIds (val), getConversationGameId (val)
    local participants = a2.participants or {}
    local v1 = Cryo.List.filter(
        participants,
        function(a1_2) -- Line: 35; upvalues: a1 (val)
            return a1_2 ~= a1.LocalUserId
        end
    )
    local v2 = {}
    local Users = a1.Users

    for k, v in pairs(participants) do
        v2[v] = Users[v]
    end

    local v3 = {}
    local lastUpdated = a2.lastUpdated and getConversationTimestamp(a2.lastUpdated)
    v3.shortRelativeTime = lastUpdated
    local lastUpdated_2 = a2.lastUpdated and a2.lastUpdated:GetLongRelativeTime()
    v3.longRelativeTime = lastUpdated_2
    local lastUpdated_3 = a2.lastUpdated and a2.lastUpdated:GetUnixTimestamp()
    v3.unixTime = lastUpdated_3

    return Cryo.Dictionary.join(
        {
            id = a2.id,
            title = getConversationTitle(a2),
            participants = populateUserIdsWithState(a1, participants),
            otherParticipants = v1,
            isDefaultTitle = a2.isDefaultTitle,
            hasGroupUp = a2.hasGroupUp,
            lastMessageContent = getLastMessageContent(a2) or "",
            hasUnreadMessages = a2.hasUnreadMessages or false,
            thumbnails = getThumbnailsForUserIds(v1),
            gameId = getConversationGameId(a2, a1.LocalUserId, v2),
            serverState = a2.serverState,
            moderationType = a2.moderationType,
            userPendingStatus = a2.userPendingStatus,
            conversationType = a2.conversationType,
            osaAcknowledgementStatus = a2.osaAcknowledgementStatus,
            userOptedIntoChatMessages = a2.userOptedIntoChatMessages,
        },
        v3
    )
end