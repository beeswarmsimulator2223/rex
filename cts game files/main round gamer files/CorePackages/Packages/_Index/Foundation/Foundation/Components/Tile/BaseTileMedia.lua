-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tile.BaseTileMedia
-- Decompile time: 3.60 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BaseTileMediaClipping = require(Foundation.Enums.BaseTileMediaClipping)
local TileAspectRatio = require(Foundation.Enums.TileAspectRatio)

require(Foundation.Components.Types)

local getBaseTileMediaCorners = require(script.Parent.getBaseTileMediaCorners)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local mapBindable = require(Foundation.Utility.mapBindable)
local useTokens = require(Foundation.Providers.Style.useTokens)
local u39 = {
    [TileAspectRatio.Ratio1x1] = 1,
    [TileAspectRatio.Ratio16x9] = 1.7777777777777777,
    [TileAspectRatio.Ratio2x3] = 0.6666666666666666,
}
local u49 = UDim2.fromScale(1, 1)

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: useTokens (val), u39 (val), u49 (val), getBaseTileMediaCorners (val), React (val)
    -- upvalues: BaseTileMediaClipping (val), mapBindable (val), getTestIdTag (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = u39[a1.aspectRatio]
    local tileSize_2 = if typeof(a1.tileSize) ~= "UDim2" then nil else a1.tileSize
    local Offset = if tileSize_2 == nil then
        nil
    else
        if tileSize_2.X.Scale ~= 0 then
            nil
        else
            if a1.isSizeConstrained then nil else tileSize_2.X.Offset
    local u27 = if Offset == nil then u49 else UDim2.fromOffset(Offset, Offset / v2)
    local v3 = if a1.maxHeight == nil then
        u27
    else
        a1.maxHeight:map(function(a1) -- Line: 51; upvalues: u27 (val); types: a1: number?
            if a1 ~= nil then
                return (UDim2.new(1, 0, 0, a1))
            end

            return u27
        end)
    local v4 = getBaseTileMediaCorners(v1, a1.isContained)
    local createElement = React.createElement
    local v5 = if a1.clippingStyle ~= BaseTileMediaClipping.Rounded then
        "Frame"
    else
        if a1.content == nil then "Frame" else "CanvasGroup"
    local v6 = {
        BackgroundColor3 = mapBindable(
            a1.backgroundStyle,
            function(a1) -- Line: 60
                return a1.Color3
            end
        ),
        BackgroundTransparency = mapBindable(
            a1.backgroundStyle,
            function(a1) -- Line: 63
                return a1.Transparency
            end
        ),
        BorderSizePixel = 0,
    }
    v6.ClipsDescendants = a1.clippingStyle ~= BaseTileMediaClipping.None
    v6.LayoutOrder = a1.LayoutOrder
    v6.Size = v3
    v6[React.Tag] = (getTestIdTag(a1.testId))
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        TopLeftRadius = v4.TopLeftRadius,
        TopRightRadius = v4.TopRightRadius,
        BottomLeftRadius = v4.BottomLeftRadius,
        BottomRightRadius = v4.BottomRightRadius,
    }
    v8[React.Tag] = (getTestIdTag((("%*--corner"):format(a1.testId))))
    v7.Corner = createElement_2("UICorner", v8)
    v7.AspectRatio = if Offset == nil then
        React.createElement(
            "UIAspectRatioConstraint",
            {
                AspectRatio = v2,
                AspectType = Enum.AspectType.FitWithinMaxSize,
                DominantAxis = Enum.DominantAxis.Width,
            }
        )
    else
        if a1.maxHeight == nil then
            nil
        else
            React.createElement(
                "UIAspectRatioConstraint",
                {
                    AspectRatio = v2,
                    AspectType = Enum.AspectType.FitWithinMaxSize,
                    DominantAxis = Enum.DominantAxis.Width,
                }
            )
    v7.Content = a1.content

    return createElement(v5, v6, v7)
end)