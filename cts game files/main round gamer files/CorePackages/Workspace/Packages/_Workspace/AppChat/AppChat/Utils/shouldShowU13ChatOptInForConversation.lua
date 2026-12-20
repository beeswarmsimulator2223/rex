-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.shouldShowU13ChatOptInForConversation
-- Decompile time: 0.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Conversation = require(AppChat.Models.Conversation)
local FFlagAppChatEnableU13ChatOptIn = require(Parent.SharedFlags).FFlagAppChatEnableU13ChatOptIn

return function(a1) -- Line: 6; upvalues: FFlagAppChatEnableU13ChatOptIn (val), Conversation (val)
    if not FFlagAppChatEnableU13ChatOptIn or not a1 then
        return false
    end

    return a1.userOptedIntoChatMessages == Conversation.UserOptedIntoChatMessagesStatus.NotOptedIn
end