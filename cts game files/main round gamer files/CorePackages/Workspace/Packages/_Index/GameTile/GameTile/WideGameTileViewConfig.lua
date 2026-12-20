-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.WideGameTileViewConfig
-- Decompile time: 1.46 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
require(Parent.UIBlox)

return {
    getTileHeight = function(a1, a2) -- Line: 18; types: a2: number
        local v1 = a2 * 0.5625
        local Size_500 = a1.Size.Size_500
        local Size_200 = a1.Size.Size_200
        local Size_100 = a1.Size.Size_100

        return v1 + (Size_500 + a1.Size.Size_500 + Size_200 + Size_100)
    end,
    getFooterHeight = function(a1) -- Line: 11
        local Size_500 = a1.Size.Size_500
        local Size_200 = a1.Size.Size_200
        local Size_100 = a1.Size.Size_100

        return Size_500 + a1.Size.Size_500 + Size_200 + Size_100
    end,
    getMetadataHeight = function(a1) -- Line: 7
        return a1.Size.Size_500
    end,
    getPlayButtonHeight = function(a1) -- Line: 22
        return a1.Size.Size_900
    end,
}