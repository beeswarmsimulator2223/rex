-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SkinColor.SkinColorSlider
-- Decompile time: 6.75 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SkinColorSliderUtils = require(script.Parent.SkinColorSliderUtils)
local getGuiInputPosition = require(script.Parent.getGuiInputPosition)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local u45 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(49, 44, 37)),
    (ColorSequenceKeypoint.new(1, Color3.fromRGB(78, 55, 49))),
})

return function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), u45 (val), React (val), SkinColorSliderUtils (val), getGuiInputPosition (val)
    -- upvalues: View (val), StateLayerAffordance (val)
    -- types: a1: table
    local v1 = useTokens()
    local colorSequence = a1.colorSequence or u45
    local u8 = React.useRef(nil)
    local u13 = React.useRef(a1.value)
    u13.current = a1.value
    local v2 = math.clamp(a1.value, 0, 1)
    local v3 = SkinColorSliderUtils.colorAt(colorSequence, v2)
    local Size_1200 = v1.Size.Size_1200
    local Size_800 = v1.Size.Size_800
    local Color3_2 = v1.Color.Extended.White.White_100.Color3
    local useCallback = React.useCallback
    local v4 = {a1.onValueChanged}
    local u41 = useCallback(
        function(a1_2)
            -- Line: 52
            -- upvalues: u8 (val), getGuiInputPosition (upval), SkinColorSliderUtils (upval), u13 (val), a1 (val)
            -- types: a1_2: userdata
            local current = u8.current

            if current == nil then
                return
            end

            local X = (getGuiInputPosition(a1_2, current)).X
            local v1 = SkinColorSliderUtils.valueFromAbsoluteX(X, current)

            if v1 ~= u13.current then
                a1.onValueChanged(v1)
            end
        end,
        v4
    )

    return React.createElement(
        View,
        {
            tag = "size-full-1200",
            LayoutOrder = a1.LayoutOrder,
            stateLayer = {affordance = StateLayerAffordance.None},
            onStateChanged = React.useCallback(
                function() -- Line: 80
                end,
                {}
            ),
            ref = u8,
        },
        {
            DragDetector = React.createElement(
                "UIDragDetector",
                {
                    DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                    [React.Event.DragStart] = React.useCallback(
                        function(a1, a2) -- Line: 65; upvalues: u41 (val); types: a1: userdata, a2: userdata
                            u41(a2)
                        end,
                        {u41}
                    ),
                    [React.Event.DragContinue] = React.useCallback(
                        function(a1, a2) -- Line: 69; upvalues: u41 (val); types: a1: userdata, a2: userdata
                            u41(a2)
                        end,
                        {u41}
                    ),
                    [React.Event.DragEnd] = React.useCallback(
                        function() -- Line: 73; upvalues: a1 (val), u13 (val)
                            if a1.onDragEnded then
                                a1.onDragEnded(u13.current)
                            end
                        end,
                        {a1.onDragEnded}
                    ),
                }
            ),
            VisualTrack = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 1,
                    Size = UDim2.new(1, 0, 0, Size_800),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundColor3 = Color3_2,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0.5, 0)}
                    ),
                    Gradient = React.createElement(
                        "UIGradient",
                        {Color = colorSequence}
                    ),
                }
            ),
            Knob = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 2,
                    Size = UDim2.fromOffset(Size_1200, Size_1200),
                    AnchorPoint = Vector2.new(v2, 0.5),
                    Position = UDim2.fromScale(v2, 0.5),
                    BackgroundColor3 = v3,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0.5, 0)}
                    ),
                    Stroke = React.createElement(
                        "UIStroke",
                        {
                            Thickness = 4,
                            Color = Color3_2,
                            BorderStrokePosition = Enum.BorderStrokePosition.Center,
                        }
                    ),
                }
            ),
        }
    )
end