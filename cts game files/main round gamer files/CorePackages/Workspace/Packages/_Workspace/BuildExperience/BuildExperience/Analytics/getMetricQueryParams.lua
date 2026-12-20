-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.getMetricQueryParams
-- Decompile time: 1.14 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.CreatorAnalytics)
require(BuildExperience.Analytics.AnalyticsMetric)
require(BuildExperience.Analytics.AnalyticsWindow)

local FFlagBuildAnalyticsGoals = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)

return function(a1, a2, a3, a4) -- Line: 18; upvalues: FFlagBuildAnalyticsGoals (val); types: a1: number, a4: string
    return {
        universeId = a1,
        metric = a2.id,
        granularity = a3.granularity,
        lookbackSeconds = a3.lookbackSeconds * 2,
        endTime = a4,
        filters = if not FFlagBuildAnalyticsGoals then nil else a2.filters,
    }
end