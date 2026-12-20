-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAnalytics.fetchResourceMetric
-- Decompile time: 7.71 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)

require(Parent.HttpClient)

local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local FFlagBuildExperienceAnalyticsBreakdowns = require(DataHydration.CreatorAnalytics.FFlagBuildExperienceAnalyticsBreakdowns)
local pollAnalyticsOperation = require(script.Parent.pollAnalyticsOperation)
local CreatorAnalyticsStoreTypes = require(script.Parent.CreatorAnalyticsStoreTypes)
local MetricGranularity = CreatorAnalyticsStoreTypes.MetricGranularity
local FilterOperation = CreatorAnalyticsStoreTypes.FilterOperation
local u32 = {
    [MetricGranularity.OneMinute] = "METRIC_GRANULARITY_ONE_MINUTE",
    [MetricGranularity.HalfHour] = "METRIC_GRANULARITY_HALF_HOUR",
    [MetricGranularity.OneHour] = "METRIC_GRANULARITY_ONE_HOUR",
    [MetricGranularity.OneDay] = "METRIC_GRANULARITY_ONE_DAY",
    [MetricGranularity.OneWeek] = "METRIC_GRANULARITY_ONE_WEEK",
    [MetricGranularity.OneMonth] = "METRIC_GRANULARITY_ONE_MONTH",
    [MetricGranularity.None] = "METRIC_GRANULARITY_NONE",
}
local u47 = {
    [FilterOperation.Contains] = "FILTER_OPERATION_CONTAINS",
    [FilterOperation.NotContains] = "FILTER_OPERATION_NOT_CONTAINS",
    [FilterOperation.GreaterThan] = "FILTER_OPERATION_GT",
    [FilterOperation.GreaterThanOrEqual] = "FILTER_OPERATION_GTE",
    [FilterOperation.LessThan] = "FILTER_OPERATION_LT",
    [FilterOperation.LessThanOrEqual] = "FILTER_OPERATION_LTE",
    [FilterOperation.Match] = "FILTER_OPERATION_MATCH",
    [FilterOperation.Equals] = "FILTER_OPERATION_EQUALS",
    [FilterOperation.NotEqual] = "FILTER_OPERATION_NOT_EQUAL",
}

local function toRfc3339(a1) -- Line: 88; types: a1: number
    return (os.date("!%Y-%m-%dT%H:%M:%SZ", a1))
end

local function toSeries(a1, a2, a3) -- Line: 92; types: a1: table, a3: boolean
    local v1

    if a1.queryResult == nil then
        error({errorMessage = "analytics metric response missing queryResult"})
    end

    local values = a1.queryResult.values
    local v2 = if values == nil then nil else values[1]
    local dataPoints = if v2 == nil then nil else v2.dataPoints
    local v3 = nil

    if a3 then
        local v4 = {}

        if values == nil then
            v1 = a2
        else
            local breakdownValue, dataPoints_2, v5
            local v6 = nil
            local v7 = nil
            v1 = a2

            for i, j in values, v6, v7 do
                v5 = {}
                breakdownValue = j.breakdownValue or {}
                v5.breakdownValues = breakdownValue
                dataPoints_2 = j.dataPoints or {}
                v5.dataPoints = dataPoints_2

                table.insert(v4, v5)
            end
        end

        v3 = v4
    end

    return {dataPoints = dataPoints or {}, granularity = v1, values = v3}
end

return function(a1, a2)
    -- Line: 130
    -- upvalues: UrlBase (val), FFlagBuildExperienceAnalyticsBreakdowns (val), Promise (val), u32 (val), u47 (val)
    -- upvalues: pollAnalyticsOperation (val), toSeries (val)
    -- types: a2: table?
    local includeAdvancedFields, v1, v2
    local v3 = a2 or {}
    local baseUrl = v3.baseUrl or UrlBase.APIS
    local resourceType = if not (a1.resourceType ~= nil) then
        "RESOURCE_TYPE_UNIVERSE"
    else
        a1.resourceType
    local resourceId = if not v2 then tostring(a1.universeId) else a1.resourceId
    local filters = a1.filters
    local breakdowns = a1.breakdowns

    if v3.includeAdvancedFields == nil then
        includeAdvancedFields = v2

        if not includeAdvancedFields then
            includeAdvancedFields = FFlagBuildExperienceAnalyticsBreakdowns
        end
    else
        includeAdvancedFields = v3.includeAdvancedFields
    end

    local v4 = DateTime.fromIsoDate(a1.endTime)

    if v4 == nil then
        return Promise.reject({
            errorMessage = "invalid endTime for analytics metric query: " .. tostring(a1.endTime),
        })
    end

    local UnixTimestamp = v4.UnixTimestamp
    local v5 = {resourceType = resourceType, resourceId = resourceId, metric = a1.metric}
    local granularity = u32[a1.granularity] or a1.granularity
    v5.granularity = granularity
    v5.startTime = os.date("!%Y-%m-%dT%H:%M:%SZ", UnixTimestamp - a1.lookbackSeconds)
    v5.endTime = os.date("!%Y-%m-%dT%H:%M:%SZ", UnixTimestamp + 86400)

    if includeAdvancedFields then
        local v6

        if filters ~= nil and #filters > 0 then
            local operation, v7
            v6 = {}
            local v8 = nil
            v1 = nil

            for i, j in filters, v8, v1 do
                v7 = {dimension = j.dimension, values = j.values}
                operation = u47[j.operation] or j.operation
                v7.operation = operation

                table.insert(v6, v7)
            end

            v5.filter = v6
        end

        if breakdowns ~= nil and #breakdowns > 0 then
            v6 = {}

            for k, n in breakdowns do
                table.insert(
                    v6,
                    {dimensions = n.dimensions}
                )
            end

            v5.breakdown = v6
        end
    end

    v1 = {
        timeoutMessage = "analytics metric query did not complete after polling",
        network = v3.network,
        url = baseUrl .. "/analytics-query-gateway/v1/metrics/resource/" .. resourceType .. "/id/" .. resourceId,
        body = {query = v5},
    }
    local analyticsKey = v3.analyticsKey
        or (if not v2 then
            "build-experience.experience-analytics-metric"
        else
            "data-hydration.resource-analytics-metric")
    v1.analyticsKey = analyticsKey

    function v1.mapResult(a1_2)
        -- Line: 197
        -- upvalues: toSeries (upval), a1 (val), includeAdvancedFields (val)
        -- types: a1_2: table
        return (toSeries(a1_2, a1.granularity, includeAdvancedFields))
    end

    v1.delay = v3.delay

    return pollAnalyticsOperation(v1)
end