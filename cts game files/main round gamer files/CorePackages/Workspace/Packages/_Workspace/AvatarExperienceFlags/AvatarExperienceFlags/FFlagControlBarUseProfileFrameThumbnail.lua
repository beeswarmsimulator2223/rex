-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagControlBarUseProfileFrameThumbnail
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("ControlBarUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()