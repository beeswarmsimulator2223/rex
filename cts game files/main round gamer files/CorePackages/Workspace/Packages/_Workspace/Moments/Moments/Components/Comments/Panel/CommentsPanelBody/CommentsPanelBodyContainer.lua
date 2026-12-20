-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Panel.CommentsPanelBody.CommentsPanelBodyContainer
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local CommentsPanelBodyView = require(script.Parent.CommentsPanelBodyView)
local useCommentsPanelBodyViewModel = require(script.Parent.useCommentsPanelBodyViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useCommentsPanelBodyViewModel (val), React (val), CommentsPanelBodyView (val)
    return React.createElement(CommentsPanelBodyView, (useCommentsPanelBodyViewModel(a1)))
end