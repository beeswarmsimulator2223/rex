-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.MomentShareCardContainer
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local MomentShareCardView = require(script.Parent.MomentShareCardView)
local useMomentShareCardViewModel = require(script.Parent.useMomentShareCardViewModel)

return function(a1) -- Line: 9; upvalues: useMomentShareCardViewModel (val), React (val), MomentShareCardView (val)
    return React.createElement(MomentShareCardView, (useMomentShareCardViewModel(a1)))
end