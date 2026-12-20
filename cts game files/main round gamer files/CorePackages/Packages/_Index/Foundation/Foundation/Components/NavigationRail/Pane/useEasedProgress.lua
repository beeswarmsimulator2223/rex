-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.Pane.useEasedProgress
-- Decompile time: 2.40 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 15
    -- upvalues: useTokens (val), usePreferences (val), React (val), ReactOtter (val)
    -- types: a1: number
    local u2 = useTokens()
    local u4 = usePreferences()
    local v1, u9 = React.useState(false)
    local v2 = React.useCallback(
        function() -- Line: 21; upvalues: u9 (val)
            u9(false)
        end,
        {}
    )
    local v3, u20 = ReactOtter.useAnimatedBinding(a1, v2)
    local v4 = React.useRef(a1)

    if v4.current ~= a1 then
        v4.current = a1

        if not u4.reducedMotion then
            u9(true)
        end
    end

    local useEffect = React.useEffect
    local v5 = {a1, u4.reducedMotion, u2.Ease.StandardOut, u2.Time.Time_200}

    useEffect(
        function() -- Line: 35; upvalues: u4 (val), u20 (val), ReactOtter (upval), a1 (val), u9 (val), u2 (val)
            if not u4.reducedMotion then
                u20(
                    ReactOtter.ease(
                        a1,
                        {
                            duration = u2.Time.Time_200,
                            easingStyle = u2.Ease.StandardOut,
                        }
                    )
                )
                return
            end

            u20((ReactOtter.instant(a1)))
            u9(false)
        end,
        v5
    )

    return v3, v1
end