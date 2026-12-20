-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.PinAvatar.PinAvatarContainer
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local PinAvatarView = require(script.Parent.PinAvatarView)
local usePinAvatarViewModel = require(script.Parent.usePinAvatarViewModel)

return function() -- Line: 13; upvalues: usePinAvatarViewModel (val), React (val), PinAvatarView (val)
    return React.createElement(PinAvatarView, (usePinAvatarViewModel()))
end