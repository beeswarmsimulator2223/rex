-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Widget.WidgetListItem
-- Decompile time: 1.72 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local RoactGamepad = require(Parent.RoactGamepad)

return (React.forwardRef(function(a1, a2)
    -- Line: 28
    -- upvalues: useDesignTokens (val), React (val), RoactGamepad (val)
    -- types: a1: table
    local v1 = a1.horizontalMargin or 0
    local v2 = useDesignTokens()

    return React.createElement(
        RoactGamepad.Focusable.Frame,
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ref = a2,
            NextSelectionUp = a1.NextSelectionUp,
            NextSelectionDown = a1.NextSelectionDown,
            NextSelectionRight = a1.NextSelectionRight,
            NextSelectionLeft = a1.NextSelectionLeft,
            onFocusGained = a1.onFocusGained,
        },
        {
            GradientBackground = if not a1.hasBackground then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = -1,
                        Size = UDim2.new(1, v1 * 2, 1, 0),
                        Position = UDim2.new(0, -v1, 0, 0),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                    },
                    {
                        Gradient = React.createElement(
                            "UIGradient",
                            {
                                Rotation = 90,
                                Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, v2.Color.Surface.Surface_200.Color3),
                                    (ColorSequenceKeypoint.new(1, v2.Color.Surface.Surface_0.Color3)),
                                }),
                            }
                        ),
                    }
                ),
            WidgetListItemPadding = if not a1.padding then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {
                        PaddingBottom = a1.padding.bottom,
                        PaddingTop = a1.padding.top,
                        PaddingRight = a1.padding.right,
                        PaddingLeft = a1.padding.left,
                    }
                ),
            Widget = React.createElement(React.Fragment, nil, a1.children),
        }
    )
end))