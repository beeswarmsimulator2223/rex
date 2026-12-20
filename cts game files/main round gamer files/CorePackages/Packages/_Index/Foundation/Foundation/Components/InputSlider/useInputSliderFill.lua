-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.useInputSliderFill
-- Decompile time: 4.88 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local ReactOtter = require(Parent.ReactOtter)

require(Foundation.Components.Types)

local mapBindable = require(Foundation.Utility.mapBindable)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function getFraction(a1, a2) -- Line: 22; types: a1: number, a2: Color3
    local v1 = a2.Max - a2.Min

    if v1 <= 0 then
        return 1
    end

    return ((math.clamp(a1, a2.Min, a2.Max)) - a2.Min) / v1
end

local function getGradientOffset(a1) -- Line: 31; types: a1: number
    if a1 <= 0 then
        return Vector2.new(-1, 0)
    end

    if a1 >= 1 then
        return Vector2.new(1, 0)
    end

    return Vector2.new(a1 - 0.5, 0)
end

return function(a1, a2, a3, a4, a5)
    -- Line: 45
    -- upvalues: useTokens (val), usePreferences (val), ReactIs (val), ReactOtter (val), React (val), mapBindable (val)
    -- upvalues: getGradientOffset (val)
    -- types: a2: Color3, a5: table
    local u6 = useTokens()
    local u8 = usePreferences()
    local u12 = ReactIs.isBinding(a1)
    local u14 = if not u12 then a1 else nil
    local useAnimatedBinding = ReactOtter.useAnimatedBinding
    local v1 = a2.Max - a2.Min
    local u35, u36 = useAnimatedBinding(if not (v1 <= 0) then ((math.clamp(u14 or 0, a2.Min, a2.Max)) - a2.Min) / v1 else 1)
    local useEffect = React.useEffect
    local v2 = {u14, a2, u8.reducedMotion, u6}

    useEffect(
        function()
            -- Line: 59
            -- upvalues: u14 (val), a2 (val), a5 (val), u8 (val), u36 (val), ReactOtter (upval), u6 (val)
            if u14 == nil then
                return
            end

            local v1 = a2.Max - a2.Min
            local v2 = if not (v1 <= 0) then
                ((math.clamp(u14, a2.Min, a2.Max)) - a2.Min) / v1
            else
                1

            if not a5.current or u8.reducedMotion then
                u36((ReactOtter.instant(v2)))
            else
                u36(
                    ReactOtter.ease(
                        v2,
                        {
                            easingStyle = u6.Ease.StandardOut,
                            duration = u6.Time.Time_300,
                        }
                    )
                )
            end

            a5.current = false
        end,
        v2
    )

    v2 = {u12, a1, a2, u35}
    local v3 = React.useMemo(
        function()
            -- Line: 76
            -- upvalues: u12 (val), mapBindable (upval), a1 (val), a2 (val), u35 (val), getGradientOffset (upval)
            return mapBindable(
                if not u12 then
                    u35
                else
                    mapBindable(
                        a1,
                        function(a1) -- Line: 78; upvalues: a2 (upval); types: a1: number
                            local v1 = a2
                            local v2 = v1.Max - v1.Min

                            if v2 <= 0 then
                                return 1
                            end

                            return ((math.clamp(a1, v1.Min, v1.Max)) - v1.Min) / v2
                        end
                    ),
                getGradientOffset
            )
        end,
        v2
    )
    local v4 = {a3, a4}
    v1 = React.useMemo(
        function() -- Line: 85; upvalues: a3 (val), a4 (val)
            return {
                color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, a3.Color3),
                    ColorSequenceKeypoint.new(0.499, a3.Color3),
                    ColorSequenceKeypoint.new(0.5, a4.Color3),
                    (ColorSequenceKeypoint.new(1, a4.Color3)),
                }),
                transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, a3.Transparency or 0),
                    NumberSequenceKeypoint.new(0.499, a3.Transparency or 0),
                    NumberSequenceKeypoint.new(0.5, a4.Transparency or 0),
                    (NumberSequenceKeypoint.new(1, a4.Transparency or 0)),
                }),
            }
        end,
        v4
    )

    return {color = v1.color, transparency = v1.transparency, offset = v3}
end