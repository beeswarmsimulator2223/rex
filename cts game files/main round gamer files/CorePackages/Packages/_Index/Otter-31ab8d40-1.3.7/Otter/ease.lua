-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-1.3.7"].Otter.ease
-- Decompile time: 10.57 ms

require(script.Parent.types)

local function easeOutBounce(a1) -- Line: 62; types: a1: number
    if a1 < 0.36363636363636365 then
        return a1 * 7.5625 * a1
    end

    if a1 < 0.7272727272727273 then
        return (a1 - 0.5454545454545454) * 7.5625 * (a1 - 0.5454545454545454) + 0.75
    end

    if a1 < 0.9090909090909091 then
        return (a1 - 0.8181818181818182) * 7.5625 * (a1 - 0.8181818181818182) + 0.9375
    end

    return (a1 - 0.9545454545454546) * 7.5625 * (a1 - 0.9545454545454546) + 0.984375
end

local function evaluateBezier(a1, a2, a3) -- Line: 86; types: a1: number, a2: number, a3: number
    local v1 = 1 - a1
    local v2 = v1 * v1
    local v3 = a1 * a1

    return v2 * 3 * a1 * a2 + v1 * 3 * v3 * a3 + a1 * v3
end

local function cubicBezier(a1, a2) -- Line: 95; types: a1: number
    local v1, v2, v3, v4, v5, v6
    assert(typeof(a2) == "table", "Expected values to be a table")
    assert(#a2 == 4, "Expected values to have 4 elements")

    local v7, v8, v9, v10 = table.unpack(a2)
    local v11 = false

    if v7 >= 0 then
        v11 = v7 <= 1
    end

    assert(v11, "x1 must be between 0 and 1")

    v11 = false

    if v9 >= 0 then
        v11 = v9 <= 1
    end

    assert(v11, "x2 must be between 0 and 1")

    if a1 <= 0 then
        return 0
    end

    if a1 >= 1 then
        return 1
    end

    local v12 = 0
    v11 = 1
    local v13 = 0
    local v14 = a1

    for i = 1, 10 do
        v13 = v13 + 1
        v1 = (v12 + v11) / 2
        v3 = 1 - v1
        v4 = v3 * v3
        v5 = v1 * v1
        v2 = v4 * 3 * v1 * v7 + v3 * 3 * v5 * v9 + v1 * v5

        if (math.abs(v2 - v14)) < 0.0001 then
            v4 = 1 - v1
            v5 = v4 * v4
            v6 = v1 * v1

            return v5 * 3 * v1 * v8 + v4 * 3 * v6 * v10 + v1 * v6
        end

        if not (v2 < v14) then
            v11 = v1
        else
            v12 = v1
        end
    end

    local v15 = (v12 + v11) / 2
    local v16 = 1 - v15
    v1 = v16 * v16
    v2 = v15 * v15

    return v1 * 3 * v15 * v8 + v16 * 3 * v2 * v10 + v15 * v2
end

local u19 = {}

u19[Enum.EasingStyle.Linear] = function(a1, a2) -- Line: 24; types: a1: number
    return a1
end

u19[Enum.EasingStyle.Quad] = function(a1, a2) -- Line: 28; types: a1: number
    return a1 * a1
end

u19[Enum.EasingStyle.Cubic] = function(a1, a2) -- Line: 32; types: a1: number
    return a1 * a1 * a1
end

u19[Enum.EasingStyle.Quart] = function(a1, a2) -- Line: 36; types: a1: number
    return a1 * a1 * a1 * a1
end

u19[Enum.EasingStyle.Quint] = function(a1, a2) -- Line: 40; types: a1: number
    return a1 * a1 * a1 * a1 * a1
end

u19[Enum.EasingStyle.Exponential] = function(a1, a2) -- Line: 44; types: a1: number
    if a1 == 0 then
        return 0
    end

    return (math.pow(2, (a1 - 1) * 10))
end

u19[Enum.EasingStyle.Sine] = function(a1, a2) -- Line: 48; types: a1: number
    return 1 - math.cos(a1 * 3.141592653589793 / 2)
end

u19[Enum.EasingStyle.Back] = function(a1, a2) -- Line: 56; types: a1: number
    return a1 * 2.70158 * a1 * a1 - a1 * 1.70158 * a1
end

u19[Enum.EasingStyle.Bounce] = function(a1, a2) -- Line: 77; types: a1: number
    local v1 = 1 - a1
    local v2 = if v1 < 0.36363636363636365 then
        v1 * 7.5625 * v1
    else
        if v1 < 0.7272727272727273 then
            (v1 - 0.5454545454545454) * 7.5625 * (v1 - 0.5454545454545454) + 0.75
        else
            if not (v1 < 0.9090909090909091) then
                (v1 - 0.9545454545454546) * 7.5625 * (v1 - 0.9545454545454546) + 0.984375
            else
                (v1 - 0.8181818181818182) * 7.5625 * (v1 - 0.8181818181818182) + 0.9375

    return 1 - v2
end

u19[Enum.EasingStyle.Elastic] = function(a1, a2) -- Line: 52; types: a1: number
    if a1 == 0 then
        return 0
    end

    if a1 == 1 then
        return 1
    end

    return -math.pow(2, a1 * 10 - 10)
        * math.sin((a1 * 10 - 10.75) * 2.0943951023931953)
end

u19[Enum.EasingStyle.Circular] = function(a1, a2) -- Line: 81; types: a1: number
    return -(math.sqrt(1 - a1 * a1) - 1)
end

return function(a1, a2) -- Line: 158; upvalues: u19 (val), cubicBezier (val); types: a1: number
    local duration = if not a2 then 1 else if not a2.duration then 1 else a2.duration
    local easingStyle = if not a2 then
        Enum.EasingStyle.Linear
    else
        if not a2.easingStyle then Enum.EasingStyle.Linear else a2.easingStyle
    local u17 = if typeof(easingStyle) == "EnumItem" then
        u19[easingStyle]
    else
        if typeof(easingStyle) ~= "string" then cubicBezier else u19[easingStyle]

    return {
        step = function(a1_2, a2)
            -- Line: 169
            -- upvalues: a1 (val), duration (val), u17 (val), easingStyle (val)
            -- types: a2: number
            local initialValue = if a1_2.initialValue == nil then
                a1_2.value or 0
            else
                a1_2.initialValue
            local v1 = (a1_2.elapsed or 0) + a2

            if a1_2.goal and a1 ~= a1_2.goal then
                initialValue = a1_2.value
                v1 = 0
            end

            local v2 = u17(math.min(v1 / duration, 1), easingStyle)
            local v3 = initialValue + (a1 - initialValue) * v2
            local v4 = true

            if not (duration <= v1) then
                v4 = initialValue == a1
            end

            if v4 then
                v3 = a1
                initialValue = a1
                v1 = 0
            end

            return {
                initialValue = initialValue,
                goal = a1,
                value = v3,
                elapsed = v1,
                complete = v4,
            }
        end,
        startingValue = if not a2 then nil else a2.startingValue,
    }
end