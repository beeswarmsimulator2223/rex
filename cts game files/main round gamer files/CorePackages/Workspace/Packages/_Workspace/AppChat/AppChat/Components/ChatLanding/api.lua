-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.api
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)

return {
    ConversationListViewRecycler = function(a1) -- Line: 6; upvalues: React (val)
        return React.createElement(require(script.Parent.ConversationListViewRecycler), a1)
    end,
    ConversationRow = require(script.Parent.ConversationRow),
}