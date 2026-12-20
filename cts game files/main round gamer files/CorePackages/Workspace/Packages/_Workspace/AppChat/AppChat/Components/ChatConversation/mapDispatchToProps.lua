-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.mapDispatchToProps
-- Decompile time: 2.40 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Messages = script.Parent.Messages
local getOlderMessages = require(Messages.NetworkRequests.getOlderMessages)
local markConversationAsRead = require(Messages.NetworkRequests.markConversationAsRead)
local sendTextMessage = require(Messages.Thunks.sendTextMessage)
local getRemainingOlderMessages = require(Messages.Thunks.getRemainingOlderMessages)
local updateTypingStatus = require(Messages.NetworkRequests.updateTypingStatus)
local createFriendConversation = require(AppChat.Conversations.Thunks.createFriendConversation)
local SendGameLinkMessage = require(AppChat.Conversations.Thunks.SendGameLinkMessage)

return function(a1)
    -- Line: 13
    -- upvalues: getOlderMessages (val), getRemainingOlderMessages (val), sendTextMessage (val)
    -- upvalues: SendGameLinkMessage (val), createFriendConversation (val), markConversationAsRead (val)
    -- upvalues: updateTypingStatus (val)
    local function u1(a1_2, a2, a3, a4) -- Line: 14; upvalues: a1 (val), getOlderMessages (upval)
        return a1(getOlderMessages(a1_2, a2, a3))
    end

    return {
        getOlderMessages = function(a1_2, a2) -- Line: 19; upvalues: a1 (val), getRemainingOlderMessages (upval), u1 (val)
            return a1(getRemainingOlderMessages(u1, a1_2))
        end,
        sendMessage = function(a1_2, a2, a3) -- Line: 22; upvalues: a1 (val), sendTextMessage (upval)
            return a1(sendTextMessage(a1_2, a2, a3))
        end,
        sendGameLinkChatMessage = function(a1_2, a2) -- Line: 25; upvalues: a1 (val), SendGameLinkMessage (upval)
            return a1(SendGameLinkMessage(a1_2, a2))
        end,
        createFriendConversation = function(a1_2, a2) -- Line: 28; upvalues: a1 (val), createFriendConversation (upval)
            return a1(createFriendConversation(a1_2, a2))
        end,
        markConversationAsRead = function(a1_2) -- Line: 31; upvalues: a1 (val), markConversationAsRead (upval)
            a1(markConversationAsRead(a1_2))
        end,
        postTypingStatus = function(a1_2, a2) -- Line: 34; upvalues: a1 (val), updateTypingStatus (upval)
            return a1(updateTypingStatus(a1_2))
        end,
    }
end