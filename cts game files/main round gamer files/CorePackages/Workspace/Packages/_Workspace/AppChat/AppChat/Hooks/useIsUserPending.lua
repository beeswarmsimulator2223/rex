-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsUserPending
-- Decompile time: 2.54 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Conversation = require(AppChat.Models.Conversation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)

return function(a1) -- Line: 12; upvalues: Conversation (val), ConversationChannels (val); types: a1: table
    if a1.conversationType ~= Conversation.Type.MULTI_USER_CONVERSATION then
        return false
    end

    if a1.userPendingStatus == ConversationChannels.UserPendingStatus.Pending then
        return true
    end

    if a1.userPendingStatus == ConversationChannels.UserPendingStatus.Invalid
        and a1.moderationType == ConversationChannels.ModerationType.TrustedComms then
        return true
    end

    return false
end