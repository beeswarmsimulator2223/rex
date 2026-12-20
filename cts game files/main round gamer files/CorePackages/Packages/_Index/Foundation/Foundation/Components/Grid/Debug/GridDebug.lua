-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Grid.Debug.GridDebug
-- Decompile time: 7.18 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Breakpoint = require(Foundation.Enums.Breakpoint)
local GridDebugStyleSheet = require(script.Parent.GridDebugStyleSheet)
local React = require(Parent.React)
local StyleSheetContext = require(Foundation.Providers.Style.StyleSheetContext)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local getGridMetrics = require(Foundation.Utility.getGridMetrics)
local useBreakpoint = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local useResponsive = require(Foundation.Providers.Responsive.useResponsive)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)

local function DebugCol(a1) -- Line: 29; upvalues: React (val), View (val); types: a1: table
    local createElement = React.createElement
    local v1 = {}
    local size = a1.size or UDim2.new(0, a1.width or 0, 1, 0)
    v1.Size = size
    v1.backgroundStyle = a1.backgroundStyle
    v1.LayoutOrder = a1.LayoutOrder
    v1.tag = a1.tag

    return createElement(View, v1)
end

local u56 = {debugTransparency = 0.7}

return function(a1)
    -- Line: 51
    -- upvalues: withDefaults (val), u56 (val), useTokens (val), React (val), useResponsive (val), useBreakpoint (val)
    -- upvalues: getGridMetrics (val), Breakpoint (val), DebugCol (val), View (val), GridDebugStyleSheet (val)
    -- upvalues: Text (val), StyleSheetContext (val)
    -- types: a1: table
    local v1 = withDefaults(a1, u56)
    local v2 = useTokens()
    local v3, v4 = React.useState(nil)
    local v5 = useResponsive()
    local v6, v7 = React.useState(nil)
    local v8, v9 = useBreakpoint(v6)
    local v10 = getGridMetrics(v5.config, v8, v9.X)
    local v11 = v5.config.breakpoint.widths[Breakpoint.XLarge]
    local v12 = {}
    local v13 = {
        [Enum.ItemLineAlignment.Start] = "position-top-left anchor-top-left",
        [Enum.ItemLineAlignment.Center] = "position-top-center anchor-top-center",
        [Enum.ItemLineAlignment.End] = "position-top-right anchor-top-right",
    }
    local v14 = v13[v1.align]
    v13 = v10.full.colCount - 1

    for i = 1, v13 do
        if i < v10.full.colCount then
            table.insert(
                v12,
                (React.createElement(
                    DebugCol,
                    {
                        key = ("DebugCol%*"):format(i),
                        width = v10.gutterWidth,
                        backgroundStyle = {
                            Transparency = 0.5,
                            Color3 = v2.Color.System.Alert.Color3,
                        },
                        LayoutOrder = i,
                    }
                ))
            )
        end
    end

    return React.createElement(
        View,
        {tag = ("size-full-full %*"):format(v14)},
        {
            GridDebugStyleSheet = React.createElement(
                GridDebugStyleSheet,
                {breakpoint = v8, ref = v4}
            ),
            GridDebugMeasureWrapper = React.createElement(
                View,
                {tag = "size-full-0", ref = v7},
                {
                    GridMeasureSizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(v11, (1 / 0))}
                    ),
                }
            ),
            GridDebugMeasure = React.createElement(
                View,
                {
                    Size = UDim2.new(1, 0, 0, 4),
                    backgroundStyle = {
                        Color3 = Color3.fromRGB(255, 0, 0),
                        Transparency = v1.debugTransparency,
                    },
                }
            ),
            GridDebugSizeConstraint = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(v11, (1 / 0))}
            ),
            GridDebugSizeLabel = React.createElement(
                Text,
                {
                    tag = "position-top-center anchor-top-center auto-xy padding-xxsmall text-label-small text-truncate-end bg-over-media-300",
                    Text = ("breakpoint: %*, width: %*, columns: %*, maxWidth: %*, margin: %*, gapWidth: %*"):format(v5.config.breakpoint.shortNames[v8], v9.X, v10.full.colCount, v11, v10.margin, v10.gutterWidth),
                }
            ),
            GridDebug = React.createElement(
                View,
                {
                    tag = "row size-full-full",
                    backgroundStyle = {
                        Color3 = v2.Color.System.Emphasis.Color3,
                        Transparency = v1.debugTransparency,
                    },
                },
                {
                    LeftMargin = React.createElement(
                        DebugCol,
                        {
                            LayoutOrder = 0,
                            width = v10.margin,
                            backgroundStyle = {
                                Color3 = v2.Color.System.Warning.Color3,
                                Transparency = v1.debugTransparency,
                            },
                        }
                    ),
                    Columns = React.createElement(
                        View,
                        {
                            tag = "row flex-x-evenly fill size-0-full",
                            LayoutOrder = 1,
                            backgroundStyle = {
                                Color3 = v2.Color.System.Emphasis.Color3,
                                Transparency = v1.debugTransparency,
                            },
                        },
                        v12
                    ),
                    RightMargin = React.createElement(
                        DebugCol,
                        {
                            LayoutOrder = 2,
                            width = v10.margin,
                            backgroundStyle = {
                                Color3 = v2.Color.System.Warning.Color3,
                                Transparency = v1.debugTransparency,
                            },
                        }
                    ),
                }
            ),
            GridDebugContent = if not v3 then
                nil
            else
                React.createElement(
                    StyleSheetContext.Provider,
                    {value = v3},
                    React.createElement(
                        View,
                        {tag = "size-full-full"},
                        {
                            GridDebugPadding = React.createElement(
                                "UIPadding",
                                {PaddingTop = UDim.new(0, v10.gapHeight * 2)}
                            ),
                            GridDebugChildren = React.createElement(React.Fragment, nil, a1.children),
                        }
                    )
                ),
        }
    )
end