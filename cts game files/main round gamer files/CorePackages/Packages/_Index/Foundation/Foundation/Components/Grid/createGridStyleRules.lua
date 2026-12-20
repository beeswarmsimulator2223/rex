-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Grid.createGridStyleRules
-- Decompile time: 2.85 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Foundation.Enums.Breakpoint)
require(Foundation.Enums.BreakpointShortName)

local React = require(Parent.React)
require(Foundation.Providers.Responsive.ResponsiveContext)

local StyleRule = require(Foundation.StyleSheet.StyleRule)

local function createGridStyleRule(a1, a2) -- Line: 13; upvalues: React (val), StyleRule (val); types: a1: number
    return React.createElement(
        StyleRule,
        {
            Selector = ("%* ::UISizeConstraint"):format(if not a2 then (".col-%*"):format(a1) else (".%*-col-%*"):format(a2, a1)),
            properties = {MinSize = ("$ColMin%*"):format(a1), MaxSize = ("$ColMax%*"):format(a1)},
        }
    )
end

return function(a1) -- Line: 24; upvalues: createGridStyleRule (val), React (val), StyleRule (val)
    local v1, v2, v3, v4, v5
    local breakpoint = a1.breakpoint
    local grid = a1.grid
    local v6 = grid.columns[breakpoint.order[#breakpoint.order]]
    local v7 = {}
    local v8 = {}

    for i = 0, v6 do
        v1 = ("Col%*"):format(i)
        v8[v1] = (createGridStyleRule(i))

        if i == 0 then
            v8.ColVisible0 = React.createElement(
                StyleRule,
                {Selector = ".col-0", properties = {Visible = false}}
            )
        end
    end

    local v9 = nil
    local v10 = nil

    for j, k in breakpoint.order, v9, v10 do
        v2 = breakpoint.shortNames[k]
        v3 = grid.columns[k]
        v4 = {}

        for n = 0, v3 do
            v5 = ("%*Col%*"):format(k, n)
            v4[v5] = (createGridStyleRule(n, v2))

            if n == 0 then
                v5 = ("%*ColVisible0"):format(k)
                v4[v5] = (React.createElement(
                    StyleRule,
                    {Selector = (".%*-col-0"):format(v2), properties = {Visible = false}}
                ))
            end
        end

        v7[k] = v4
    end

    return {baseRules = v8, rulesByBreakpoint = v7}
end