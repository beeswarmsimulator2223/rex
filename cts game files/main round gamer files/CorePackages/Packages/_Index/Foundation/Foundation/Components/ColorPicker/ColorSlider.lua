-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorPicker.ColorSlider
-- Decompile time: 7.29 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local Image = require(Foundation.Components.Image)
local Knob = require(Foundation.Components.Knob)
local Slider = require(Foundation.Components.Slider)
local View = require(Foundation.Components.View)
local ColorSliderType = require(Foundation.Enums.ColorSliderType)
local InputSize = require(Foundation.Enums.InputSize)
local SliderVariant = require(Foundation.Enums.SliderVariant)
local Visibility = require(Foundation.Enums.Visibility)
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

local function createAlphaGradient(a1) -- Line: 44
    return ColorSequence.new({ColorSequenceKeypoint.new(0, a1), (ColorSequenceKeypoint.new(1, a1))})
end

local u118 = {sliderType = ColorSliderType.Hue}
u118.baseColor = React.createBinding(Color3.new(1, 1, 1))

return function(a1)
    -- Line: 56
    -- upvalues: withDefaults (val), u118 (val), useTokens (val), ColorSliderType (val), u116 (val)
    -- upvalues: createAlphaGradient (val), React (val), Slider (val), InputSize (val), SliderVariant (val)
    -- upvalues: Visibility (val), Knob (val), View (val), withCommonProps (val), Image (val)
    local v1 = withDefaults(a1, u118)
    local v2 = useTokens()
    local sliderType = v1.sliderType
    local value = v1.value
    local onValueChanged = v1.onValueChanged
    local v3 = if sliderType ~= ColorSliderType.Hue then
        v1.baseColor:map(createAlphaGradient)
    else
        u116
    local v4 = nil
    local v5 = nil

    if sliderType == ColorSliderType.Hue then
        v4 = value:map(function(a1) -- Line: 71
            return {Transparency = 0, Color3 = Color3.fromHSV(a1, 1, 1)}
        end)
    elseif sliderType == ColorSliderType.Alpha then
        v5 = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))})
        v4 = React.joinBindings({baseColor = v1.baseColor, value = value}):map(function(a1) -- Line: 82
            return {Color3 = a1.baseColor, Transparency = 1 - a1.value}
        end)
    end

    local v6 = sliderType == ColorSliderType.Alpha
    local v7 = React.createElement(
        Slider,
        {
            isContained = true,
            value = value,
            onValueChanged = onValueChanged,
            onDragStarted = v1.onDragStarted,
            onDragEnded = v1.onDragEnded,
            size = InputSize.Medium,
            variant = SliderVariant.Utility,
            width = UDim.new(1, 0),
            knobVisibility = Visibility.Always,
            knob = React.createElement(
                Knob,
                {
                    hasShadow = true,
                    size = InputSize.Small,
                    style = v4,
                    stroke = {
                        Color = v2.Color.System.Contrast.Color3,
                        Thickness = v2.Stroke.Thicker,
                        Transparency = v2.Color.System.Contrast.Transparency,
                    },
                }
            ),
        }
    )

    if v6 then
        return React.createElement(
            View,
            withCommonProps(
                v1,
                {tag = "size-full-300"}
            ),
            {
                Background = React.createElement(
                    View,
                    {
                        tag = "size-full stroke-standard stroke-emphasis radius-circle",
                        ClipsDescendants = true,
                        ZIndex = 1,
                    },
                    {
                        Checkerboard = React.createElement(
                            Image,
                            {
                                Image = "component_assets/checkerboard_12",
                                tag = "size-full",
                                ZIndex = 1,
                                ScaleType = Enum.ScaleType.Tile,
                                TileSize = UDim2.fromOffset(v2.Size.Size_300, v2.Size.Size_300),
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
                                    {Color = v3, Transparency = v5}
                                ),
                            }
                        ),
                    }
                ),
                SliderContainer = React.createElement(
                    View,
                    {tag = "row align-y-center size-full", ZIndex = 2},
                    {Slider = v7}
                ),
            }
        )
    end

    return React.createElement(
        View,
        withCommonProps(
            v1,
            {
                tag = "row align-y-center size-full-300 stroke-standard stroke-emphasis radius-circle",
                backgroundStyle = v2.Color.Extended.White.White_100,
            }
        ),
        {
            Gradient = React.createElement(
                "UIGradient",
                {Color = v3}
            ),
            Slider = v7,
        }
    )
end