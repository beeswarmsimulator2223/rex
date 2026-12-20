-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Overlays.GameTileThumbnailBadges
-- Decompile time: 5.08 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local flaggedMutedError = require(Parent.Loggers).flaggedMutedError
local useTokens = require(Parent.Foundation).Hooks.useTokens
local React = require(Parent.React)
local GameTileConstants = require(GameTile.GameTileConstants)
local GameTileOverlayBadge = require(GameTile.Overlays.GameTileOverlayBadge)

require(GameTile.GameTileTypes)

local TileBadgeIconNamesByType = GameTileConstants.TileBadgeIconNamesByType
local TileBadgeComponentTypeValues = GameTileConstants.TileBadgeComponentTypeValues

local function getBadgeStyleOptions(a1, a2)
    -- Line: 20
    -- upvalues: TileBadgeComponentTypeValues (val), flaggedMutedError (val)
    local v1 = {}
    v1[TileBadgeComponentTypeValues.Pill] = {
        backgroundColorStyle = a1.Color.Extended.White.White_90,
        contentColorStyle = a1.LightMode.Content.Emphasis,
        cornerRadius = UDim.new(1, 0),
        verticalPadding = a1.Size.Size_150,
    }
    v1[TileBadgeComponentTypeValues.RoundedRectangle] = {
        backgroundColorStyle = a1.Color.Extended.Black.Black_90,
        contentColorStyle = a1.DarkMode.Content.Emphasis,
        cornerRadius = UDim.new(0.2, 0),
        verticalPadding = a1.Size.Size_100,
    }
    local v2 = a2 and v1[a2]

    if a2 ~= nil and not v2 then
        flaggedMutedError("GameTileOverlayBadgeInvalidComponentTypeError", (("Unsupported game tile badge component type: %*"):format(a2)))
    end

    return v2 or v1[TileBadgeComponentTypeValues.Pill]
end

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: useTokens (val), React (val), GameTileConstants (val), flaggedMutedError (val)
    -- upvalues: TileBadgeIconNamesByType (val), GameTileOverlayBadge (val), getBadgeStyleOptions (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = useTokens()
    local u145 = a1.padding or v8.Padding.Medium
    local v9, u15 = React.useBinding(0)
    local v10 = {u145}
    local v11 = React.useCallback(
        function(a1) -- Line: 56; upvalues: u15 (val), u145 (ref)
            u15(a1.AbsoluteSize.X - u145 * 2)
        end,
        v10
    )
    local v12 = {}
    local v13 = nil
    local v14 = nil

    for i, j in a1.tileBadgesByPosition, v13, v14 do
        v1 = nil
        v2 = nil
        v3 = GameTileConstants.TileBadgePositionCalculators[i]

        if not v3 then
            flaggedMutedError("GameTileOverlayBadgeInvalidPositionError", (("Unsupported game tile badge position: %*"):format(i)))
        else
            v4, v5 = v3(u145)
            v1 = v4
            v2 = v5
        end

        if #j > 0 then
            v4 = j[1]

            if v4.icons and #v4.icons > 0 then
                for k, n in v4.icons do
                    v7 = TileBadgeIconNamesByType[n]

                    if not v7 then
                        warn((("Unsupported game tile badge icon type: %*"):format(n)))
                    else
                        table.insert(
                            {},
                            v7
                        )
                    end
                end
            end

            v6 = i .. "TileBadge"
            v12[v6] = (React.createElement(
                GameTileOverlayBadge,
                {
                    Position = v1,
                    AnchorPoint = v2,
                    maxWidthBinding = v9,
                    icons = nil,
                    text = v4.text,
                    styleOptions = getBadgeStyleOptions(v8, v4.tileBadgeComponentType),
                }
            ))
        end
    end

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            [React.Change.AbsoluteSize] = v11,
        },
        v12
    ))
end)