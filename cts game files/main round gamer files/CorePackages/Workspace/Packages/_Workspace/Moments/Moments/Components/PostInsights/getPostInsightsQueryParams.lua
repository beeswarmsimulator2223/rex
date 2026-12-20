-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.getPostInsightsQueryParams
-- Decompile time: 6.58 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)

require(Parent.MomentsTypes)
require(script.Parent.metricSeriesToChartPoints)

local u20 = table.freeze({
    views = "MomentsLifetimeVideoViews",
    watchTime = "MomentsLifetimeWatchTime",
    watchTimeNoReplay = "MomentsLifetimeWatchTimeNoReplay",
    joins = "MomentsLifetimeJoins",
})

local function toRfc3339(a1) -- Line: 54; types: a1: number
    return (os.date("!%Y-%m-%dT%H:%M:%SZ", a1))
end

local function floorTo(a1, a2) -- Line: 58; types: a1: number, a2: number
    return math.floor(a1 / a2) * a2
end

return function(a1, a2) -- Line: 63; upvalues: CreatorAnalytics (val), u20 (val); types: a2: number
    local recommendationMetadata = a1.recommendationMetadata
    local feedItemId = if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId

    if feedItemId ~= nil and feedItemId ~= "" and a1.creatorId ~= nil then
        local v1, v2
        local v3 = math.floor(a2 / 3600) * 3600
        local u16 = os.date("!%Y-%m-%dT%H:%M:%SZ", v3)
        local v4 = if a1.createdAt == nil then nil else DateTime.fromIsoDate(a1.createdAt)
        local UnixTimestamp = if v4 == nil then nil else v4.UnixTimestamp

        if UnixTimestamp == nil or not (a2 - UnixTimestamp < 259200) then
            v2 = math.ceil((v3 - 2592000) / 86400) * 86400

            if UnixTimestamp ~= nil then
                v2 = math.max(v2, (math.floor(UnixTimestamp / 86400)) * 86400)
            end

            v1 = {
                bucketSeconds = 86400,
                granularity = CreatorAnalytics.MetricGranularity.OneDay,
                startUnix = v2,
                endUnix = v3,
            }
        else
            v2 = math.min(math.floor(UnixTimestamp / 3600) * 3600, v3 - 3600)
            v1 = {
                bucketSeconds = 3600,
                granularity = CreatorAnalytics.MetricGranularity.OneHour,
                startUnix = v2,
                endUnix = v3,
            }
        end

        local u67 = {}
        u67[1] = {
            dimension = "FeedItem",
            values = {feedItemId},
            operation = CreatorAnalytics.FilterOperation.Equals,
        }

        local function query(a1_2, a2, a3)
            -- Line: 107
            -- upvalues: CreatorAnalytics (upval), a1 (val), u16 (val), u67 (val)
            -- types: a1_2: string, a3: number
            return {
                resourceType = CreatorAnalytics.ResourceType.Creator,
                resourceId = tostring(a1.creatorId),
                metric = a1_2,
                granularity = a2,
                lookbackSeconds = a3,
                endTime = u16,
                filters = u67,
            }
        end

        local None = CreatorAnalytics.MetricGranularity.None
        local v5 = {}
        local granularity = v1.granularity
        local v6 = v3 - v1.startUnix
        v5.views = {
            metric = "MomentsVideoViews",
            resourceType = CreatorAnalytics.ResourceType.Creator,
            resourceId = tostring(a1.creatorId),
            granularity = granularity,
            lookbackSeconds = v6,
            endTime = u16,
            filters = u67,
        }
        v5.window = v1
        v5.lifetime = {
            views = {
                lookbackSeconds = 2588400,
                resourceType = CreatorAnalytics.ResourceType.Creator,
                resourceId = tostring(a1.creatorId),
                metric = u20.views,
                granularity = None,
                endTime = u16,
                filters = u67,
            },
            watchTime = {
                lookbackSeconds = 2588400,
                resourceType = CreatorAnalytics.ResourceType.Creator,
                resourceId = tostring(a1.creatorId),
                metric = u20.watchTime,
                granularity = None,
                endTime = u16,
                filters = u67,
            },
            watchTimeNoReplay = {
                lookbackSeconds = 2588400,
                resourceType = CreatorAnalytics.ResourceType.Creator,
                resourceId = tostring(a1.creatorId),
                metric = u20.watchTimeNoReplay,
                granularity = None,
                endTime = u16,
                filters = u67,
            },
            joins = {
                lookbackSeconds = 2588400,
                resourceType = CreatorAnalytics.ResourceType.Creator,
                resourceId = tostring(a1.creatorId),
                metric = u20.joins,
                granularity = None,
                endTime = u16,
                filters = u67,
            },
        }

        return v5
    end

    return nil
end