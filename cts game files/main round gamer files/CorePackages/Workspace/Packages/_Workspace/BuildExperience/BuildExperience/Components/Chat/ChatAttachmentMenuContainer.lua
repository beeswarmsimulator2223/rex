-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentMenuContainer
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local ChatAttachmentMenuView = require(script.Parent.ChatAttachmentMenuView)
local useChatAttachmentMenuViewModel = require(script.Parent.useChatAttachmentMenuViewModel)

return function(a1)
    -- Line: 9
    -- upvalues: useChatAttachmentMenuViewModel (val), React (val), ChatAttachmentMenuView (val)
    return React.createElement(ChatAttachmentMenuView, (useChatAttachmentMenuViewModel(a1)))
end