-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.calcMediaGallerySizesFromHeight
-- Decompile time: 1.39 ms

local Parent = (script:FindFirstAncestor("AppBlox")).Parent
local ImageSet = require(Parent.UIBlox).App.ImageSet
local IconSize = ImageSet.Enum.IconSize
local getIconSize = ImageSet.getIconSize
local calcMediaGallerySizesFromWidth = require(script.Parent.calcMediaGallerySizesFromWidth)
local u21 = getIconSize(IconSize.Medium)

function calcMediaGallerySizesFromHeight(a1, a2, a3)
    -- Line: 17
    -- upvalues: u21 (val), calcMediaGallerySizesFromWidth (val)
    -- types: a1: number, a2: number, a3: boolean?
    return calcMediaGallerySizesFromWidth(math.floor(((math.floor((a1 - 24) * 1.7777777777777777 * a2)) + (a2 - 1) * 12 + u21 * 2 + u21 * 2 * a2) / (a2 + 1)), a2, a3)
end

return calcMediaGallerySizesFromHeight