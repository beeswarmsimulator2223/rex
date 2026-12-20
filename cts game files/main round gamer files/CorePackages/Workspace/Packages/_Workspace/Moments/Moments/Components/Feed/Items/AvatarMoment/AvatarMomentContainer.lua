-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.AvatarMomentContainer
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local AvatarMomentView = require(script.Parent.AvatarMomentView)
local useAvatarMomentViewModel = require(script.Parent.useAvatarMomentViewModel)

return function(a1) -- Line: 9; upvalues: useAvatarMomentViewModel (val), React (val), AvatarMomentView (val)
    return React.createElement(AvatarMomentView, (useAvatarMomentViewModel(a1)))
end