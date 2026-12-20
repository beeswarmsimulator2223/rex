-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.metricSeriesToChartPoints
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("Moments").Parent
require(Parent.AnalyticsMetricChart)
require(Parent.DataHydration.CreatorAnalytics)

local function toRfc3339(a1) -- Line: 34; types: a1: number
    return (os.date("!%Y-%m-%dT%H:%M:%SZ", a1))
end

return function(a1, a2) -- Line: 38; types: a2: table
    local v1
    local v2 = {}

    if a1 ~= nil then
        local v3, v4

        for i, j in a1.dataPoints do
            v3 = DateTime.fromIsoDate(j.time)

            if v3 ~= nil and type(j.value) == "number" then
                v4 = (math.floor(v3.UnixTimestamp / a2.bucketSeconds))
                    * a2.bucketSeconds
                v2[v4] = (v2[v4] or 0) + j.value
            end
        end
    end

    local v5 = {}
    local v6 = 0
    local v7 = false
    local v8 = (math.floor(a2.startUnix / a2.bucketSeconds)) * a2.bucketSeconds

    while v8 < a2.endUnix do
        v1 = v2[v8]

        if v1 == nil then
            v1 = 0
        else
            v7 = true
        end

        v6 = v6 + v1
        table.insert(
            v5,
            {time = os.date("!%Y-%m-%dT%H:%M:%SZ", v8), value = v1}
        )

        v8 = v8 + a2.bucketSeconds
    end

    return {points = v5, total = v6, hasData = v7}
end