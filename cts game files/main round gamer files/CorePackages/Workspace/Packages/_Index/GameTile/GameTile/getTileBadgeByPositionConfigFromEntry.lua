-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.getTileBadgeByPositionConfigFromEntry
-- Decompile time: 1.21 ms

local GameTile = script:FindFirstAncestor("GameTile")
require(GameTile.GameTileTypes)

return function(a1) -- Line: 14; types: a1: table
    if a1.badgePosition and a1.badgeAnalyticsId and a1.badgeType then
        if not a1.badgeText and not a1.badgeIcon then
            return nil
        end

        local v1 = {}
        local badgePosition = a1.badgePosition
        v1[badgePosition] = {
            {
                analyticsId = a1.badgeAnalyticsId,
                tileBadgeType = a1.badgeType,
                text = a1.badgeText,
                icons = if not a1.badgeIcon then nil else {a1.badgeIcon},
                tileBadgeComponentType = a1.badgeComponentType,
            },
        }

        return v1
    end

    return nil
end