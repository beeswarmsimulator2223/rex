-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CampaignStats.fetchCampaignStats
-- Decompile time: 10.88 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local Promise = require(Parent.Promise)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local pollAnalyticsOperation = require(DataHydration.pollAnalyticsOperation)

require(script.Parent.CampaignStatsTypes)

local WINDOW_DAYS = (require(script.Parent.CampaignStatsConstants)).WINDOW_DAYS
local v1 = {}

local function sumByCampaign(a1) -- Line: 59
    local v1 = {}

    if a1 ~= nil and a1.values ~= nil then
        local v2, value
        local v3 = nil
        local v4 = nil

        for i, j in a1.values, v3, v4 do
            value = nil

            if j.breakdownValue ~= nil then
                for k, n in j.breakdownValue do
                    if n.dimension == "CampaignId" then
                        value = n.value
                        break
                    end
                end
            end

            if value ~= nil and value ~= "RAQI_RESERVED_DIMENSION_VALUES_NO_VALUE" then
                v2 = 0

                if j.dataPoints ~= nil then
                    for m, i5 in j.dataPoints do
                        v2 = v2 + (i5.value or 0)
                    end
                end

                v1[value] = (v1[value] or 0) + v2
            end
        end

        return v1
    end

    return v1
end

local function queryMetricByCampaign(a1, a2, a3, a4)
    -- Line: 88
    -- upvalues: UrlBase (val), pollAnalyticsOperation (val), sumByCampaign (val)
    -- types: a1: string, a2: number, a3: table, a4: table
    return pollAnalyticsOperation({
        analyticsKey = "ads-campaign-stats.query",
        timeoutMessage = "analytics-query-gateway: campaign stats query did not complete",
        network = a4.network,
        url = ("%s/analytics-query-gateway/v1/metrics/resource/%s/id/%d"):format(a4.baseUrl or UrlBase.APIS, "RESOURCE_TYPE_UNIVERSE", a2),
        body = {
            resourceType = "RESOURCE_TYPE_UNIVERSE",
            resourceId = tostring(a2),
            query = {
                granularity = "METRIC_GRANULARITY_NONE",
                metric = a1,
                startTime = a3.startIso,
                endTime = a3.queryEndIso,
                breakdown = {{dimensions = {"CampaignId"}}},
                filter = {
                    {
                        dimension = "AttributionDateHour",
                        operation = "FILTER_OPERATION_GTE",
                        values = {(tostring(a3.startMs))},
                    },
                    {
                        dimension = "AttributionDateHour",
                        operation = "FILTER_OPERATION_LT",
                        values = {(tostring(a3.endMs))},
                    },
                },
            },
        },
        mapResult = function(a1) -- Line: 132; upvalues: sumByCampaign (upval)
            return (sumByCampaign(a1.queryResult))
        end,
    })
end

local function captureMetricOutcome(a1) -- Line: 139
    return a1:andThen(
        function(a1) -- Line: 140
            return {succeeded = true, value = a1}
        end,
        function(a1) -- Line: 145
            return {succeeded = false, value = {}}
        end
    )
end

function v1.fetchCampaignStats(a1, a2)
    -- Line: 156
    -- upvalues: WINDOW_DAYS (val), Promise (val), queryMetricByCampaign (val), captureMetricOutcome (val)
    -- types: a1: number, a2: table?
    local v1 = a2 or {}
    local nowMs = if v1.nowMs == nil then
        DateTime.now().UnixTimestampMillis
    else
        v1.nowMs
    local v2 = nowMs - nowMs % 3600000
    local v3 = v2 - WINDOW_DAYS * 86400000
    local v4 = {
        startMs = v3,
        endMs = v2,
        startIso = DateTime.fromUnixTimestampMillis(v3):ToIsoDate(),
        queryEndIso = DateTime.fromUnixTimestampMillis(v2 + 2592000000):ToIsoDate(),
    }

    return Promise.all({
        (queryMetricByCampaign("AdsUANumPlaysDefaultViewByUniverse", a1, v4, v1)):andThen(
            function(a1) -- Line: 140
                return {succeeded = true, value = a1}
            end,
            function(a1) -- Line: 145
                return {succeeded = false, value = {}}
            end
        ),
        (queryMetricByCampaign("AdsUANumClicksDefaultViewByUniverse", a1, v4, v1)):andThen(
            function(a1) -- Line: 140
                return {succeeded = true, value = a1}
            end,
            function(a1) -- Line: 145
                return {succeeded = false, value = {}}
            end
        ),
        (queryMetricByCampaign("AdsUANumImpressionsDefaultViewByUniverse", a1, v4, v1)):andThen(
            function(a1) -- Line: 140
                return {succeeded = true, value = a1}
            end,
            function(a1) -- Line: 145
                return {succeeded = false, value = {}}
            end
        ),
        (captureMetricOutcome(queryMetricByCampaign("AdsUAPlaytimeDefaultViewByUniverse", a1, v4, v1))),
    }):andThen(function(a1) -- Line: 179; types: a1: table
        local v1
        local v2 = a1[1]
        local v3 = a1[2]
        local v4 = a1[3]
        local v5 = a1[4]
        local u125 = {}

        local function entryFor(a1) -- Line: 186; upvalues: u125 (val); types: a1: string
            local v1 = u125[a1]

            if v1 == nil then
                u125[a1] = {plays = 0, adClicks = 0, adViews = 0, playtimeSeconds = 0}
            end

            return v1
        end

        local v6 = nil
        local v7 = nil

        for i, j in v2.value, v6, v7 do
            v1 = u125[i]

            if v1 == nil then
                u125[i] = {plays = 0, adClicks = 0, adViews = 0, playtimeSeconds = 0}
            end

            v1.plays = j
        end

        v6 = nil
        v7 = nil

        for k, n in v3.value, v6, v7 do
            v1 = u125[k]

            if v1 == nil then
                u125[k] = {plays = 0, adClicks = 0, adViews = 0, playtimeSeconds = 0}
            end

            v1.adClicks = n
        end

        v6 = nil
        v7 = nil

        for m, i5 in v4.value, v6, v7 do
            v1 = u125[m]

            if v1 == nil then
                u125[m] = {plays = 0, adClicks = 0, adViews = 0, playtimeSeconds = 0}
            end

            v1.adViews = i5
        end

        v6 = nil
        v7 = nil

        for i6, i7 in v5.value, v6, v7 do
            v1 = u125[i6]

            if v1 == nil then
                u125[i6] = {plays = 0, adClicks = 0, adViews = 0, playtimeSeconds = 0}
            end

            v1.playtimeSeconds = i7
        end

        return {
            byCampaign = u125,
            failedMetrics = {
                plays = not v2.succeeded,
                adClicks = not v3.succeeded,
                adViews = not v4.succeeded,
                playtimeSeconds = not v5.succeeded,
            },
        }
    end)
end

return v1