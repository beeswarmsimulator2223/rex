-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationBar.NavigationBarActiveIndicator
-- Decompile time: 2.86 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(script.Parent.NavigationBarTab)

local Orientation = require(Foundation.Enums.Orientation)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useAnimatedHighlightByOrientation = require(Foundation.Utility.useAnimatedHighlightByOrientation)
local useNavigationBarVariants = require(script.Parent.useNavigationBarVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), Orientation (val), useNavigationBarVariants (val)
    -- upvalues: useAnimatedHighlightByOrientation (val), React (val), View (val)
    -- types: a1: table
    local v1 = useTokens()
    local u7 = a1.orientation == Orientation.Vertical
    local indicator = useNavigationBarVariants(v1, a1.orientation, not a1.isCapsule, a1.hasLabels).indicator
    local v2 = useAnimatedHighlightByOrientation(
        a1.orientation,
        a1.activeItemId,
        a1.containerRef,
        a1.tabRefs,
        {a1.items, a1.hasLabels}
    )

    local function toOffset(a1, a2) -- Line: 40; upvalues: u7 (val); types: a1: number, a2: number
        if u7 then
            return (UDim2.fromOffset(a2, a1))
        end

        return (UDim2.fromOffset(a1, a2))
    end

    return React.createElement(
        View,
        {
            tag = indicator.tag,
            backgroundStyle = indicator.backgroundStyle,
            Size = (React.joinBindings({v2.size, v2.crossSize})):map(function(a1)
                -- Line: 47
                -- upvalues: indicator (val), u7 (val)
                -- types: a1: table
                local v1 = a1[1] + 2 * indicator.overhang
                local thickness = indicator.thickness or a1[2] - 2 * indicator.inset

                if u7 then
                    return (UDim2.fromOffset(thickness, v1))
                end

                return (UDim2.fromOffset(v1, thickness))
            end),
            Position = v2.position:map(function(a1) -- Line: 50; upvalues: indicator (val), u7 (val); types: a1: number
                local v1 = a1 - indicator.overhang
                local inset = indicator.inset

                if u7 then
                    return (UDim2.fromOffset(inset, v1))
                end

                return (UDim2.fromOffset(v1, inset))
            end),
            Visible = a1.isVisible,
            ZIndex = indicator.ZIndex,
            testId = a1.testId,
        }
    )
end