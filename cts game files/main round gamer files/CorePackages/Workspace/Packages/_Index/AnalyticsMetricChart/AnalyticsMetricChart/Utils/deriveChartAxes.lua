-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AnalyticsMetricChart.AnalyticsMetricChart.Utils.deriveChartAxes
-- Decompile time: 4.76 ms

local AnalyticsMetricChart = script:FindFirstAncestor("AnalyticsMetricChart")
require(AnalyticsMetricChart.Components.MetricChart.MetricChartTypes)

local u10 = {
    minX = 0,
    maxX = 1,
    minY = 0,
    maxY = 1,
    points = {},
    yTicks = {},
}

local function niceNum(a1, a2) -- Line: 33; types: a1: number, a2: boolean
    if a1 <= 0 then
        return 1
    end

    local v1 = math.floor((math.log(a1, 10)))
    local v2 = a1 / 10 ^ v1

    return (if not a2 then
        if not (v2 <= 1) then if not (v2 <= 2) then if not (v2 <= 5) then 10 else 5 else 2 else 1
    else
        if not (v2 < 1.5) then if not (v2 < 3) then if not (v2 < 7) then 10 else 5 else 2 else 1)
        * 10 ^ v1
end

local function computeYAxis(a1, a2) -- Line: 64; types: a1: number, a2: number
    local v1, v2

    if a2 == a1 then
        return a1 - (if a1 ~= 0 then math.abs(a1) * 0.5 else 1), a1 + v1, {a1}
    end

    local v3 = (a2 - a1) / 2

    if not (v3 <= 0) then
        v2 = math.floor((math.log(v3, 10)))
        local v4 = v3 / 10 ^ v2
        v1 = (if not (v4 < 1.5) then if not (v4 < 3) then if not (v4 < 7) then 10 else 5 else 2 else 1)
            * 10 ^ v2
    else
        v1 = 1
    end

    v3 = math.floor(a1 / v1) * v1
    v2 = math.ceil(a2 / v1) * v1

    if v2 - v3 < v1 * 2 then
        v2 = v3 + v1 * 2
    end

    return v3, v2, {v3, (v3 + v2) / 2, v2}
end

return function(a1) -- Line: 88; upvalues: u10 (val), computeYAxis (val); types: a1: table?
    if a1 ~= nil and #a1 ~= 0 then
        local v1 = {}
        local value = a1[1].value
        local value_2 = a1[1].value

        for i, j in a1 do
            v1[i] = (Vector2.new(i - 1, j.value))
            value = math.min(value, j.value)
            value_2 = math.max(value_2, j.value)
        end

        local v2 = #a1
        local v3, v4, v5 = computeYAxis(value, value_2)
        local v6 = (v4 - v3) * 0.1

        return {
            minX = 0,
            points = v1,
            maxX = math.max(v2 - 1, 1),
            minY = v3 - v6,
            maxY = v4 + v6,
            yTicks = v5,
        }
    end

    return u10
end