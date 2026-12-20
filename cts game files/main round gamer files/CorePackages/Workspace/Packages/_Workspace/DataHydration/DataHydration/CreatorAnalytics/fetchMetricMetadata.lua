-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAnalytics.fetchMetricMetadata
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
require(Parent.HttpClient)

local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local pollAnalyticsOperation = require(script.Parent.pollAnalyticsOperation)

require(script.Parent.CreatorAnalyticsStoreTypes)

local function toMap(a1) -- Line: 43; types: a1: table
    if a1.metricMetadataResult == nil then
        error({errorMessage = "analytics metadata response missing metricMetadataResult"})
    end

    local metadata = a1.metricMetadataResult.metadata
    local v1 = {}

    if metadata ~= nil then
        for i, j in metadata do
            if j.metric ~= nil and j.latestAvailableTime ~= nil then
                v1[j.metric] = j.latestAvailableTime
            end
        end
    end

    return v1
end

return function(a1, a2)
    -- Line: 64
    -- upvalues: UrlBase (val), pollAnalyticsOperation (val), toMap (val)
    -- types: a1: table, a2: table?
    local v1 = a2 or {}
    return pollAnalyticsOperation({
        analyticsKey = "build-experience.experience-analytics-metadata",
        timeoutMessage = "analytics metadata query did not complete after polling",
        network = v1.network,
        url = (v1.baseUrl or UrlBase.APIS) .. "/analytics-query-gateway/v1/metrics/metadata",
        body = {query = {metrics = a1}},
        mapResult = toMap,
        delay = v1.delay,
    })
end