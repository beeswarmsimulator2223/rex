-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Overlays.getValidTileBadges
-- Decompile time: 1.96 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local mutedError = require(Parent.Loggers).mutedError
local flaggedMutedError = require(Parent.Loggers).flaggedMutedError

require(GameTile.GameTileTypes)

local TileBadgePositionCalculators = require(GameTile.GameTileConstants).TileBadgePositionCalculators

local function isValidTileBadgePosition(a1)
    -- Line: 13
    -- upvalues: TileBadgePositionCalculators (val), flaggedMutedError (val)
    local v1

    if not (TileBadgePositionCalculators[a1] ~= nil) then
        flaggedMutedError("GameTileOverlayBadgeInvalidPositionError", (("Unsupported game tile badge position: %*"):format(a1)))
    end

    return v1
end

return function(a1)
    -- Line: 26
    -- upvalues: TileBadgePositionCalculators (val), flaggedMutedError (val), mutedError (val)
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if not (TileBadgePositionCalculators[i] ~= nil) then
            flaggedMutedError("GameTileOverlayBadgeInvalidPositionError", (("Unsupported game tile badge position: %*"):format(i)))
        end

        if v1 and #j > 0 then
            v1 = j[1]

            if not v1.tileBadgeType or not v1.analyticsId then
                mutedError("Invalid tile badge metadata.")
            else
                v2 = {j[1]}
                v3[i] = v2
            end
        end
    end

    return v3
end