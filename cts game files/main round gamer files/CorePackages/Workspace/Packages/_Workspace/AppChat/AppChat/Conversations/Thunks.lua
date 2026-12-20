-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks
-- Decompile time: 0.47 ms

return {
    createConversation = require(script.createConversation),
    SendPolicies = require(script.SendPolicies),
    SendTextMessage = require(script.SendTextMessage),
    SendMessageUsingPolicy = require(script.SendMessageUsingPolicy),
    ReceivedChatResponse = require(script.ReceivedChatResponse),
    getAllFriendsAsync = require(script.getAllFriendsAsync),
    getLocalUserFriendsCount = require(script.getLocalUserFriendsCount),
    paginateAndRefreshConversations = require(script.paginateAndRefreshConversations),
    DEPRECATED_getLocalUserConversations = require(script.DEPRECATED_getLocalUserConversations),
    fetchChatMetadata = require(script.fetchChatMetadata),
    NavigateIntoChat = require(script.NavigateIntoChat),
    NavigateIntoSquadLobby = require(script.NavigateIntoSquadLobby),
    NavigateIntoSquadLobbyIfExists = require(script.NavigateIntoSquadLobbyIfExists),
}