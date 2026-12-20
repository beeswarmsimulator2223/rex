-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.CommentRowContainer
-- Decompile time: 0.94 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local CommentRowView = require(script.Parent.CommentRowView)
local useCommentRowViewModel = require(script.Parent.useCommentRowViewModel)

return function(a1) -- Line: 11; upvalues: useCommentRowViewModel (val), React (val), CommentRowView (val)
    return React.createElement(CommentRowView, (useCommentRowViewModel(a1)))
end