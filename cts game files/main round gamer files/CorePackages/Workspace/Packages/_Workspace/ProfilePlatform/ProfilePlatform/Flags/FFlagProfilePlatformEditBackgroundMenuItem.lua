-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Flags.FFlagProfilePlatformEditBackgroundMenuItem
-- Decompile time: 2.18 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local FFlagAXCustomizeBackgrounds = (require(Parent.AvatarExperienceFlags)).FFlagAXCustomizeBackgrounds

return game:DefineFastFlag("ProfilePlatformEditBackgroundMenuItem", false) and FFlagAXCustomizeBackgrounds