-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.TileHoverShadow
-- Decompile time: 9.20 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens
local u15 = {}
u15.center = Rect.new(35, 35, 37, 37)

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: useTokens (val), React (val), Image (val), u15 (val)
    -- types: a1: table
    local v1 = useTokens()
    local hoverPadding = a1.hoverPadding or v1.Padding.Medium
    local containmentPadding = a1.containmentPadding or v1.Padding.Small
    local u13 = hoverPadding + 18
    local u14 = hoverPadding + 14
    local u20 = hoverPadding + containmentPadding + v1.Gap.XSmall
    local v2, u25 = React.useBinding(0)
    local useEffect = React.useEffect
    local v3 = {a1.contentRef, u20}

    useEffect(
        function() -- Line: 33; upvalues: a1 (val), u25 (val), u20 (val)
            local current = a1.contentRef.current

            if not current then
                return
            end

            u25((math.max(0, current.AbsoluteSize.Y - u20)))

            local u20_2 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 39
                -- upvalues: current (val), u25 (upval), u20 (upval)
                u25((math.max(0, current.AbsoluteSize.Y - u20)))
            end)

            return function() -- Line: 47; upvalues: u20_2 (val)
                u20_2:Disconnect()
            end
        end,
        v3
    )

    return React.createElement(
        Image,
        {
            Image = "component_assets/dropshadow_56_8",
            ZIndex = -1,
            Position = v2:map(function(a1) -- Line: 53; types: a1: number
                return UDim2.new(0.5, 0, 0.5, a1 / 2 + 2)
            end),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = v2:map(function(a1) -- Line: 57; upvalues: u13 (val), u14 (val); types: a1: number
                return UDim2.new(1, u13, 1, u14 + a1)
            end),
            imageStyle = {
                Color3 = v1.Color.Common.Shadow.Color3,
                Transparency = math.min(1, v1.Color.Common.Shadow.Transparency + 0.25),
            },
            slice = u15,
        }
    )
end)