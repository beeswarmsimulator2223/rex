-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.useSliderValue
-- Decompile time: 3.53 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local useBindable = require(Foundation.Utility.useBindable)
local SliderType = require(Foundation.Enums.SliderType)

require(script.Parent.useSliderThumbs)

return function(a1, a2, a3)
    -- Line: 37
    -- upvalues: SliderType (val), useBindable (val), React (val)
    -- types: a1: table, a2: userdata, a3: string
    local u7 = a1.type == SliderType.Range
    local u17 = useBindable(if a1.type ~= SliderType.Range then a1.value else 0)
    local u29 = useBindable(if a1.type ~= SliderType.Range then NumberRange.new(0) else a1.value)
    local useMemo = React.useMemo
    local v1 = {u7, u29, u17, a2.Min, a2.Max, a3}
    local v2 = useMemo(
        function() -- Line: 43; upvalues: u7 (val), u29 (val), a3 (val), u17 (val), a2 (val)
            if not u7 then
                return {
                    {
                        value = u17:map(function(a1) -- Line: 62; upvalues: a2 (upval); types: a1: number
                            return (math.clamp(a1, a2.Min, a2.Max))
                        end),
                        testId = ("%*--thumb"):format(a3),
                    },
                }
            end

            return {
                {
                    value = u29:map(function(a1) -- Line: 47; types: a1: userdata
                        return a1.Min
                    end),
                    testId = ("%*--min"):format(a3),
                },
                {
                    value = u29:map(function(a1) -- Line: 53; types: a1: userdata
                        return a1.Max
                    end),
                    testId = ("%*--max"):format(a3),
                },
            }
        end,
        v1
    )
    local useCallback = React.useCallback
    local v3 = {a1.type, a1.onValueChanged, u29}

    return {
        thumbs = v2,
        onValueChanged = useCallback(
            function(a1_2, a2)
                -- Line: 71
                -- upvalues: a1 (val), SliderType (upval), u29 (val)
                -- types: a1_2: number, a2: number
                if a1.type ~= SliderType.Range then
                    if a1.onValueChanged then
                        a1.onValueChanged(a2)
                    end

                    return
                end

                if not a1.onValueChanged then
                    return
                end

                local v1 = u29:getValue()
                a1.onValueChanged(if a1_2 ~= 1 then NumberRange.new(v1.Min, a2) else NumberRange.new(a2, v1.Max))
            end,
            v3
        ),
        singleValue = u17,
    }
end