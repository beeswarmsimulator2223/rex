-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useOverlayTransition
-- Decompile time: 3.28 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local useAnimatedBinding = (require(Parent.ReactOtter)).useAnimatedBinding
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), usePreferences (val), React (val), useAnimatedBinding (val), Otter (val)
    -- types: a1: table
    local u2 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local isOpen = a1.isOpen
    local onExited = a1.onExited
    local u11, u12 = React.useState(isOpen)
    local v1, u17 = React.useState(isOpen)
    local u19 = if not isOpen then 0 else 1
    local u28, u29 = useAnimatedBinding(
        0,
        function(a1)
            -- Line: 44
            -- upvalues: u17 (val), isOpen (val), u11 (val), u12 (val), onExited (val)
            -- types: a1: number
            u17(false)

            if a1 == 0 and not isOpen and u11 then
                u12(false)

                if onExited then
                    onExited()
                end
            end
        end
    )
    local v2 = {isOpen, u19, reducedMotion, u2, u28, u29}

    React.useEffect(
        function()
            -- Line: 54
            -- upvalues: isOpen (val), u12 (val), reducedMotion (val), u29 (val), Otter (upval), u19 (val), u17 (val)
            -- upvalues: u28 (val), u2 (val)
            if isOpen then
                u12(true)
            end

            if reducedMotion then
                u29((Otter.instant(u19)))
                return
            end

            u17((u28:getValue()) ~= u19)

            local ease = Otter.ease
            local v1 = {}
            local StandardOut = if not isOpen then
                u2.Ease.StandardIn
            else
                u2.Ease.StandardOut
            v1.easingStyle = StandardOut
            local Time_300 = if not isOpen then u2.Time.Time_200 else u2.Time.Time_300
            v1.duration = Time_300

            u29(ease(u19, v1))
        end,
        v2
    )

    return {isMounted = isOpen or u11, isAnimating = v1, progress = u28}
end