-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.createConversationFromFriendPlaceholder
-- Decompile time: 3.82 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local SignalsExperimental = require(Parent.SignalsExperimental)
local getOtherParticipants = require(script.Parent.getOtherParticipants)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetConversationSearchDataHydration = require(AppChat.Stores.GetConversationSearchDataHydration)
local FFlagAppChatAnyServerSideConversationSearch = require(AppChat.Flags.FFlagAppChatAnyServerSideConversationSearch)

return function(a1, a2)
    -- Line: 19
    -- upvalues: getOtherParticipants (val), GetConversationStore (val), AppChatNetworking (val)
    -- upvalues: ConversationChannels (val), SignalsExperimental (val)
    -- upvalues: FFlagAppChatAnyServerSideConversationSearch (val), GetConversationSearchDataHydration (val)
    -- types: a1: table, a2: number
    local v1 = getOtherParticipants(a1, a2)

    if #v1 ~= 1 then
        return nil
    end

    local v2 = v1[1]
    local u11 = GetConversationStore(false)

    return (AppChatNetworking.http.CreateConversation(
        nil,
        "one_to_one",
        {v2}
    )):andThen(function(a1_2)
        -- Line: 27
        -- upvalues: ConversationChannels (upval), SignalsExperimental (upval), u11 (val), a1 (val)
        -- upvalues: FFlagAppChatAnyServerSideConversationSearch (upval), GetConversationSearchDataHydration (upval)
        local responseBody = a1_2 and a1_2.responseBody
        local conversations = responseBody
            and responseBody.conversations and responseBody.conversations[1]

        if conversations ~= nil and conversations.status ~= "failed" then
            local u13 = ConversationChannels.fromChannelsApi(conversations)
            SignalsExperimental.batch(function() -- Line: 35; upvalues: u11 (upval), u13 (val), a1 (upval)
                u11.upsertConversation(u13, false)
                u11.removeConversation(a1.id)
            end)

            if FFlagAppChatAnyServerSideConversationSearch then
                GetConversationSearchDataHydration(false).invalidate()
            end

            return u13
        end

        return nil
    end)
end