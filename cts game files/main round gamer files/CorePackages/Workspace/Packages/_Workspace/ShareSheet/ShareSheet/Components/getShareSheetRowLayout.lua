-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.getShareSheetRowLayout
-- Decompile time: 6.07 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
require(Parent.AppComposition)

local CollectionViews = require(Parent.CollectionViews)

return function(a1, a2, a3, a4) -- Line: 18; upvalues: CollectionViews (val); types: a1: number, a4: number
    local carouselPeek
    local margin = a2.margin
    local gutter = a2.gutter
    local v1 = if not (0 < (if a3 ~= Enum.DisplaySize.Small then 0 else a2.carouselPeek)) then
        0
    else
        1
    local u32 = CollectionViews.calculateNumColumns(a4, gutter, 1, (1 / 0), a1 - 2 * margin - carouselPeek)
    local v2 = CollectionViews.calculateItemWidth(u32, gutter, margin, a1, 0, carouselPeek)
    local u44 = math.floor(v2)
    local u48 = math.round((v2 - u44) * u32)

    return {
        margin = margin,
        gap = gutter,
        visibleTileCount = u32 + v1,
        maxTileCount = if not (carouselPeek > 0) then u32 else (1 / 0),
        getTileWidth = function(a1) -- Line: 39; upvalues: u48 (val), u44 (val); types: a1: number
            if a1 <= u48 then
                return u44 + 1
            end

            return u44
        end,
        isScrollingEnabled = function(a1) -- Line: 42; upvalues: u32 (val); types: a1: number
            return u32 < a1
        end,
    }
end