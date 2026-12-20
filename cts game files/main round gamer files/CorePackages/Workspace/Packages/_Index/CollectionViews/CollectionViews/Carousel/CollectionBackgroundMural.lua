-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.CollectionBackgroundMural
-- Decompile time: 1.90 ms

local Parent = script:FindFirstAncestor("CollectionViews").Parent
local React = require(Parent.React)
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local useTokens = require(Parent.Foundation).Hooks.useTokens
local FFlagSduiComponentsUseFoundationTokens = require(Parent.SharedFlags).FFlagSduiComponentsUseFoundationTokens

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: FFlagSduiComponentsUseFoundationTokens (val), useTokens (val), useStyle (val), useDesignTokens (val)
    -- upvalues: React (val)
    -- types: a1: table
    local Color3_2, Color3_3

    if not FFlagSduiComponentsUseFoundationTokens then
        Color3_3 = useStyle().Theme.BackgroundDefault.Color
        Color3_2 = useDesignTokens().Color.Extended.Black.Black_100.Color3
    else
        local v1 = useTokens()
        Color3_2 = v1.Color.Extended.Black.Black_100.Color3
        Color3_3 = v1.Color.Surface.Surface_0.Color3
    end

    return React.createElement(
        "ImageLabel",
        {
            ImageTransparency = 0,
            BackgroundTransparency = 1,
            Image = a1.backgroundMuralUrl,
            Size = a1.containerSizeBinding:map(function(a1) -- Line: 45; types: a1: userdata
                return UDim2.new(1, 0, 0, a1.Y)
            end),
            ZIndex = a1.ZIndex or -1,
            LayoutOrder = a1.LayoutOrder,
            ScaleType = Enum.ScaleType.Crop,
        },
        {
            GradientFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {
                            Rotation = 90,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3_2),
                                (ColorSequenceKeypoint.new(1, Color3_3)),
                            }),
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                (NumberSequenceKeypoint.new(1, 0)),
                            }),
                        }
                    ),
                }
            ),
        }
    )
end)