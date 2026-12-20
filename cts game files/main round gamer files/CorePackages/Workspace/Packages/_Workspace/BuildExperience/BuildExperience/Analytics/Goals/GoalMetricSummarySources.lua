-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.Goals.GoalMetricSummarySources
-- Decompile time: 7.63 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)
local deriveMetricSummary = require(BuildExperience.Analytics.deriveMetricSummary)

require(BuildExperience.Analytics.Goals.GoalTypes)

local MetricGranularity = CreatorAnalytics.MetricGranularity

local function retentionRatio(a1, a2, a3, a4) -- Line: 111; types: a2: number, a3: number, a4: number
    local v1, v2, v3, v4, v5
    local v6 = nil
    local v7 = nil
    local v8 = a1.values or {}
    local v9 = nil
    local v10 = nil
    local v11, v12, v13 = a2, a3, a4

    for i, j in v8, v9, v10 do
        v1 = j.breakdownValues[1]

        if v1 ~= nil and v1.dimension == "SessionTimeBucket" then
            v2 = tonumber(v1.value)

            if v2 == 0 then
                v3 = nil
                v4 = nil

                for k, n in j.dataPoints, v3, v4 do
                    v5 = DateTime.fromIsoDate(n.time)

                    if v5 ~= nil
                        and not (v5.UnixTimestamp <= v12)
                        and not (v13 < v5.UnixTimestamp) then
                        if v2 == 0 then
                            v6 = (v6 or 0) + n.value
                        end

                        if v2 == v11 then
                            v7 = (v7 or 0) + n.value
                        end
                    end
                end
            elseif v2 == v11 then
                v3 = nil
                v4 = nil

                for m, i5 in j.dataPoints, v3, v4 do
                    v5 = DateTime.fromIsoDate(i5.time)

                    if v5 ~= nil
                        and not (v5.UnixTimestamp <= v12)
                        and not (v13 < v5.UnixTimestamp) then
                        if v2 == 0 then
                            v6 = (v6 or 0) + i5.value
                        end

                        if v2 == v11 then
                            v7 = (v7 or 0) + i5.value
                        end
                    end
                end
            end
        end
    end

    if v6 ~= nil and not (v6 <= 0) and v7 ~= nil then
        return v7 / v6
    end

    return nil
end

return {
    summary = function(a1) -- Line: 37; upvalues: deriveMetricSummary (val); types: a1: table
        return {
            query = {
                lookbackWindows = 2,
                metric = a1.metric,
                endOffsetDays = a1.endOffsetDays,
                filters = a1.filters,
            },
            derive = function(a1, a2) -- Line: 45; upvalues: deriveMetricSummary (upval)
                local v1 = deriveMetricSummary(a1, a2)

                if v1.hasData and v1.latest ~= nil then
                    return {
                        kind = "number",
                        value = v1.latest,
                        trendPct = v1.trendPct,
                        priorValue = v1.priorValue,
                    }
                end

                return nil
            end,
        }
    end,
    topBreakdown = function(a1) -- Line: 64; upvalues: MetricGranularity (val); types: a1: table
        local dimension = a1.dimension
        return {
            query = {
                lookbackWindows = 1,
                metric = a1.metric,
                granularity = MetricGranularity.None,
                filters = a1.filters,
                breakdowns = {{dimensions = {dimension}}},
            },
            derive = function(a1_2, a2) -- Line: 75; upvalues: dimension (val), a1 (val)
                local v1
                local values = a1_2.values or {}
                local v2 = nil
                local v3 = (-1 / 0)
                local v4 = nil
                local v5 = nil

                for i, j in values, v4, v5 do
                    for k, n in j.breakdownValues do
                        if n.dimension == dimension then
                            v1 = 0

                            for m, i5 in j.dataPoints do
                                v1 = v1 + i5.value
                            end

                            if not (v3 <= v1) then
                                break
                            end

                            v3 = v1
                            v2 = n
                            break
                        end
                    end
                end

                if v2 == nil then
                    return nil
                end

                return {kind = "breakdown", metric = a1.metric, breakdown = v2}
            end,
        }
    end,
    firstSessionRetention = function(a1)
        -- Line: 149
        -- upvalues: CreatorAnalytics (val), MetricGranularity (val), retentionRatio (val)
        -- types: a1: table
        local durationSeconds = a1.durationSeconds
        return {
            query = {
                lookbackWindows = 2,
                metric = CreatorAnalytics.MetricId.TotalSessionsEndedInBucket,
                granularity = MetricGranularity.OneDay,
                breakdowns = {{dimensions = {"SessionTimeBucket"}}},
                filters = {
                    {
                        dimension = "SessionTimeBucket",
                        operation = "Equals",
                        values = {"0", (tostring(durationSeconds))},
                    },
                },
            },
            derive = function(a1, a2) -- Line: 168; upvalues: retentionRatio (upval), durationSeconds (val)
                local v1 = a2.endUnix - a2.lookbackSeconds
                local v2 = retentionRatio(a1, durationSeconds, v1, a2.endUnix)

                if v2 == nil then
                    return nil
                end

                local v3 = retentionRatio(a1, durationSeconds, v1 - a2.lookbackSeconds, v1)
                local v4 = {kind = "number", value = v2, priorValue = v3}
                v4.trendPct = if v3 == nil then nil else if not (v3 > 0) then nil else (v2 - v3) / v3

                return v4
            end,
        }
    end,
}