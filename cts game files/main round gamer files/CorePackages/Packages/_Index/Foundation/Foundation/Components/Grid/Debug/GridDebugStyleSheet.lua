-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Grid.Debug.GridDebugStyleSheet
-- Decompile time: 4.26 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local useForwardRef = require(Parent.ReactUtils).useForwardRef
local StyleRule = require(Foundation.StyleSheet.StyleRule)
local useStyleSheet = require(Foundation.Providers.Style.StyleSheetContext).useStyleSheet

require(Foundation.Enums.Breakpoint)
require(Foundation.Enums.BreakpointShortName)

local useResponsive = require(Foundation.Providers.Responsive.useResponsive)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 19
        -- upvalues: useResponsive (val), useStyleSheet (val), React (val), useForwardRef (val), StyleRule (val)
        -- types: a1: table
        local v1 = useResponsive()
        local u5 = useStyleSheet()
        local u9, v2 = React.useState(nil)
        local v3 = useForwardRef(a2, v2)
        local breakpoint = v1.config.breakpoint
        local grid = v1.config.grid
        local v4 = breakpoint.order[#breakpoint.order]
        local u24 = a1.breakpoint or v4
        local v5 = {u24, breakpoint, grid}
        local v6 = React.useMemo(
            function()
                -- Line: 31
                -- upvalues: breakpoint (val), u24 (val), grid (val), React (upval), StyleRule (upval)
                local createElement, fromRGB, v1, v2, v3, v4, v5, v6, v7, v8
                local v9 = breakpoint.shortNames[u24]
                local v10 = grid.columns[u24]
                local v11 = {}

                for i = 0, v10 do
                    v6 = if not v9 then (".col-%*"):format(i) else (".%*-col-%*"):format(v9, i)
                    v7 = ("DebugColColor$%*"):format(i)
                    createElement = React.createElement
                    v8 = StyleRule
                    v1 = {Selector = v6}
                    v2 = {}
                    fromRGB = Color3.fromRGB
                    v4 = math.max(1, v10)
                    v3 = math.floor(i / v4 * 255)
                    v5 = math.max(1, v10)
                    v2.BackgroundColor3 = fromRGB(v3, math.floor((1 - i / v5) * 255), (math.floor(i % 3 / 2 * 255)))
                    v1.properties = v2
                    v11[v7] = (createElement(v8, v1))
                end

                return v11
            end,
            v5
        )
        local v7 = {u9, u5}

        React.useLayoutEffect(
            function() -- Line: 54; upvalues: u9 (val), u5 (val)
                if u9 then
                    u9:SetDerives({u5})
                end
            end,
            v7
        )

        return React.createElement(
            React.Fragment,
            nil,
            {
                GridDebugStyleSheet = React.createElement(
                    "StyleSheet",
                    {ref = v3},
                    v6
                ),
                GridDebugStyleLink = React.createElement(
                    "StyleLink",
                    {StyleSheet = u9}
                ),
            }
        )
    end)
)