-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.RecycledFeed
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceUIKit")).Parent
local React = require(Parent.React)

require(script.Parent.RecycledFeedTypes)

local RecycledFeedView = require(script.Parent.RecycledFeedView)
local useRecycledFeedViewModel = require(script.Parent.useRecycledFeedViewModel)

return function(a1) -- Line: 17; upvalues: useRecycledFeedViewModel (val), React (val), RecycledFeedView (val)
    return React.createElement(RecycledFeedView, (useRecycledFeedViewModel(a1)))
end