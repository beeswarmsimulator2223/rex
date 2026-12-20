-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.installReducer.ParticipantMetadata
-- Decompile time: 5.82 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local AppChatNetworking = require(Parent.AppChatNetworking)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AppChatNetworking.rodux.GetConversationsParticipantsMetadata.Succeeded.name] = function(a1, a2)
    -- Line: 24
    -- upvalues: Cryo (val)
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a2.responseBody.conversation_participants_metadata, v3, v4 do
        v2 = {}

        for k, n in j.participants_metadata do
            v1 = {
                isPending = n.is_pending,
                isBlocked = n.is_blocked,
                isInviter = n.is_inviter,
                isInvited = n.is_invited,
            }
            v2[k] = v1
        end

        v5 = Cryo.Dictionary.join(
            v5,
            {[i] = v2}
        )
    end

    return v5
end

v1[RemovedConversation.name] = function(a1, a2) -- Line: 46; upvalues: Cryo (val); types: a1: table
    local conversationId = a2.conversationId

    if not conversationId then
        return a1
    end

    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[conversationId] = Cryo.None

    return join(a1, v1)
end

return createReducer(
    {},
    v1
)