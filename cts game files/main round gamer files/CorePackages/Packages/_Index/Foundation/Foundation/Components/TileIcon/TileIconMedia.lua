-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.TileIcon.TileIconMedia
-- Decompile time: 4.47 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Parent.BuilderIcons)
require(Foundation.Enums.ControlState)

local Flags = require(Foundation.Utility.Flags)
local Icon = require(Foundation.Components.Icon)
local TileIconIndicator = require(script.Parent.TileIconIndicator)
local View = require(Foundation.Components.View)
local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(function(a1)
    -- Line: 30
    -- upvalues: useTokens (val), Flags (val), React (val), View (val), blendColors (val), getStateLayerStyle (val)
    -- upvalues: Icon (val), TileIconIndicator (val)
    -- types: a1: table
    local v1
    local u2 = useTokens()
    local Size_600 = u2.Size.Size_600
    local Size_1000 = u2.Size.Size_1000
    local Size_1600 = if not Flags.FoundationTileIconMatchHandoff then
        u2.Size.Size_1200
    else
        u2.Size.Size_1600
    local Size_800 = u2.Size.Size_800
    local v2, u20 = React.useBinding(0)
    local v3, u25 = React.useState(false)
    local v4 = nil
    local u36 = nil

    if Flags.FoundationTileIconMatchHandoff then
        local v5
        v1, v5 = React.useState(false)
        v4 = v1
        u36 = v5
    end

    local v6 = {Size_1600, Size_800}
    v1 = React.useCallback(
        function(a1)
            -- Line: 47
            -- upvalues: u20 (val), u25 (val), Size_1600 (val), Flags (upval), u36 (ref), Size_800 (val)
            -- types: a1: userdata
            u20(a1.AbsoluteSize.X)
            u25(a1.AbsoluteSize.X <= Size_1600)

            if Flags.FoundationTileIconMatchHandoff then
                u36(a1.AbsoluteSize.X <= Size_800)
            end
        end,
        v6
    )
    local createElement = React.createElement
    local v7 = {tag = "size-full-full radius-circle"}
    local Shift_200 = if not a1.controlState then
        u2.Color.Shift.Shift_200
    else
        a1.controlState:map(function(a1)
            -- Line: 59
            -- upvalues: blendColors (upval), u2 (val), getStateLayerStyle (upval)
            return blendColors(u2.Color.Shift.Shift_200, getStateLayerStyle(u2, nil, a1))
        end)
    v7.backgroundStyle = Shift_200
    v7.onAbsoluteSizeChanged = v1
    v7.testId = ("%*--circle"):format(a1.testId)
    local v8 = {
        Icon = React.createElement(
            Icon,
            {
                name = a1.icon,
                variant = a1.iconVariant,
                size = v2:map(function(a1)
                    -- Line: 69
                    -- upvalues: Flags (upval), Size_600 (val), Size_1000 (val)
                    -- types: a1: number
                    local v1 = math.round(a1 * 0.4)

                    if Flags.FoundationTileIconMatchHandoff then
                        return v1
                    end

                    return (math.clamp(v1, Size_600, Size_1000))
                end),
                style = u2.Color.Content.Emphasis,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                testId = ("%*--icon"):format(a1.testId),
            }
        ),
    }
    v8.Indicator = if not a1.indicator then
        nil
    else
        React.createElement(
            TileIconIndicator,
            {
                indicator = a1.indicator,
                isCompact = v3,
                isDotOnly = v4 == true,
                testId = a1.testId,
            }
        )

    return (createElement(View, v7, v8))
end)