-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAnalytics.createCreatorAnalyticsStore
-- Decompile time: 10.52 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)

require(Parent.HttpClient)

local FFlagBuildExperienceAnalyticsBreakdowns = require(DataHydration.CreatorAnalytics.FFlagBuildExperienceAnalyticsBreakdowns)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchResourceMetric = require(script.Parent.fetchResourceMetric)
local fetchMetricMetadata = require(script.Parent.fetchMetricMetadata)
local CreatorAnalyticsStoreTypes = require(script.Parent.CreatorAnalyticsStoreTypes)

local function encodeFilters(a1) -- Line: 60; upvalues: Cryo (val); types: a1: table
    local v1 = {}

    for i, j in (Cryo.List.sort(
        a1,
        function(a1, a2) -- Line: 62
            if a1.dimension == a2.dimension then
                return a1.operation < a2.operation
            else
                return a1.dimension < a2.dimension
            end
        end
    )) do
        table.insert(
            v1,
            {j.dimension, Cryo.List.sort(j.values), j.operation}
        )
    end

    return v1
end

local function decodeFilters(a1) -- Line: 79; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {dimension = j[1], values = j[2], operation = j[3]}
        )
    end

    return v1
end

local function encodeBreakdowns(a1) -- Line: 88; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {j.dimensions}
        )
    end

    return v1
end

local function decodeBreakdowns(a1) -- Line: 99; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {dimensions = j[1]}
        )
    end

    return v1
end

local function paramsKey(a1)
    -- Line: 108
    -- upvalues: encodeFilters (val), encodeBreakdowns (val), HttpService (val)
    -- types: a1: table
    return HttpService:JSONEncode({
        a1.resourceType,
        a1.resourceId,
        a1.metric,
        a1.granularity,
        a1.lookbackSeconds,
        a1.endTime,
        encodeFilters(
            a1.filters or {}
        ),
        encodeBreakdowns(
            a1.breakdowns or {}
        ),
        a1.includeAdvancedFields,
        a1.analyticsKey,
    })
end

local function paramsFromKey(a1)
    -- Line: 124
    -- upvalues: HttpService (val), decodeFilters (val), decodeBreakdowns (val)
    -- types: a1: string
    local v1 = HttpService:JSONDecode(a1)
    return {
        resourceType = v1[1],
        resourceId = v1[2],
        metric = v1[3],
        granularity = v1[4],
        lookbackSeconds = v1[5],
        endTime = v1[6],
        filters = if not v1[7] then nil else decodeFilters(v1[7]),
        breakdowns = if not v1[8] then nil else decodeBreakdowns(v1[8]),
        includeAdvancedFields = v1[9],
        analyticsKey = v1[10],
    }
end

local function toCachedUniverseMetricParams(a1)
    -- Line: 140
    -- upvalues: CreatorAnalyticsStoreTypes (val), FFlagBuildExperienceAnalyticsBreakdowns (val)
    return {
        analyticsKey = "build-experience.experience-analytics-metric",
        resourceType = CreatorAnalyticsStoreTypes.ResourceType.Universe,
        resourceId = tostring(a1.universeId),
        metric = a1.metric,
        granularity = a1.granularity,
        lookbackSeconds = a1.lookbackSeconds,
        endTime = a1.endTime,
        filters = if not FFlagBuildExperienceAnalyticsBreakdowns then nil else a1.filters,
        breakdowns = if not FFlagBuildExperienceAnalyticsBreakdowns then nil else a1.breakdowns,
        includeAdvancedFields = FFlagBuildExperienceAnalyticsBreakdowns,
    }
end

local function toCachedResourceMetricParams(a1) -- Line: 155
    return {
        includeAdvancedFields = true,
        analyticsKey = "data-hydration.resource-analytics-metric",
        resourceType = a1.resourceType,
        resourceId = a1.resourceId,
        metric = a1.metric,
        granularity = a1.granularity,
        lookbackSeconds = a1.lookbackSeconds,
        endTime = a1.endTime,
        filters = a1.filters,
        breakdowns = a1.breakdowns,
    }
end

local function metricsKey(a1) -- Line: 170; upvalues: HttpService (val); types: a1: table
    local v1 = table.clone(a1)
    table.sort(v1)

    return HttpService:JSONEncode(v1)
end

return function(a1)
    -- Line: 176
    -- upvalues: createDataCache (val), createDataResolver (val), paramsFromKey (val), fetchResourceMetric (val)
    -- upvalues: paramsKey (val), toCachedResourceMetricParams (val), toCachedUniverseMetricParams (val)
    -- upvalues: fetchMetricMetadata (val), HttpService (val), metricsKey (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = {}

    local function trackPoll(a1) -- Line: 184; upvalues: u3 (ref)
        u3[a1] = true
        a1:finally(function() -- Line: 186; upvalues: u3 (upval), a1 (val)
            u3[a1] = nil
        end)

        return a1
    end

    local u14 = createDataResolver({
        supportsMultiGet = false,
        cache = createDataCache(u2.seriesTtlSeconds or 86400, u2.failedTtlSeconds),
        fetchFn = function(a1, a2)
            -- Line: 197
            -- upvalues: paramsFromKey (upval), fetchResourceMetric (upval), u2 (val), u3 (ref)
            -- types: a1: string
            local v1 = paramsFromKey(a1)
            local u16 = fetchResourceMetric(
                v1,
                {
                    network = u2.network,
                    baseUrl = u2.baseUrl,
                    delay = u2.delay,
                    includeAdvancedFields = v1.includeAdvancedFields,
                    analyticsKey = v1.analyticsKey,
                }
            )
            u3[u16] = true

            u16:finally(function() -- Line: 186; upvalues: u3 (upval), u16 (val)
                u3[u16] = nil
            end)

            return u16
        end,
    })
    local u27 = createDataResolver({
        supportsMultiGet = false,
        cache = createDataCache(u2.metadataTtlSeconds or 600, u2.failedTtlSeconds),
        fetchFn = function(a1, a2)
            -- Line: 243
            -- upvalues: fetchMetricMetadata (upval), HttpService (upval), u2 (val), u3 (ref)
            -- types: a1: string
            local u15 = fetchMetricMetadata(
                HttpService:JSONDecode(a1),
                {network = u2.network, baseUrl = u2.baseUrl, delay = u2.delay}
            )
            u3[u15] = true

            u15:finally(function() -- Line: 186; upvalues: u3 (upval), u15 (val)
                u3[u15] = nil
            end)

            return u15
        end,
    })

    return {
        getAndFetchResourceMetric = function(a1) -- Line: 209; upvalues: u14 (val), paramsKey (upval), toCachedResourceMetricParams (upval)
            return (u14.getAndFetchItem(paramsKey((toCachedResourceMetricParams(a1)))))
        end,
        refetchResourceMetric = function(a1) -- Line: 227; upvalues: u14 (val), paramsKey (upval), toCachedResourceMetricParams (upval)
            u14.fetchItem(paramsKey((toCachedResourceMetricParams(a1))))
        end,
        getAndFetchMetric = function(a1) -- Line: 216; upvalues: u14 (val), paramsKey (upval), toCachedUniverseMetricParams (upval)
            return (u14.getAndFetchItem(paramsKey((toCachedUniverseMetricParams(a1)))))
        end,
        refetchMetric = function(a1) -- Line: 231; upvalues: u14 (val), paramsKey (upval), toCachedUniverseMetricParams (upval)
            u14.fetchItem(paramsKey((toCachedUniverseMetricParams(a1))))
        end,
        getAndFetchMetricMetadata = function(a1) -- Line: 255; upvalues: u27 (val), metricsKey (upval); types: a1: table
            return (u27.getAndFetchItem(metricsKey(a1)))
        end,
        dispose = function() -- Line: 260; upvalues: u3 (ref), u14 (val), u27 (val)
            local v1 = {}

            for i in u3 do
                table.insert(v1, i)
            end

            u3 = {}

            for j, k in v1 do
                k:cancel()
            end

            u14.dispose()
            u27.dispose()
        end,
    }
end