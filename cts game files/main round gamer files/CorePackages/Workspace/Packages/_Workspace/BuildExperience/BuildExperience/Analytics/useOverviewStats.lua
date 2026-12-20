-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.useOverviewStats
-- Decompile time: 5.41 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.CreatorAnalytics)

local AnalyticsMetric = require(BuildExperience.Analytics.AnalyticsMetric)
require(BuildExperience.Analytics.AnalyticsWindow)

local useExperienceMetricSeries = require(BuildExperience.Analytics.useExperienceMetricSeries)

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: useExperienceMetricSeries (val), AnalyticsMetric (val)
    -- types: a1: number
    local function latestFor(a1) -- Line: 28; upvalues: a3 (val)
        if a3 ~= nil then
            return a3[a1.id]
        end

        return nil
    end

    local DailyActiveUsers = AnalyticsMetric.DailyActiveUsers
    local DailyActiveUsers_2 = AnalyticsMetric.DailyActiveUsers
    local v1 = useExperienceMetricSeries(a1, DailyActiveUsers, a2, if a3 == nil then nil else a3[DailyActiveUsers_2.id])
    local TotalPlaytime = AnalyticsMetric.TotalPlaytime
    local TotalPlaytime_2 = AnalyticsMetric.TotalPlaytime
    local v2 = useExperienceMetricSeries(a1, TotalPlaytime, a2, if a3 == nil then nil else a3[TotalPlaytime_2.id])
    local PlaythroughRate = AnalyticsMetric.PlaythroughRate
    local PlaythroughRate_2 = AnalyticsMetric.PlaythroughRate
    local v3 = useExperienceMetricSeries(a1, PlaythroughRate, a2, if a3 == nil then nil else a3[PlaythroughRate_2.id])
    local D1Retention = AnalyticsMetric.D1Retention
    local D1Retention_2 = AnalyticsMetric.D1Retention
    local v4 = useExperienceMetricSeries(a1, D1Retention, a2, if a3 == nil then nil else a3[D1Retention_2.id])
    local PayerConversion = AnalyticsMetric.PayerConversion
    local PayerConversion_2 = AnalyticsMetric.PayerConversion
    local v5 = useExperienceMetricSeries(a1, PayerConversion, a2, if a3 == nil then nil else a3[PayerConversion_2.id])
    local Arppu = AnalyticsMetric.Arppu
    local Arppu_2 = AnalyticsMetric.Arppu

    return {
        [AnalyticsMetric.DailyActiveUsers.id] = v1,
        [AnalyticsMetric.TotalPlaytime.id] = v2,
        [AnalyticsMetric.PlaythroughRate.id] = v3,
        [AnalyticsMetric.D1Retention.id] = v4,
        [AnalyticsMetric.PayerConversion.id] = v5,
        [AnalyticsMetric.Arppu.id] = useExperienceMetricSeries(a1, Arppu, a2, if a3 == nil then nil else a3[Arppu_2.id]),
    }
end