-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Flags.FFlagCarouselUserTileUseProfileFrameThumbnail
-- Decompile time: 1.10 ms

local Parent = (script:FindFirstAncestor("SocialCommon")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("CarouselUserTileUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()