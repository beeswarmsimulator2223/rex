-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Grid.GridStyleSheet
-- Decompile time: 3.68 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local useStyleSheet = require(Foundation.Providers.Style.StyleSheetContext).useStyleSheet

require(Foundation.Enums.Breakpoint)

local createGridStyleRules = require(script.Parent.createGridStyleRules)
local getGridMetrics = require(Foundation.Utility.getGridMetrics)
local useResponsive = require(Foundation.Providers.Responsive.useResponsive)
local withDefaults = require(Foundation.Utility.withDefaults)
local u40 = {containerWidth = 0}

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: withDefaults (val), u40 (val), React (val), useResponsive (val), useStyleSheet (val)
    -- upvalues: createGridStyleRules (val), Dash (val), getGridMetrics (val)
    -- types: a1: table
    local v1 = withDefaults(a1, u40)
    local u8 = React.useRef(nil)
    local u10 = useResponsive()
    local u12 = useStyleSheet()
    local breakpoint = u10.config.breakpoint
    local grid = u10.config.grid
    local v2 = breakpoint.order[#breakpoint.order]
    local u22 = grid.columns[v2]
    local u24 = v1.breakpoint or v2
    local u28 = math.max(1, v1.containerWidth)
    local useMemo = React.useMemo
    local v3 = {u10.config}
    local u34 = useMemo(
        function() -- Line: 39; upvalues: createGridStyleRules (upval), u10 (val)
            return createGridStyleRules(u10.config)
        end,
        v3
    )
    local v4 = {u34, u24}
    local v5 = React.useMemo(
        function() -- Line: 43; upvalues: Dash (upval), u34 (val), u24 (val)
            return Dash.join(u34.baseRules, u34.rulesByBreakpoint[u24])
        end,
        v4
    )
    local useLayoutEffect = React.useLayoutEffect
    local v6 = {u10.config, u28, u24}

    useLayoutEffect(
        function()
            -- Line: 48
            -- upvalues: u8 (val), grid (val), u24 (val), u22 (val), getGridMetrics (upval), u10 (val), u28 (val)
            if u8.current then
                local v1, v2, v3, v4
                local v5 = grid.columns[u24]

                for i = 0, u22 do
                    v1 = math.min(i, v5)
                    v2 = getGridMetrics(u10.config, u24, u28, v1)
                    v3 = Vector2.new(v2.cellWidth, 0)
                    v4 = Vector2.new(v2.cellWidth, (1 / 0))

                    u8.current:SetAttribute("Col" .. i, v2.cellSize)
                    u8.current:SetAttribute("ColMin" .. i, v3)
                    u8.current:SetAttribute("ColMax" .. i, v4)
                end
            end
        end,
        v6
    )

    v6 = {u12}
    React.useLayoutEffect(
        function() -- Line: 71; upvalues: u8 (val), u12 (val)
            if u8.current then
                u8.current:SetDerives({u12})
            end
        end,
        v6
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            GridStyleSheet = React.createElement(
                "StyleSheet",
                {ref = u8},
                v5
            ),
            GridStyleLink = React.createElement(
                "StyleLink",
                {StyleSheet = u8.current}
            ),
        }
    )
end)