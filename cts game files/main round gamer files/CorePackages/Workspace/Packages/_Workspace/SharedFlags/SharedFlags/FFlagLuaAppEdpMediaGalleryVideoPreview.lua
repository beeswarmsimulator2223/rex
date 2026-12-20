-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagLuaAppEdpMediaGalleryVideoPreview
-- Decompile time: 2.34 ms

local FFlagLuaAppEdpMediaGalleryRedesign = require(script.Parent.FFlagLuaAppEdpMediaGalleryRedesign)
local FFlagLuaAppEdpMediaGalleryVideoPreviewIxp = require(script.Parent.FFlagLuaAppEdpMediaGalleryVideoPreviewIxp)

return FFlagLuaAppEdpMediaGalleryRedesign
    and (game:DefineFastFlag("LuaAppEdpMediaGalleryVideoPreview5", false)
        or FFlagLuaAppEdpMediaGalleryVideoPreviewIxp)