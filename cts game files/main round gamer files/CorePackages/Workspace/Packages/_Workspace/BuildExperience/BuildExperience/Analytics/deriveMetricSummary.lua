-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.deriveMetricSummary
-- Decompile time: 4.59 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local MetricGranularity = (require(Parent.DataHydration.CreatorAnalytics)).MetricGranularity
local fillMetricSeriesGaps = require(BuildExperience.Analytics.fillMetricSeriesGaps)
local u15 = {hasData = false, trendPct = 0}

local function deriveSimpleSummary(a1) -- Line: 36; types: a1: table
    local v1 = table.clone(a1)
    table.sort(
        v1,
        function(a1, a2) -- Line: 38
            return a1.time < a2.time
        end
    )

    local value = v1[1].value
    local value_2 = v1[#v1].value
    local v2 = 0

    if value ~= nil and value ~= 0 then
        v2 = (value_2 - value) / value
    end

    return {hasData = true, latest = value_2, trendPct = v2}
end

local function averageRange(a1, a2, a3) -- Line: 58; types: a1: table, a2: number, a3: number
    local v1 = a3 - a2 + 1

    if v1 < 1 then
        return 0
    end

    local v2 = 0

    for i = a2, a3 do
        v2 = v2 + a1[i].value
    end

    return v2 / v1
end

return function(a1, a2)
    -- Line: 70
    -- upvalues: u15 (val), MetricGranularity (val), deriveSimpleSummary (val), fillMetricSeriesGaps (val)
    -- types: a2: table?
    local dataPoints = if a1 == nil then nil else a1.dataPoints

    if dataPoints ~= nil and #dataPoints ~= 0 then
        local dataPoints_2, v1, v2

        if a2 == nil then
            return (deriveSimpleSummary(dataPoints))
        end

        if a1 ~= nil and a1.granularity ~= MetricGranularity.OneDay then
            return (deriveSimpleSummary(dataPoints))
        end

        local v3 = fillMetricSeriesGaps(
            a1,
            {lookbackSeconds = a2.lookbackSeconds * 2, endUnix = a2.endUnix}
        )
        local v4 = #(if v3 == nil then dataPoints else v3.dataPoints)
        local v5 = math.floor(v4 / 2)

        if v5 < 1 then
            return (deriveSimpleSummary(dataPoints))
        end

        local v6 = v5 - 1 + 1

        if not (v6 < 1) then
            v2 = 0

            for i = 1, v5 do
                v2 = v2 + dataPoints_2[i].value
            end

            v1 = v2 / v6
        else
            v1 = 0
        end

        v2 = v4 - v5 + 1
        local v7 = v4 - v2 + 1

        if not (v7 < 1) then
            local v8 = 0

            for j = v2, v4 do
                v8 = v8 + dataPoints_2[j].value
            end

            v6 = v8 / v7
        else
            v6 = 0
        end

        v2 = 0

        if v1 ~= 0 then
            v2 = (v6 - v1) / v1
        end

        return {hasData = true, latest = v6, trendPct = v2, priorValue = v1}
    end

    return u15
end