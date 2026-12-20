-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.AvatarMomentContainer
-- Decompile time: 0.95 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local React = require(Parent.React)
local AvatarMomentView = require(script.Parent.AvatarMomentView)
local useAvatarMomentViewModel = require(script.Parent.useAvatarMomentViewModel)

return function(a1) -- Line: 12; upvalues: useAvatarMomentViewModel (val), React (val), AvatarMomentView (val)
    return React.createElement(AvatarMomentView, (useAvatarMomentViewModel(a1)))
end