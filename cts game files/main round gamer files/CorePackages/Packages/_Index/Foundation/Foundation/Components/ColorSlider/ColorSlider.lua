-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorSlider.ColorSlider
-- Decompile time: 5.49 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local Image = require(Foundation.Components.Image)
local InternalSlider = require(Foundation.Components.InternalSlider)
local Knob = require(Foundation.Components.Knob)
local View = require(Foundation.Components.View)
local ColorSliderType = require(Foundation.Enums.ColorSliderType)
local InputSize = require(Foundation.Enums.InputSize)
local Visibility = require(Foundation.Enums.Visibility)
local useBindable = require(Foundation.Utility.useBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u116 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
    ColorSequenceKeypoint.new(0.16666666666666666, Color3.new(1, 1, 0)),
    ColorSequenceKeypoint.new(0.3333333333333333, Color3.new(0, 1, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.new(0, 1, 1)),
    ColorSequenceKeypoint.new(0.6666666666666666, Color3.new(0, 0, 1)),
    ColorSequenceKeypoint.new(0.8333333333333334, Color3.new(1, 0, 1)),
    (ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0))),
})
local u127 = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))})

local function createAlphaGradient(a1) -- Line: 61; types: a1: userdata
    return ColorSequence.new({ColorSequenceKeypoint.new(0, a1), (ColorSequenceKeypoint.new(1, a1))})
end

local u129 = {isDisabled = false, testId = "--foundation-color-slider", type = ColorSliderType.Hue}
u129.baseColor = React.createBinding(Color3.new(1, 1, 1))

return function(a1)
    -- Line: 73
    -- upvalues: withDefaults (val), u129 (val), useTokens (val), useBindable (val), ColorSliderType (val), React (val)
    -- upvalues: Knob (val), InputSize (val), View (val), Image (val), createAlphaGradient (val), u127 (val), u116 (val)
    -- upvalues: InternalSlider (val), withCommonProps (val), Visibility (val)
    local u4 = withDefaults(a1, u129)
    local u6 = useTokens()
    local u9 = useBindable(u4.value)
    local u14 = u4.type == ColorSliderType.Alpha
    local useMemo = React.useMemo
    local v1 = {u14, u9, u4.baseColor}
    local u25 = useMemo(
        function() -- Line: 80; upvalues: u14 (val), React (upval), u4 (val), u9 (val)
            if u14 then
                return (React.joinBindings({baseColor = u4.baseColor, value = u9}):map(function(a1) -- Line: 83
                    return {Color3 = a1.baseColor, Transparency = 1 - a1.value}
                end))
            end

            return (u9:map(function(a1) -- Line: 89; types: a1: number
                return {Transparency = 0, Color3 = Color3.fromHSV(a1, 1, 1)}
            end))
        end,
        v1
    )

    return React.createElement(
        InternalSlider,
        withCommonProps(
            u4,
            {
                isContained = true,
                thumbs = React.useMemo(
                    function() -- Line: 98; upvalues: u9 (val), u4 (val)
                        return {
                            {
                                value = u9:map(function(a1) -- Line: 101; types: a1: number
                                    return (math.clamp(a1, 0, 1))
                                end),
                                testId = ("%*--thumb"):format(u4.testId),
                            },
                        }
                    end,
                    {u9, u4.testId}
                ),
                onValueChanged = React.useCallback(
                    function(a1, a2) -- Line: 109; upvalues: u4 (val); types: a1: number, a2: number
                        if u4.onValueChanged then
                            u4.onValueChanged(a2)
                        end
                    end,
                    {u4.onValueChanged}
                ),
                renderThumb = React.useCallback(
                    function(a1, a2)
                        -- Line: 116
                        -- upvalues: React (upval), Knob (upval), InputSize (upval), u25 (val), u6 (val), u4 (val)
                        -- types: a1: number
                        return React.createElement(
                            Knob,
                            {
                                hasShadow = true,
                                size = InputSize.Medium,
                                style = u25,
                                stroke = {
                                    Color = u6.Color.System.Contrast.Color3,
                                    Thickness = u6.Stroke.Thicker,
                                    Transparency = u6.Color.System.Contrast.Transparency,
                                },
                                testId = ("%*--knob"):format(u4.testId),
                            }
                        )
                    end,
                    {u25, u4.testId, u6}
                ),
                size = InputSize.Medium,
                isDisabled = u4.isDisabled,
                knobVisibility = Visibility.Always,
                onDragStarted = u4.onDragStarted,
                onDragEnded = u4.onDragEnded,
            }
        ),
        {
            Track = if not u14 then
                React.createElement(
                    View,
                    {
                        tag = "size-full-400 position-center-center anchor-center-center radius-circle",
                        backgroundStyle = u6.Color.Extended.White.White_100,
                        testId = ("%*--track"):format(u4.testId),
                    },
                    {
                        Gradient = React.createElement(
                            "UIGradient",
                            {Color = u116}
                        ),
                    }
                )
            else
                React.createElement(
                    View,
                    {
                        tag = "size-full-400 position-center-center anchor-center-center radius-circle",
                        ClipsDescendants = true,
                        testId = ("%*--track"):format(u4.testId),
                    },
                    {
                        Checkerboard = React.createElement(
                            Image,
                            {
                                Image = "component_assets/checkerboard_12",
                                tag = "size-full",
                                ZIndex = 1,
                                ScaleType = Enum.ScaleType.Tile,
                                TileSize = UDim2.fromOffset(u6.Size.Size_400, u6.Size.Size_400),
                                cornerRadius = UDim.new(1, 0),
                            }
                        ),
                        GradientOverlay = React.createElement(
                            View,
                            {
                                tag = "size-full",
                                ZIndex = 2,
                                backgroundStyle = {Transparency = 0, Color3 = Color3.new(1, 1, 1)},
                                cornerRadius = UDim.new(1, 0),
                            },
                            {
                                Gradient = React.createElement(
                                    "UIGradient",
                                    {
                                        Color = u4.baseColor:map(createAlphaGradient),
                                        Transparency = u127,
                                    }
                                ),
                            }
                        ),
                    }
                ),
        }
    )
end