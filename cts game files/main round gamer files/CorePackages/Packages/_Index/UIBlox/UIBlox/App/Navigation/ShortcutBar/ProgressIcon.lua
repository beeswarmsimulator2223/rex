-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.ShortcutBar.ProgressIcon
-- Decompile time: 5.92 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local useStyle = require(Parent_2.Core.Style.useStyle)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local Images = require(Parent_3.UIBlox.App.ImageSet.Images)

require(Parent.ImageSet.ImagesTypes)
require(Parent_2.App.Style.StyleTypes)

local function renderHalfCircle(a1, a2)
    -- Line: 38
    -- upvalues: React (val), ImageSetComponent (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local isLeft = a1.isLeft
    local rotation = a1.rotation
    local progressImage = a1.progressImage
    local IconDefault = a2.Theme.IconDefault
    local Divider = a2.Theme.Divider

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            LayoutOrder = layoutOrder,
            Size = UDim2.fromScale(0.5, 1),
        },
        {
            CircleImage = React.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(2, 1),
                    AnchorPoint = if not isLeft then Vector2.new(0.5, 0) else nil,
                    Image = progressImage,
                },
                {
                    UIGradient = React.createElement(
                        "UIGradient",
                        {
                            Rotation = rotation,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, IconDefault.Color),
                                ColorSequenceKeypoint.new(0.499, IconDefault.Color),
                                ColorSequenceKeypoint.new(0.5, Divider.Color),
                                (ColorSequenceKeypoint.new(1, Divider.Color)),
                            }),
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, IconDefault.Transparency),
                                NumberSequenceKeypoint.new(0.499, IconDefault.Transparency),
                                NumberSequenceKeypoint.new(0.5, Divider.Transparency),
                                (NumberSequenceKeypoint.new(1, Divider.Transparency)),
                            }),
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 79
    -- upvalues: Images (val), useStyle (val), React (val), renderHalfCircle (val), ImageSetComponent (val)
    -- types: a1: table
    local progress = a1.progress
    local isHolding = a1.isHolding
    local iconHolding = if not isHolding then a1.icon else a1.iconHolding
    local v1 = if not isHolding then
        Images["icons/controls/keys/hold_button_assets/hold_Unpressed_RadialFill"]
    else
        Images["icons/controls/keys/hold_button_assets/hold_Pressed_RadialFill"]
    local v2 = if not isHolding then
        Images["icons/controls/keys/hold_button_assets/hold_Unpressed_Arrow"]
    else
        Images["icons/controls/keys/hold_button_assets/hold_Pressed_Arrow"]
    local v3 = useStyle()

    return React.createElement(
        "Frame",
        {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
        {
            Progress = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    ZIndex = 1,
                    Size = UDim2.fromScale(1, 1),
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    Left = renderHalfCircle(
                        {
                            layoutOrder = 1,
                            isLeft = true,
                            progressImage = v1,
                            rotation = React.useMemo(
                                function() -- Line: 87; upvalues: progress (val)
                                    return progress:map(function(a1) -- Line: 88
                                        return (math.clamp((a1 or 0) * 314 + 23, 180, 337))
                                    end)
                                end,
                                {progress}
                            ),
                        },
                        v3
                    ),
                    Right = renderHalfCircle(
                        {
                            layoutOrder = 2,
                            progressImage = v1,
                            rotation = React.useMemo(
                                function() -- Line: 94; upvalues: progress (val)
                                    return progress:map(function(a1) -- Line: 95
                                        return (math.clamp((a1 or 0) * 314 + 23, 23, 180))
                                    end)
                                end,
                                {progress}
                            ),
                        },
                        v3
                    ),
                }
            ),
            Icon = React.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = iconHolding,
                    ImageColor3 = v3.Theme.IconEmphasis.Color,
                    ImageTransparency = React.useMemo(
                        function() -- Line: 101; upvalues: progress (val)
                            return progress:map(function(a1) -- Line: 102; types: a1: number?
                                if a1 then
                                    return (math.clamp(0.8 - a1 * 0.8, 0, 0.8))
                                end

                                return 0
                            end)
                        end,
                        {progress}
                    ),
                }
            ),
            Arrow = React.createElement(
                ImageSetComponent.Label,
                {
                    ImageTransparency = 0,
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.fromScale(0.5, 0),
                    Image = v2,
                    ImageColor3 = v3.Theme.IconEmphasis.Color,
                }
            ),
        }
    )
end