-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatLanding.getChatLandingSharedCounts
-- Decompile time: 1.59 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ConversationChannels = require(Parent.AppChat.ConversationChannels)

require(Parent.AppChat.GetConversationListStore)

local isUserPending = require(Parent.AppChat.isUserPending)

return function(a1) -- Line: 21; upvalues: isUserPending (val), ConversationChannels (val); types: a1: table?
    local v1 = a1 or {}
    local v2 = 0
    local v3 = 0
    local v4 = nil
    local v5 = nil

    for i, j in v1, v4, v5 do
        if isUserPending(j) then
            v2 = v2 + 1
        end

        if j.moderationType == ConversationChannels.ModerationType.TrustedComms then
            v3 = v3 + 1
        end
    end

    return {
        chatLandingListCount = #v1,
        pendingConversationCount = v2,
        unfilteredConversationCount = v3,
    }
end