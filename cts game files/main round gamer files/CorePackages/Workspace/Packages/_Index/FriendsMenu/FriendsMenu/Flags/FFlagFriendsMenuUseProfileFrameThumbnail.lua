-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Flags.FFlagFriendsMenuUseProfileFrameThumbnail
-- Decompile time: 0.96 ms

local Parent = (script:FindFirstAncestor("FriendsMenu")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("FriendsMenuUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()