-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus
-- Decompile time: 0.57 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local SharedFlags = require(Parent.SharedFlags)

return game:DefineFastFlag("AvatarWorkshopPreviewCategoryFocus", false)
    and SharedFlags.FFlagAvatarWorkshopReplacesAvatarSwitcher