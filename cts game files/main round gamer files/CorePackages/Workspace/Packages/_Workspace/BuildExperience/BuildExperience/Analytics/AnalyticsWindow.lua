-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.AnalyticsWindow
-- Decompile time: 2.87 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)
local MetricGranularity = CreatorAnalytics.MetricGranularity
local v1 = {LastWeek = "LastWeek", LastMonth = "LastMonth"}

local function dailyWindow(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: MetricGranularity (val)
    -- types: a1: string, a2: string, a3: number, a4: string
    return {
        id = a1,
        labelKey = a2,
        lookbackSeconds = a3 * 86400,
        days = a3,
        granularity = MetricGranularity.OneDay,
        creatorHubRangeType = a4,
    }
end

local v2 = {
    lookbackSeconds = 604800,
    days = 7,
    creatorHubRangeType = "Last7Days",
    id = v1.LastWeek,
    labelKey = AnalyticsKeys.ANALYTICS_WINDOW_LAST_WEEK,
    granularity = MetricGranularity.OneDay,
}
local v3 = {
    lookbackSeconds = 2419200,
    days = 28,
    creatorHubRangeType = "Last28Days",
    id = v1.LastMonth,
    labelKey = AnalyticsKeys.ANALYTICS_WINDOW_LAST_MONTH,
    granularity = MetricGranularity.OneDay,
}
local v4 = {v3, v2}
local v5 = {}

for i, j in v4 do
    v5[j.id] = j
end

return {
    Windows = v4,
    WindowById = v5,
    WindowId = v1,
    LastWeek = v2,
    LastMonth = v3,
    DEFAULT_WINDOW_ID = v1.LastWeek,
}