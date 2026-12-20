-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.conversationFocusActivationDelaySeconds
-- Decompile time: 0.83 ms

local FFlagAppChatDebounceConversationFocusActivation = require(script.Parent.FFlagAppChatDebounceConversationFocusActivation)
local FIntAppChatConversationFocusActivationDelayMs_2 = require(script.Parent.FIntAppChatConversationFocusActivationDelayMs)

if FFlagAppChatDebounceConversationFocusActivation then
    return FIntAppChatConversationFocusActivationDelayMs_2 / 1000
end

return nil