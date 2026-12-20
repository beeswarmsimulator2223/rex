-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingChat.NetworkingChat.createRequestThunks
-- Decompile time: 2.55 ms

require(script.Parent.networkingChatTypes)

local networkRequests = script.Parent.networkRequests
local createAddToConversation = require(networkRequests.createAddToConversation)
local createRemoveFromConversation = require(networkRequests.createRemoveFromConversation)
local createRenameGroupConversation = require(networkRequests.createRenameGroupConversation)
local createStartGroupConversation = require(networkRequests.createStartGroupConversation)
local createStartOneToOneConversation = require(networkRequests.createStartOneToOneConversation)
local createSetConversationUniverse = require(networkRequests.createSetConversationUniverse)
local createResetConversationUniverse = require(networkRequests.createResetConversationUniverse)
local createSendMessage = require(networkRequests.createSendMessage)
local createSendGameLinkMessage = require(networkRequests.createSendGameLinkMessage)
local createUpdateUserTypingStatus = require(networkRequests.createUpdateUserTypingStatus)
local createMarkAsRead = require(networkRequests.createMarkAsRead)
local createMarkAsSeen = require(networkRequests.createMarkAsSeen)
local createGetMessages = require(networkRequests.createGetMessages)
local createGetUserConversations = require(networkRequests.createGetUserConversations)
local createGetConversations = require(networkRequests.createGetConversations)
local createGetLatestMessages = require(networkRequests.createGetLatestMessages)
local createGetUnreadConversationCount = require(networkRequests.createGetUnreadConversationCount)
local createGetUnreadMessages = require(networkRequests.createGetUnreadMessages)
local createGetChatSettings = require(networkRequests.createGetChatSettings)
local createGetRolloutSettings = require(networkRequests.createGetRolloutSettings)
local createGetMetadata = require(networkRequests.createGetMetadata)

return function(a1)
    -- Line: 26
    -- upvalues: createAddToConversation (val), createRemoveFromConversation (val), createRenameGroupConversation (val)
    -- upvalues: createStartGroupConversation (val), createStartOneToOneConversation (val)
    -- upvalues: createSetConversationUniverse (val), createResetConversationUniverse (val), createSendMessage (val)
    -- upvalues: createSendGameLinkMessage (val), createUpdateUserTypingStatus (val), createMarkAsRead (val)
    -- upvalues: createMarkAsSeen (val), createGetMessages (val), createGetUserConversations (val)
    -- upvalues: createGetConversations (val), createGetLatestMessages (val), createGetUnreadConversationCount (val)
    -- upvalues: createGetUnreadMessages (val), createGetChatSettings (val), createGetRolloutSettings (val)
    -- upvalues: createGetMetadata (val)
    return {
        AddToConversation = createAddToConversation(a1),
        RemoveFromConversation = createRemoveFromConversation(a1),
        RenameGroupConversation = createRenameGroupConversation(a1),
        StartGroupConversation = createStartGroupConversation(a1),
        StartOneToOneConversation = createStartOneToOneConversation(a1),
        SetConversationUniverse = createSetConversationUniverse(a1),
        ResetConversationUniverse = createResetConversationUniverse(a1),
        SendMessage = createSendMessage(a1),
        SendGameLinkMessage = createSendGameLinkMessage(a1),
        UpdateUserTypingStatus = createUpdateUserTypingStatus(a1),
        MarkAsRead = createMarkAsRead(a1),
        MarkAsSeen = createMarkAsSeen(a1),
        GetMessages = createGetMessages(a1),
        GetUserConversations = createGetUserConversations(a1),
        GetConversations = createGetConversations(a1),
        GetLatestMessages = createGetLatestMessages(a1),
        GetUnreadConversationCount = createGetUnreadConversationCount(a1),
        GetUnreadMessages = createGetUnreadMessages(a1),
        GetChatSettings = createGetChatSettings(a1),
        GetRolloutSettings = createGetRolloutSettings(a1),
        GetMetadata = createGetMetadata(a1),
    }
end