-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Grid.Grid
-- Decompile time: 3.18 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Breakpoint = require(Foundation.Enums.Breakpoint)
local GridStyleSheet = require(script.Parent.GridStyleSheet)
local React = require(Parent.React)

require(Foundation.Providers.Responsive.ResponsiveContext)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getGridMetrics = require(Foundation.Utility.getGridMetrics)
local useBreakpoint = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local useResponsive = require(Foundation.Providers.Responsive.useResponsive)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u54 = {
    [Enum.ItemLineAlignment.Start] = "items-start",
    [Enum.ItemLineAlignment.Center] = "items-center",
    [Enum.ItemLineAlignment.End] = "items-end",
}
local u61 = {
    tag = "size-full-0 auto-y",
    Wraps = true,
    testId = "--foundation-grid",
    align = Enum.ItemLineAlignment.Start,
    SortOrder = Enum.SortOrder.LayoutOrder,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 49
        -- upvalues: withDefaults (val), u61 (val), useResponsive (val), React (val), useBreakpoint (val)
        -- upvalues: getGridMetrics (val), Breakpoint (val), u54 (val), View (val), withCommonProps (val)
        -- upvalues: GridStyleSheet (val)
        local v1 = withDefaults(a1, u61)
        local v2 = useResponsive()
        local v3, v4 = React.useState(nil)
        local v5, v6 = useBreakpoint(v3)
        local v7 = getGridMetrics(v2.config, v5, v6.X)
        local v8 = v2.config.breakpoint.widths[Breakpoint.XLarge]

        return React.createElement(
            View,
            withCommonProps(
                v1,
                {tag = v1.tag, ref = a2}
            ),
            {
                GridMeasure = React.createElement(
                    View,
                    {tag = "size-full-0", ref = v4},
                    {
                        GridMeasureSizeConstraint = React.createElement(
                            "UISizeConstraint",
                            {MaxSize = Vector2.new(v8, (1 / 0))}
                        ),
                    }
                ),
                GridAlignment = React.createElement(
                    View,
                    {tag = ("col flex-x-fill size-full-0 auto-y %*"):format(u54[v1.align])},
                    {
                        GridStyleSheet = React.createElement(
                            GridStyleSheet,
                            {breakpoint = v5, containerWidth = v6.X}
                        ),
                        Grid = React.createElement(
                            View,
                            {
                                tag = "auto-y",
                                Size = UDim2.fromOffset(v6.X, 0),
                                layout = {
                                    Padding = if v1.Wraps then nil else UDim.new(0, v7.gutterWidth),
                                    SortOrder = v1.SortOrder,
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalFlex = if not v1.Wraps then
                                        nil
                                    else
                                        Enum.UIFlexAlignment.SpaceBetween,
                                    Wraps = v1.Wraps,
                                },
                            },
                            {
                                GridSizeConstraint = React.createElement(
                                    "UISizeConstraint",
                                    {MaxSize = Vector2.new(v8, (1 / 0))}
                                ),
                                GridMargin = React.createElement(
                                    "UIPadding",
                                    {
                                        PaddingLeft = UDim.new(0, v7.margin),
                                        PaddingRight = UDim.new(0, v7.margin),
                                    }
                                ),
                            },
                            v1.children
                        ),
                    }
                ),
            }
        )
    end)
)