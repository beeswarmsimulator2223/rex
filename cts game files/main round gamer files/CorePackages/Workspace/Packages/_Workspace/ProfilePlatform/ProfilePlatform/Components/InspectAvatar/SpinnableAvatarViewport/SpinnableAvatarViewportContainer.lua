-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.SpinnableAvatarViewportContainer
-- Decompile time: 1.31 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local React = require(Parent.React)
local SpinnableAvatarViewportView = require(script.Parent.SpinnableAvatarViewportView)
local useSpinnableAvatarViewportViewModel = require(script.Parent.useSpinnableAvatarViewportViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useSpinnableAvatarViewportViewModel (val), React (val), SpinnableAvatarViewportView (val)
    return React.createElement(SpinnableAvatarViewportView, (useSpinnableAvatarViewportViewModel(a1)))
end