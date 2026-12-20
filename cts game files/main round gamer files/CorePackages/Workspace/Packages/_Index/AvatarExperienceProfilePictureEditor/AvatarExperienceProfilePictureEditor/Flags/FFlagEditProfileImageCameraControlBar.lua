-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Flags.FFlagEditProfileImageCameraControlBar
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")).Parent
local FFlagAXMigrateBuilderIcons = (require(Parent.AvatarExperienceFlags)).FFlagAXMigrateBuilderIcons

return game:DefineFastFlag("EditProfileImageCameraControlBar", false) and FFlagAXMigrateBuilderIcons