-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FeedSwitchFade
-- Decompile time: 3.38 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useTokens = Foundation.Hooks.useTokens
local u17 = {duration = 0.2, easingStyle = Enum.EasingStyle.Sine}

local function FadeCover(a1)
    -- Line: 29
    -- upvalues: useTokens (val), ReactOtter (val), React (val), u17 (val), Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    local onFaded = a1.onFaded
    local v2, u9 = ReactOtter.useAnimatedBinding(
        0,
        function(a1) -- Line: 32; upvalues: onFaded (val); types: a1: number
            if a1 >= 1 then
                onFaded()
            end
        end
    )

    React.useEffect(
        function() -- Line: 38; upvalues: u9 (val), ReactOtter (upval), u17 (upval)
            u9((ReactOtter.ease(1, u17)))
        end,
        {}
    )

    local Surface_0 = v1.Color.Surface.Surface_0

    return React.createElement(
        Foundation.View,
        {
            tag = "size-full",
            testId = "--moments-feed-switch-fade",
            backgroundStyle = v2:map(function(a1) -- Line: 45; upvalues: Surface_0 (val); types: a1: number
                return {
                    Color3 = Surface_0.Color3,
                    Transparency = math.lerp(Surface_0.Transparency, 1, a1),
                }
            end),
        }
    )
end

return function(a1) -- Line: 61; upvalues: React (val), FadeCover (val), Foundation (val); types: a1: table
    local u4, v1 = React.useState(0)
    local v2, u10 = React.useState(0)
    local v3, v4 = React.useState(a1.feedKey)

    if v3 ~= a1.feedKey then
        v4(a1.feedKey)
        v1(u4 + 1)
    end

    local v5 = {u4}
    local v6 = React.useCallback(
        function() -- Line: 73; upvalues: u10 (val), u4 (val)
            u10(u4)
        end,
        v5
    )

    if v2 == u4 then
        return nil
    end

    local v7 = {}
    v5 = ("Cover%*"):format(u4)
    v7[v5] = (React.createElement(
        FadeCover,
        {onFaded = v6}
    ))

    return React.createElement(
        Foundation.View,
        {tag = "size-full", backgroundStyle = {Transparency = 1}, ZIndex = a1.ZIndex},
        v7
    )
end