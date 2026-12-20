-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorPicker.SVPicker
-- Decompile time: 4.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local InputSize = require(Foundation.Enums.InputSize)
local Knob = require(Foundation.Components.Knob)
local View = require(Foundation.Components.View)
local colorUtils = require(Foundation.Components.ColorPicker.colorUtils)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(Foundation.Components.Types)

local u43 = {showSelectionKnob = true}

return function(a1)
    -- Line: 31
    -- upvalues: withDefaults (val), u43 (val), useTokens (val), React (val), colorUtils (val), View (val)
    -- upvalues: withCommonProps (val), Knob (val), InputSize (val)
    local v1 = withDefaults(a1, u43)
    local hue = v1.hue
    local saturation = v1.saturation
    local value = v1.value
    local onChanged = v1.onChanged
    local onDragStarted = v1.onDragStarted
    local onDragEnded = v1.onDragEnded
    local v2 = useTokens()
    local v3 = hue:map(function(a1) -- Line: 40
        return Color3.fromHSV(a1, 1, 1)
    end)
    local u20 = React.useRef(nil)
    local v4 = {onChanged}
    local u26 = React.useCallback(
        function(a1) -- Line: 45; upvalues: u20 (val), colorUtils (upval), onChanged (val); types: a1: userdata
            local current = u20.current

            if not current then
                return
            end

            local v1, v2 = colorUtils.calculateSVFromPosition(a1, current.AbsolutePosition, current.AbsoluteSize)
            onChanged(v1, v2)
        end,
        v4
    )

    return React.createElement(
        View,
        withCommonProps(
            v1,
            {tag = "size-full radius-small", ClipsDescendants = true, ref = u20}
        ),
        {
            DragDetector = React.createElement(
                "UIDragDetector",
                {
                    DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                    [React.Event.DragStart] = React.useCallback(
                        function(a1, a2) -- Line: 57; upvalues: onDragStarted (val), u26 (val); types: a2: userdata
                            if onDragStarted then
                                onDragStarted()
                            end

                            u26(a2)
                        end,
                        {u26, onDragStarted}
                    ),
                    [React.Event.DragContinue] = React.useCallback(
                        function(a1, a2) -- Line: 64; upvalues: u26 (val); types: a2: userdata
                            u26(a2)
                        end,
                        {u26}
                    ),
                    [React.Event.DragEnd] = onDragEnded,
                }
            ),
            Base = React.createElement(
                "Frame",
                {
                    ZIndex = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = v2.Color.Extended.White.White_100.Color3,
                }
            ),
            Saturation = React.createElement(
                "Frame",
                {
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = v3,
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                (NumberSequenceKeypoint.new(1, 0)),
                            }),
                        }
                    ),
                }
            ),
            Value = React.createElement(
                "Frame",
                {
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = v2.Color.Extended.Black.Black_100.Color3,
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {
                            Rotation = 90,
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                (NumberSequenceKeypoint.new(1, 0)),
                            }),
                        }
                    ),
                }
            ),
            Knob = if not v1.showSelectionKnob then
                nil
            else
                React.createElement(
                    Knob,
                    {
                        hasShadow = true,
                        ZIndex = 4,
                        size = InputSize.Medium,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = React.joinBindings({saturation, value}):map(function(a1) -- Line: 122
                            return UDim2.fromScale(a1[1], 1 - a1[2])
                        end),
                        style = React.joinBindings({hue, saturation, value}):map(function(a1) -- Line: 127
                            return {
                                Transparency = 0,
                                Color3 = Color3.fromHSV(a1[1], a1[2], a1[3]),
                            }
                        end),
                        stroke = {
                            Color = v2.Color.System.Contrast.Color3,
                            Thickness = v2.Stroke.Thicker,
                            Transparency = v2.Color.System.Contrast.Transparency,
                        },
                    }
                ),
        }
    )
end