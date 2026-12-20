-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.getGridMetrics
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")).Parent
local u12 = {minimumItemsPerRow = 4, minimumItemWidth = 140}
local u15 = require(Parent.UIBlox).App.Grid.GridMetrics.makeCustomMetricsGetter(u12)

return function(a1) -- Line: 28; upvalues: u12 (val), u15 (val); types: a1: table
    local v1 = math.max(0, (math.max(0, a1.containerWidth - a1.horizontalPadding * 2)) - a1.strokeInset * 2)

    if v1 <= 0 then
        return {itemsPerRow = u12.minimumItemsPerRow, itemWidth = a1.minTileSize}
    end

    local v2 = u15(v1, a1.gap)

    if v2.itemWidth < u12.minimumItemWidth then
        return {itemsPerRow = v2.itemsPerRow, itemWidth = u12.minimumItemWidth}
    end

    return v2
end