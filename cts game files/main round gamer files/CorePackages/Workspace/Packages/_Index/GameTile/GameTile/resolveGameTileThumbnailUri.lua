-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.resolveGameTileThumbnailUri
-- Decompile time: 0.98 ms

local GameTile = script:FindFirstAncestor("GameTile")
local formatExperienceIcon = require(GameTile.formatExperienceIcon)
local formatExperienceThumbnail = require(GameTile.formatExperienceThumbnail)
local resolveWideAssetId = require(GameTile.resolveWideAssetId)

return function(a1)
    -- Line: 20
    -- upvalues: resolveWideAssetId (val), formatExperienceThumbnail (val), formatExperienceIcon (val)
    -- types: a1: table
    if not a1.useGridTile then
        if not a1.universeId then
            return a1.iconUrl
        end

        return formatExperienceIcon(a1.iconUrl, a1.universeId)
    end

    local v1 = resolveWideAssetId(a1.perEntryWideAssetId, a1.game, a1.topicId)

    if not v1 and not a1.placeId then
        return nil
    end

    return formatExperienceThumbnail(v1, a1.placeId, a1.isEmphasized)
end