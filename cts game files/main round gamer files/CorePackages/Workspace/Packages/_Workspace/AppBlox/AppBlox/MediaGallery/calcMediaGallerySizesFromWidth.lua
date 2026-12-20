-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.calcMediaGallerySizesFromWidth
-- Decompile time: 1.70 ms

local Parent = (script:FindFirstAncestor("AppBlox")).Parent
local ImageSet = require(Parent.UIBlox).App.ImageSet
local u16 = ImageSet.getIconSize(ImageSet.Enum.IconSize.Medium)

function calcMediaGallerySizesFromWidth(a1, a2, a3)
    -- Line: 15
    -- upvalues: u16 (val)
    -- types: a1: number, a2: number, a3: boolean?
    local v1, v2
    local v3 = math.floor((if not a3 then a1 - u16 * 2 else a1) / 1.7777777777777777)
    local v4 = math.floor((if not a3 then math.floor((a1 - (a2 - 1) * 12 - u16 * 2) / a2) else math.floor((a1 - (a2 - 1) * 12) / a2)) / 1.7777777777777777)

    return {
        contentSize = UDim2.fromOffset(a1, v3 + v4 + 24),
        previewSize = UDim2.fromOffset(v1, v3),
        paginationSize = UDim2.fromOffset(if not a3 then a1 else a1 + u16 * 2, v4),
        thumbnailSize = UDim2.fromOffset(v2, v4),
    }
end

return calcMediaGallerySizesFromWidth