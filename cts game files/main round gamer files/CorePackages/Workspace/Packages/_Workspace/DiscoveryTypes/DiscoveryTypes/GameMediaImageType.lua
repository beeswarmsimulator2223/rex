-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DiscoveryTypes.DiscoveryTypes.GameMediaImageType
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("DiscoveryTypes")).Parent
return {
    Image = 1,
    YouTubeVideo = 33,
    GamePreviewVideo = 86,
    Video = if not require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryVideoPreview then nil else 62,
}