-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.DismissedAllConversationModalsForSequence
-- Decompile time: 0.47 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AppChatNetworking)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 14
        return {modalSequence = a1}
    end
)