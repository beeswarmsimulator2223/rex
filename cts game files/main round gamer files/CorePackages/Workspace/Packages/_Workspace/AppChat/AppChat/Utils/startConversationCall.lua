-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.startConversationCall
-- Decompile time: 2.49 ms

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagFriendsCallingClientGate_DEV = (require(Parent.SharedFlags)).FFlagFriendsCallingClientGate_DEV
local startCall = require(Parent.FriendsCalling.startCall)
local FriendsCallingTelemetrySurface = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)

local function toStartCallParams(a1)
    -- Line: 29
    -- upvalues: GetConversationStore (val), ConversationRoduxSeed (val), Players (val), getOtherParticipants (val)
    -- types: a1: string
    local v1 = GetConversationStore(false).getConversation(a1, false)

    if ConversationRoduxSeed.isFriendsPlaceholderConversation(a1, v1) then
        return {
            participantIds = {(tonumber((getOtherParticipants(v1, Players.LocalPlayer.UserId))[1]))},
        }
    end

    return {conversationId = a1}
end

return function(a1, a2)
    -- Line: 38
    -- upvalues: FFlagFriendsCallingClientGate_DEV (val), toStartCallParams (val), startCall (val)
    -- upvalues: FriendsCallingTelemetrySurface (val)
    -- types: a1: string
    if not FFlagFriendsCallingClientGate_DEV then
        return
    end

    startCall(
        toStartCallParams(a1),
        a2 or FriendsCallingTelemetrySurface.Chat,
        {conversationId = a1}
    )
end