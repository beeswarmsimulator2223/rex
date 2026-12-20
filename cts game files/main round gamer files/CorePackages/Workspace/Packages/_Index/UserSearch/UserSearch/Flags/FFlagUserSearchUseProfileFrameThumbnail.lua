-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Flags.FFlagUserSearchUseProfileFrameThumbnail
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("UserSearch")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("UserSearchUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()