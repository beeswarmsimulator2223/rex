-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.useSliderThumbs
-- Decompile time: 10.42 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local calculateSliderStepValue = require(script.Parent.calculateSliderStepValue)
local calculateSliderValueFraction = require(script.Parent.calculateSliderValueFraction)
local getThumbOffset = require(script.Parent.ThumbLayout.getThumbOffset)
local toThumbFraction = require(script.Parent.ThumbLayout.toThumbFraction)
local toThumbTrackFraction = require(script.Parent.ThumbLayout.toThumbTrackFraction)

local function getKnobFraction(a1, a2) -- Line: 56; types: a1: userdata, a2: boolean
    if a2 then
        return a1.Y
    end

    return a1.X
end

return function(a1)
    -- Line: 60
    -- upvalues: React (val), calculateSliderValueFraction (val), calculateSliderStepValue (val)
    -- upvalues: toThumbTrackFraction (val), toThumbFraction (val), getThumbOffset (val)
    -- types: a1: table
    local v1, v2
    local useCallback = React.useCallback
    local v3 = {a1.range}
    local u6 = useCallback(
        function(a1_2) -- Line: 61; upvalues: calculateSliderValueFraction (upval), a1 (val); types: a1_2: number
            return calculateSliderValueFraction(a1_2, a1.range)
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.range, a1.step}
    local u13 = useCallback_2(
        function(a1_2) -- Line: 65; upvalues: a1 (val), calculateSliderStepValue (upval); types: a1_2: number
            local v1 = a1.range.Min + a1_2 * (a1.range.Max - a1.range.Min)

            if a1.step then
                return (calculateSliderStepValue(v1, a1.step, a1.range))
            end

            return v1
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.range.Min, a1.step}
    local u21 = useCallback_3(
        function(a1_2, a2) -- Line: 72; upvalues: a1 (val); types: a1_2: number, a2: number
            if a1.step and not (a1.step <= 0) then
                local v1 = (a1_2 - a1.range.Min) / a1.step
                local v2 = math.max(1, (math.abs(v1))) * 1e-06
                local v3 = if not (a2 > 0) then
                    math.floor(v1 + v2)
                else
                    math.ceil(v1 - v2)

                return a1.range.Min + v3 * a1.step
            end

            return a1_2
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v6 = {a1.thumbs, a1.range.Min, a1.range.Max, a1.step, u21}
    local u33 = useCallback_4(
        function(a1_2, a2) -- Line: 86; upvalues: a1 (val), u21 (val); types: a1_2: number, a2: number
            local v1
            local step = if not a1.step then
                0.01 * (a1.range.Max - a1.range.Min)
            else
                if not (0 < a1.step) then
                    0.01 * (a1.range.Max - a1.range.Min)
                else
                    a1.step
            local v2 = a1.thumbs[a1_2].value:getValue()
            local v3 = a2

            if a1_2 > 1 then
                v1 = a1.thumbs[a1_2 - 1].value:getValue()
                v3 = math.max(v3, v1, (math.min(u21(v1 + step, 1), v2)))
            end

            if a1_2 < #a1.thumbs then
                v1 = a1.thumbs[a1_2 + 1].value:getValue()
                v3 = math.min(v3, v1, (math.max(u21(v1 - step, -1), v2)))
            end

            return v3
        end,
        v6
    )
    local useCallback_5 = React.useCallback
    local v7 = {a1.thumbs, a1.onValueChanged}
    local u40 = useCallback_5(
        function(a1_2, a2) -- Line: 103; upvalues: a1 (val); types: a1_2: number, a2: number
            if a2 ~= a1.thumbs[a1_2].value:getValue() then
                a1.onValueChanged(a1_2, a2)
            end
        end,
        v7
    )
    local v8 = {u40, u33, u13}
    local u48 = React.useCallback(
        function(a1, a2) -- Line: 109; upvalues: u40 (val), u33 (val), u13 (val); types: a1: number, a2: number
            u40(a1, u33(a1, u13((math.clamp(a2, 0, 1)))))
        end,
        v8
    )
    v7 = {}
    v8 = #a1.thumbs

    for i = 1, v8 do
        v7[i] = (a1.thumbs[i].value:map(u6))
    end

    local u73 = #a1.thumbs
    local useCallback_7 = React.useCallback
    local v9 = {a1.thumbs, u6, u73, a1.getKnobScale, a1.isVertical}
    local v10 = useCallback_7(
        function(a1_2)
            -- Line: 119
            -- upvalues: toThumbTrackFraction (upval), u6 (val), a1 (val), u73 (val)
            -- types: a1_2: number
            local v1 = toThumbTrackFraction
            local v2 = u6(a1.thumbs[a1_2].value:getValue())
            local v3 = a1.getKnobScale()

            return v1(v2, a1_2, u73, if not a1.isVertical then v3.X else v3.Y)
        end,
        v9
    )
    local useCallback_8 = React.useCallback
    local v11 = {u48, u73, a1.getKnobScale, a1.isVertical}
    local v12 = useCallback_8(
        function(a1_2, a2)
            -- Line: 128
            -- upvalues: a1 (val), u48 (val), toThumbFraction (upval), u73 (val)
            -- types: a1_2: number, a2: number
            local v1 = a1.getKnobScale()
            local Y = if not a1.isVertical then v1.X else v1.Y

            u48(a1_2, toThumbFraction(a2, a1_2, u73, Y))
        end,
        v11
    )
    v9 = {}

    for j = 1, u73 do
        v1 = React.joinBindings({fraction = v7[j], knobScale = a1.knobScale})
        v9[j] = (v1:map(function(a1_2)
            -- Line: 136
            -- upvalues: toThumbTrackFraction (upval), j (val), u73 (val), a1 (val)
            -- types: a1_2: table
            local v1 = toThumbTrackFraction
            local fraction = a1_2.fraction
            local knobScale = a1_2.knobScale

            return v1(fraction, j, u73, if not a1.isVertical then knobScale.X else knobScale.Y)
        end))
    end

    v11 = {}

    for k = 1, u73 do
        v2 = React.joinBindings({fraction = v7[k], knobScale = a1.knobScale})
        v11[k] = (v2:map(function(a1_2)
            -- Line: 151
            -- upvalues: getThumbOffset (upval), k (val), u73 (val), a1 (val)
            -- types: a1_2: table
            local fraction = a1_2.fraction
            local v1 = getThumbOffset
            local fraction_2 = a1_2.fraction
            local knobScale = a1_2.knobScale
            local Y = if not a1.isVertical then knobScale.X else knobScale.Y
            local v2 = fraction + v1(fraction_2, k, u73, Y, a1.isContained)

            if a1.isVertical then
                return (UDim2.fromScale(0.5, 1 - v2))
            end

            return (UDim2.fromScale(v2, 0.5))
        end))
    end

    return {
        fractions = v7,
        trackFractions = v9,
        positions = v11,
        span = (React.joinBindings({first = v7[1], last = v7[u73], knobScale = a1.knobScale})):map(function(a1_2)
            -- Line: 168
            -- upvalues: a1 (val), getThumbOffset (upval), u73 (val)
            -- types: a1_2: table
            local knobScale = a1_2.knobScale
            local Y = if not a1.isVertical then knobScale.X else knobScale.Y
            local v1 = a1_2.first + getThumbOffset(a1_2.first, 1, u73, Y, a1.isContained)
            local v2 = a1_2.last
                + getThumbOffset(a1_2.last, u73, u73, Y, a1.isContained)
            local v3 = v2 - v1

            if a1.isVertical then
                return {
                    Position = UDim2.fromScale(0, 1 - v2),
                    Size = UDim2.fromScale(1, v3),
                }
            end

            return {Position = UDim2.fromScale(v1, 0), Size = UDim2.fromScale(v3, 1)}
        end),
        getThumbTrackFraction = v10,
        seekThumbToTrackFraction = v12,
        toFraction = u6,
        valueFromFraction = u13,
        clampToNeighbors = u33,
        updateThumbValue = u40,
        seekThumb = u48,
    }
end