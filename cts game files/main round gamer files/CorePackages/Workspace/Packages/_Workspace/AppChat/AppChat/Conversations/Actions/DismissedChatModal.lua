-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.DismissedChatModal
-- Decompile time: 0.59 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AppChatNetworking)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 13; types: a2: string?
        return {key = a2, modalSequence = a1}
    end
)