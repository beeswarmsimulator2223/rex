-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.RecycledFeedRow
-- Decompile time: 0.45 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)

require(Parent.ViewRecycler)

local RecycledFeedRowView = require(script.Parent.RecycledFeedRowView)
require(script.Parent.RecycledFeedTypes)

local useRecycledFeedRowViewModel = require(script.Parent.useRecycledFeedRowViewModel)

return function(a1) -- Line: 13; upvalues: useRecycledFeedRowViewModel (val), React (val), RecycledFeedRowView (val)
    return React.createElement(RecycledFeedRowView, (useRecycledFeedRowViewModel(a1)))
end