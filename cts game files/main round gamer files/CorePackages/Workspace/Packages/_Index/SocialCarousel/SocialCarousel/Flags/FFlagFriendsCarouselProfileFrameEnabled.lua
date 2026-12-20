-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Flags.FFlagFriendsCarouselProfileFrameEnabled
-- Decompile time: 0.49 ms

local Parent = (script:FindFirstAncestor("SocialCarousel")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("FriendsCarouselProfileFrameEnabled", false)
    and GetFFlagProfileFrameThumbnailEnabled()