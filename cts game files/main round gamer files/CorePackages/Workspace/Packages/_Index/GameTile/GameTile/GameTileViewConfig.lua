-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.GameTileViewConfig
-- Decompile time: 4.76 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent

require(Parent.Style)
require(Parent.Foundation)

local memoize = (require(Parent.AppCommonLib)).memoize
require(GameTile.GameTileTypes)

local FFlagLuaAppUnifyPlayButtonTile = require(Parent.SharedFlags).FFlagLuaAppUnifyPlayButtonTile
local FFlagLuaAppUnifyPlayButtonTileIxp = require(Parent.SharedFlags).FFlagLuaAppUnifyPlayButtonTileIxp
local GameTileExperimentation = require(GameTile.GameTileExperimentation)
local u35 = memoize(function(a1, a2, a3, a4, a5, a6)
    -- Line: 68
    -- upvalues: FFlagLuaAppUnifyPlayButtonTileIxp (val), GameTileExperimentation (val)
    -- upvalues: FFlagLuaAppUnifyPlayButtonTile (val)
    -- types: a2: number?, a3: number?, a5: boolean?, a6: number?
    local v1
    local v2 = if not FFlagLuaAppUnifyPlayButtonTileIxp then
        nil
    else
        GameTileExperimentation.getIsPlayButtonMigrationEnabled()

    if a4 and a5 then
        v1 = {
            paddingAboveMetadata = 0,
            footerTopPadding = a4.Gap.Medium,
            titleHeight = (a3 or 1) * (a4.Size.Size_500 + (a2 or 0)),
            metadataHeight = (a6 or 1) * (a4.Size.Size_500 + (a2 or 0)),
            footerBottomPadding = a4.Gap.Medium,
        }
        local Size_1000 = if not FFlagLuaAppUnifyPlayButtonTile then
            a4.Size.Size_900
        else
            if not FFlagLuaAppUnifyPlayButtonTileIxp then
                a4.Size.Size_1000
            else
                if not v2 then a4.Size.Size_900 else a4.Size.Size_1000
        v1.playButtonHeight = Size_1000

        return v1
    end

    v1 = {paddingAboveMetadata = 0}
    v1.footerTopPadding = a1.Size.Size_300
    v1.titleHeight = (a3 or 1) * (a1.Size.Size_500 + (a2 or 0))
    v1.metadataHeight = (a6 or 1) * (a1.Size.Size_500 + (a2 or 0))
    v1.footerBottomPadding = a1.Size.Size_300
    local Size_1000_2 = if not FFlagLuaAppUnifyPlayButtonTile then
        a1.Size.Size_900
    else
        if not FFlagLuaAppUnifyPlayButtonTileIxp then
            a1.Size.Size_1000
        else
            if not v2 then a1.Size.Size_900 else a1.Size.Size_1000
    v1.playButtonHeight = Size_1000_2

    return v1
end)

return {
    getTileHeight = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
        -- Line: 144
        -- upvalues: u35 (val)
        -- types: a2: number, a4: boolean?, a5: boolean?, a6: boolean?, a7: number?, a8: number?, a9: number?
        -- types: a10: number?, a12: boolean?
        local v1 = a2 * (if a3 == "Wide" then 0.5625 else if a3 ~= "Event" then 1 else 0.5625)
        local v2 = u35(a1, a7, a9, a11, a12, a10)
        local footerTopPadding = v2.footerTopPadding

        if not a6 then
            footerTopPadding = footerTopPadding + v2.titleHeight
        end

        if not a5 then
            footerTopPadding = footerTopPadding + (v2.paddingAboveMetadata + v2.metadataHeight)
        end

        if a4 then
            footerTopPadding = footerTopPadding + v2.footerBottomPadding
        end

        if a8 then
            footerTopPadding = footerTopPadding + a8
        end

        return v1 + footerTopPadding
    end,
    getFooterHeight = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
        -- Line: 107
        -- upvalues: u35 (val)
        -- types: a2: boolean?, a3: boolean?, a4: boolean?, a5: number?, a6: number?, a7: number?, a9: boolean?
        -- types: a10: number?
        local v1 = u35(a1, a5, a7, a8, a9, a10)
        local footerTopPadding = v1.footerTopPadding

        if not a4 then
            footerTopPadding = footerTopPadding + v1.titleHeight
        end

        if not a3 then
            footerTopPadding = footerTopPadding + (v1.paddingAboveMetadata + v1.metadataHeight)
        end

        if a2 then
            footerTopPadding = footerTopPadding + v1.footerBottomPadding
        end

        if a6 then
            footerTopPadding = footerTopPadding + a6
        end

        return footerTopPadding
    end,
    getImageAspectRatio = function(a1) -- Line: 22
        if a1 ~= "Wide" and a1 ~= "Event" then
            return 1
        end

        return 1.7777777777777777
    end,
    getInverseImageAspectRatio = function(a1) -- Line: 30
        if a1 ~= "Wide" and a1 ~= "Event" then
            return 1
        end

        return 0.5625
    end,
    getElementSizes = u35,
    getContainmentSidePadding = function(a1, a2, a3) -- Line: 38
        if a3 then
            if a2 ~= "Wide" and a2 ~= "Event" then
                return a3.Size.Size_150
            end

            return a3.Padding.Medium
        end

        if a2 ~= "Wide" and a2 ~= "Event" then
            return a1.Size.Size_150
        end

        return a1.Size.Size_300
    end,
}