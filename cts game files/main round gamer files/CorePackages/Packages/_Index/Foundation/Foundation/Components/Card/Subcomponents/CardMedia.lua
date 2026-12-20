-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.Subcomponents.CardMedia
-- Decompile time: 5.74 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)

require(Foundation.Enums.ControlState)
require(Foundation.Enums.MediaScrimType)

local MediaScrim = require(script.Parent.MediaScrim)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local cardMediaLayout = require(script.Parent.Parent.cardMediaLayout)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 39
    -- upvalues: useTokens (val), React (val), getStateLayerStyle (val), cardMediaLayout (val), CardMediaPlacement (val)
    -- upvalues: Image (val), MediaScrim (val), View (val)
    -- types: a1: table
    local u2 = useTokens()
    local u6, u7 = React.useBinding(1)
    local useMemo = React.useMemo
    local v1 = {a1.bodyAbsoluteSize, u6}
    local v2 = useMemo(
        function() -- Line: 42; upvalues: React (upval), a1 (val), u6 (val)
            return React.joinBindings({size = a1.bodyAbsoluteSize, scale = u6}):map(function(a1)
                -- Line: 44
                -- types: a1: table
                return UDim2.fromOffset(a1.size.X / a1.scale, a1.size.Y / a1.scale)
            end)
        end,
        v1
    )
    local v3 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u7 (val); types: a1: userdata
            if 0 < a1.AbsoluteSize.X then
                u7(a1.AbsoluteSize.X / 100)
            end
        end,
        {}
    )
    local useMemo_2 = React.useMemo
    local v4 = {a1.controlState, u2}
    v1 = useMemo_2(
        function() -- Line: 53; upvalues: a1 (val), getStateLayerStyle (upval), u2 (val)
            if a1.controlState then
                return (a1.controlState:map(function(a1) -- Line: 55; upvalues: getStateLayerStyle (upval), u2 (upval)
                    return getStateLayerStyle(u2, nil, a1)
                end))
            end

            return nil
        end,
        v4
    )
    local v5 = nil
    v4 = nil
    local v6 = nil

    if cardMediaLayout.isSidePlacement(a1.placement) then
        v5 = UDim2.new(0, a1.width, if not a1.isFillHeight then 0 else 1, 0)
        v4 = {MaxSize = Vector2.new(a1.width, (1 / 0))}
        v6 = {
            FlexMode = Enum.UIFlexMode.Shrink,
            ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
        }
    elseif a1.placement ~= CardMediaPlacement.Background then
        v5 = UDim2.new(1, 0, 0, a1.bottomHeight)
    end

    local v7 = React.createElement(
        Image,
        {
            Image = a1.image,
            ScaleType = Enum.ScaleType.Crop,
            tag = a1.tag,
            Size = v5,
            sizeConstraint = v4,
            flexItem = v6,
            LayoutOrder = if a1.placement ~= CardMediaPlacement.Start then 2 else 0,
            testId = ("%*--image"):format(a1.testId),
        },
        if a1.placement ~= CardMediaPlacement.Background then
            nil
        else
            {
                MediaScrim = React.createElement(
                    MediaScrim,
                    {
                        scrimType = a1.scrimType,
                        tag = a1.tag,
                        testId = ("%*--media-scrim"):format(a1.testId),
                    }
                ),
            }
    )

    if a1.placement ~= CardMediaPlacement.Background then
        return v7
    end

    return React.createElement(
        View,
        {ZIndex = 0, Size = v2},
        {
            Reference = React.createElement(
                View,
                {
                    Size = UDim2.fromOffset(100, 0),
                    onAbsoluteSizeChanged = v3,
                    testId = ("%*--scale-reference"):format(a1.testId),
                }
            ),
            Image = v7,
            StateLayer = if not v1 then
                nil
            else
                React.createElement(
                    View,
                    {
                        ZIndex = 2,
                        tag = a1.tag,
                        backgroundStyle = v1,
                        testId = ("%*--state-layer"):format(a1.testId),
                    }
                ),
        }
    )
end