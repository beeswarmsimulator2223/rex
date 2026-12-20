-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.CollapsibleFrame
-- Decompile time: 5.58 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Foundation = require(Songbird.Parent.Foundation)
local React = require(Songbird.Parent.React)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local ReactOtter = require(Songbird.Parent.ReactOtter)
local useBinding = React.useBinding
local useCallback = React.useCallback
local useEffect = React.useEffect
local usePrevious = ReactUtils.usePrevious
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local u26 = {stiffness = 300, damping = 30, mass = 1}

return function(a1)
    -- Line: 31
    -- upvalues: usePrevious (val), useBinding (val), useAnimatedBinding (val), useCallback (val), useEffect (val)
    -- upvalues: ReactOtter (val), u26 (val), React (val), Foundation (val)
    -- types: a1: table
    local u3 = usePrevious(a1.isCollapsed)
    local v1, u10 = useBinding(Vector2.new((1 / 0), (1 / 0)))
    local v2, u18 = useAnimatedBinding(if not a1.isCollapsed then 1 else 0)
    local v3 = useCallback(
        function(a1) -- Line: 36; upvalues: u10 (val); types: a1: userdata
            u10(a1.AbsoluteCanvasSize)
        end,
        {}
    )
    local v4 = {a1.isCollapsed, u3}

    useEffect(
        function() -- Line: 40; upvalues: u3 (val), a1 (val), u18 (val), ReactOtter (upval), u26 (upval)
            if u3 ~= nil then
                if not a1.isCollapsed and u3 then
                    u18(ReactOtter.spring(1, u26))
                    return
                end

                if a1.isCollapsed and not u3 then
                    u18(ReactOtter.spring(0, u26))
                end
            end
        end,
        v4
    )

    return React.createElement(
        Foundation.View,
        {
            tag = "size-full clip",
            sizeConstraint = {
                MaxSize = React.joinBindings({maxSize = v1, alpha = v2}):map(function(a1) -- Line: 53; types: a1: table
                    return Vector2.new((1 / 0), (math.max(a1.maxSize.Y * a1.alpha, 0)))
                end),
            },
        },
        {
            ScrollingFrame = React.createElement(
                "ScrollingFrame",
                {
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundTransparency = 1,
                    CanvasSize = UDim2.fromScale(0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.XY,
                    ClipsDescendants = true,
                    ScrollingEnabled = false,
                    HorizontalScrollBarInset = Enum.ScrollBarInset.None,
                    ScrollBarImageTransparency = 1,
                    Selectable = false,
                    [React.Change.AbsoluteCanvasSize] = v3,
                },
                {
                    Container = React.createElement(
                        Foundation.View,
                        {tag = "auto-y size-full-0"},
                        a1.children
                    ),
                }
            ),
        }
    )
end