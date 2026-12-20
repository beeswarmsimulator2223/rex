-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Composer.CommentsComposerContainer
-- Decompile time: 1.68 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local CommentsComposerView = require(script.Parent.CommentsComposerView)
local useCommentsComposerViewModel = require(script.Parent.useCommentsComposerViewModel)

return function(a1) -- Line: 11; upvalues: useCommentsComposerViewModel (val), React (val), CommentsComposerView (val)
    return React.createElement(CommentsComposerView, (useCommentsComposerViewModel(a1)))
end