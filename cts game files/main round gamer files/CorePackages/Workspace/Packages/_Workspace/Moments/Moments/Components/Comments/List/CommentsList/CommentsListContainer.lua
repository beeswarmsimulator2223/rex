-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.CommentsListContainer
-- Decompile time: 0.83 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local CommentsListView = require(script.Parent.CommentsListView)
local useCommentsListViewModel = require(script.Parent.useCommentsListViewModel)

return function(a1) -- Line: 11; upvalues: useCommentsListViewModel (val), React (val), CommentsListView (val)
    return React.createElement(CommentsListView, (useCommentsListViewModel(a1)))
end