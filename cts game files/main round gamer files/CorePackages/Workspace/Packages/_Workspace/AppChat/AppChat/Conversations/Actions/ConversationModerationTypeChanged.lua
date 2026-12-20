-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.ConversationModerationTypeChanged
-- Decompile time: 0.93 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AppChatNetworking)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 14; types: a1: string
        return {conversationId = a1, moderationType = a2}
    end
)