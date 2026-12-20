-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SkinColor.SkinColorContent.SkinColorContentContainer
-- Decompile time: 0.95 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)

require(script.Parent.SkinColorContentTypes)

local SkinColorContentView = require(script.Parent.SkinColorContentView)
local useSkinColorContentViewModel = require(script.Parent.useSkinColorContentViewModel)

return function(a1) -- Line: 14; upvalues: useSkinColorContentViewModel (val), React (val), SkinColorContentView (val)
    return React.createElement(SkinColorContentView, (useSkinColorContentViewModel(a1)))
end