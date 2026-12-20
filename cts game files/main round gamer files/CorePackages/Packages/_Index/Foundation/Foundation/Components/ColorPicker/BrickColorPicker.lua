-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorPicker.BrickColorPicker
-- Decompile time: 16.85 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Image = require(Foundation.Components.Image)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local BrickColorConstants = require(Foundation.Components.ColorPicker.BrickColorConstants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local Wrappers = require(Foundation.Utility.Wrappers)
local Connection = Wrappers.Connection
local Signal = Wrappers.Signal

local function calculateGridRadius(a1) -- Line: 49; types: a1: number
    for i = 3, 20, 2 do
        if a1 < i * i - (math.floor(i / 2)) * (math.floor(i / 2) + 1) then
            return i - 2
        end
    end

    return 7
end

local function BottomRowSwatches(a1)
    -- Line: 71
    -- upvalues: React (val), Signal (val), Connection (val), Image (val), View (val)
    -- types: a1: table
    local u4, u5 = React.useState(0)
    local u9 = React.useRef(nil)
    local v1 = {u4}

    React.useEffect(
        function() -- Line: 75; upvalues: u9 (val), u4 (val), u5 (val), Signal (upval), Connection (upval)
            local current = u9.current

            if not current then
                return
            end

            local v1 = math.round(current.AbsoluteSize.X)

            if v1 ~= u4 then
                u5(v1)
            end

            local u18 = Signal.Connect(
                current:GetPropertyChangedSignal("AbsoluteSize"),
                function() -- Line: 84; upvalues: u5 (upval), current (val)
                    u5((math.round(current.AbsoluteSize.X)))
                end
            )

            return function() -- Line: 87; upvalues: Connection (upval), u18 (val)
                Connection.Disconnect(u18)
            end
        end,
        v1
    )

    local v2 = {}

    if u4 > 0 then
        local v3, v4
        local v5 = #a1.colors
        v1 = u4 - a1.paddingHorizontal * 2
        local v6 = math.floor(v1 / v5)
        local v7 = a1.paddingHorizontal + math.floor((v1 - v6 * (v5 - 1)) / 2)

        for i, v in ipairs(a1.colors) do
            v3 = v7 + v6 * (i - 1)
            v4 = ("Swatch_%*"):format(i)
            v2[v4] = (React.createElement(
                Image,
                {
                    Image = "component_assets/hexagon_24",
                    Size = UDim2.fromOffset(a1.swatchWidth, a1.swatchHeight),
                    Position = UDim2.fromOffset(v3, a1.swatchCenterY),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    imageStyle = {Color3 = v.Color},
                }
            ))
        end
    end

    return React.createElement(
        View,
        {tag = "size-full", ref = u9},
        v2
    )
end

return function(a1)
    -- Line: 122
    -- upvalues: useTokens (val), React (val), BrickColorConstants (val), calculateGridRadius (val), Image (val)
    -- upvalues: View (val), withCommonProps (val), StateLayerAffordance (val), BottomRowSwatches (val)
    local u2 = useTokens()
    local Size_200 = u2.Size.Size_200
    local Size_350 = u2.Size.Size_350
    local Size_400 = u2.Size.Size_400
    local Size_100 = u2.Size.Size_100
    local Size_350_2 = u2.Size.Size_350
    local Size_400_2 = u2.Size.Size_400
    local Size_200_2 = u2.Size.Size_200
    local u21 = React.useMemo(
        function() -- Line: 134; upvalues: BrickColorConstants (upval)
            return BrickColorConstants.MAIN
        end,
        {}
    )
    local u26 = React.useMemo(
        function() -- Line: 138; upvalues: BrickColorConstants (upval)
            return BrickColorConstants.BOTTOM
        end,
        {}
    )
    local u31 = React.useMemo(
        function() -- Line: 142; upvalues: calculateGridRadius (upval), u21 (val)
            local v1 = calculateGridRadius(#u21)

            if not (v1 < 3) then
                return v1
            end

            warn("BrickColorPicker: Calculated grid radius is too small, falling back to minimum")

            return 3
        end,
        {}
    )
    local useMemo_4 = React.useMemo
    local v1 = {u31, Size_200, u21, u26, u2.Size.Size_100, u2.Size.Size_50}
    local u44, u45 = useMemo_4(
        function() -- Line: 153; upvalues: u31 (val), Size_200 (val), u21 (val), Size_350 (val), Size_400 (val)
            local v1, v2, v3, v4
            local v5 = {}
            local v6 = 1
            local v7 = u31
            local v8 = Size_200 + 1
            local v9 = math.round(v8 * 1.5)
            local v10 = v7 - 1

            for i = 0, v10 do
                v4 = 2 * v7 - 1 - 1

                for j = 0, v4 do
                    v1 = math.abs((math.floor(v7 / 2)) - i)
                    v2 = (math.floor((2 * v7 - 1) / 2)) - j

                    if v1 + math.abs(v2) < v7 and i % 2 == j % 2 and v6 <= #u21 then
                        v2 = Size_200 * j
                        v3 = if not v9 then math.round(v8 * 1.5 * i) else v9 * i

                        table.insert(
                            v5,
                            {brickColor = u21[v6], x = v2, y = v3}
                        )

                        v6 = v6 + 1
                    end
                end
            end

            v10 = (1 / 0)
            local v11 = (-1 / 0)
            local v12 = (1 / 0)
            v4 = (-1 / 0)

            for k, n in v5 do
                v10 = math.min(v10, n.x - Size_350 / 2)
                v11 = math.max(v11, n.x + Size_350 / 2)
                v12 = math.min(v12, n.y - Size_400 / 2)
                v4 = math.max(v4, n.y + Size_400 / 2)
            end

            return v5, {
                width = v11 - v10,
                height = v4 - v12,
                offset = Vector2.new(v10, v12),
            }
        end,
        v1
    )
    local useCallback = React.useCallback
    local v2 = {u44, u45, Size_200, a1.onBrickColorChanged, a1.onColorChanged}
    v1 = useCallback(
        function(a1_2, a2)
            -- Line: 207
            -- upvalues: u45 (val), u44 (val), Size_200 (val), a1 (val)
            -- types: a1_2: userdata, a2: userdata
            if a2.UserInputType == Enum.UserInputType.MouseButton1 then
                local v1
                local v2 = nil
                local v3 = (1 / 0)
                local v4 = a2.Position.X - a1_2.AbsolutePosition.X
                local v5 = a2.Position.Y - a1_2.AbsolutePosition.Y
                local v6 = v4 + u45.offset.X
                local v7 = v5 + u45.offset.Y

                for i, j in u44 do
                    v1 = (v6 - j.x) ^ 2 + (v7 - j.y) ^ 2

                    if v1 < v3 then
                        v3 = v1
                        v2 = j
                    end
                end

                if v2 and v3 < Size_200 * Size_200 then
                    a1.onBrickColorChanged(v2.brickColor)

                    if a1.onColorChanged then
                        a1.onColorChanged(v2.brickColor.Color)
                    end
                end
            end
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {u26, a1.onBrickColorChanged, a1.onColorChanged}
    local v4 = useCallback_2(
        function(a1_2, a2)
            -- Line: 233
            -- upvalues: Size_100 (val), u26 (val), a1 (val)
            -- types: a1_2: userdata, a2: userdata
            if a2.UserInputType == Enum.UserInputType.MouseButton1 then
                local v1 = a2.Position.X - a1_2.AbsolutePosition.X
                local v2 = a1_2.AbsoluteSize.X - 2 * Size_100
                local v3 = v1 - Size_100

                if v3 >= 0 and v3 <= v2 then
                    local v4 = u26[(math.clamp(math.floor(v3 / v2 * #u26) + 1, 1, #u26))]
                    a1.onBrickColorChanged(v4)

                    if a1.onColorChanged then
                        a1.onColorChanged(v4.Color)
                    end
                end
            end
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {u45.offset.X, u45.offset.Y, Size_350, Size_400, u2}
    local u75 = useCallback_3(
        function(a1, a2)
            -- Line: 252
            -- upvalues: u45 (val), React (upval), Image (upval), Size_350 (val), Size_200_2 (val), Size_400 (val)
            -- upvalues: u2 (val)
            -- types: a1: table, a2: boolean
            local v1 = UDim2.fromOffset(a1.x - u45.offset.X, a1.y - u45.offset.Y)
            local v2 = {}

            if a2 then
                v2.outline = React.createElement(
                    Image,
                    {
                        Image = "component_assets/hexagon_24",
                        ZIndex = 1,
                        Size = UDim2.fromOffset(Size_350 + Size_200_2, Size_400 + Size_200_2),
                        Position = v1,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        imageStyle = u2.Color.System.Emphasis,
                    }
                )
            end

            v2.hexagon = React.createElement(
                Image,
                {
                    Image = "component_assets/hexagon_24",
                    ZIndex = 2,
                    Size = UDim2.fromOffset(Size_350, Size_400),
                    Position = v1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    imageStyle = {Color3 = a1.brickColor.Color},
                }
            )

            return v2
        end,
        v5
    )

    return React.createElement(
        View,
        withCommonProps(
            a1,
            {tag = "col align-x-center gap-small size-full-0 auto-y"}
        ),
        {
            ColorGrid = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(u45.width, u45.height),
                    onActivated = v1,
                    stateLayer = {affordance = StateLayerAffordance.None},
                },
                (React.useCallback(
                    function() -- Line: 292; upvalues: a1 (val), u44 (val), u75 (val)
                        local v1
                        local v2 = {}
                        local v3 = a1.selectedColor and a1.selectedColor:getValue() or nil
                        local v4 = nil
                        local v5 = nil

                        for i, j in u44, v4, v5 do
                            v1 = false

                            if v3 ~= nil then
                                v1 = v3 == j.brickColor.Color
                            end

                            for k, n in (u75(j, v1)) do
                                v2[("%*_%*"):format(k, i)] = n
                            end
                        end

                        return v2
                    end,
                    {a1.selectedColor}
                )())
            ),
            BottomRow = React.createElement(
                View,
                {
                    tag = "stroke-standard stroke-muted radius-circle bg-surface-100",
                    LayoutOrder = 2,
                    Size = UDim2.new(1, -u2.Size.Size_400, 0, u2.Size.Size_500),
                    onActivated = v4,
                    stateLayer = {affordance = StateLayerAffordance.None},
                },
                {
                    Swatches = React.createElement(
                        BottomRowSwatches,
                        {
                            colors = u26,
                            paddingHorizontal = Size_100,
                            swatchWidth = Size_350_2,
                            swatchHeight = Size_400_2,
                            swatchCenterY = u2.Size.Size_250,
                        }
                    ),
                }
            ),
        }
    )
end