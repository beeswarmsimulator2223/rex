-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.fillMetricSeriesGaps
-- Decompile time: 2.17 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local MetricGranularity = require(Parent.DataHydration.CreatorAnalytics).MetricGranularity

local function toIsoDay(a1) -- Line: 25; types: a1: number
    return DateTime.fromUnixTimestamp(a1):ToIsoDate()
end

return function(a1, a2) -- Line: 29; upvalues: MetricGranularity (val); types: a2: table?
    if a1 ~= nil and a2 ~= nil and a1.granularity == MetricGranularity.OneDay then
        local v1 = a2.endUnix - a2.endUnix % 86400
        local v2 = v1 - a2.lookbackSeconds + 86400

        if not (v1 < v2) then
            local v3 = (v1 - v2) / 86400 + 1

            if not (v3 > 2000) then
                local v4
                v3 = {}
                local v5 = nil

                for i, j in a1.dataPoints, nil, v5 do
                    v4 = DateTime.fromIsoDate(j.time)

                    if v4 ~= nil then
                        v3[v4.UnixTimestamp - v4.UnixTimestamp % 86400] = j
                    end
                end

                local v6 = {}
                local v7 = v2

                while v7 <= v1 do
                    v5 = v3[v7]
                    table.insert(
                        v6,
                        if v5 == nil then
                            {value = 0, time = DateTime.fromUnixTimestamp(v7):ToIsoDate()}
                        else
                            v5
                    )

                    v7 = v7 + 86400
                end

                return {dataPoints = v6, granularity = a1.granularity}
            end
        end

        return a1
    end

    return a1
end