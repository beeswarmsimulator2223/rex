-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Utils.shouldShowScrollArrowsForInputType
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceUIKit")).Parent
local Responsive = require(Parent.Responsive)

return function(a1) -- Line: 9; upvalues: Responsive (val); types: a1: string
    return a1 ~= Responsive.Input.Touch
end