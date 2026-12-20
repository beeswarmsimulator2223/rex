-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXEnableFoundationSegmentedMenu
-- Decompile time: 0.60 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
local FFlagEnableMeTabProfile = (require(Parent.SharedFlags)).FFlagEnableMeTabProfile

return game:DefineFastFlag("AXEnableFoundationSegmentedMenu", false) or FFlagEnableMeTabProfile