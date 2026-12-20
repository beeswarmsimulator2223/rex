-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.metricUnitTemplate
-- Decompile time: 1.43 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)
local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)

return {
    templateFor = function(a1) -- Line: 13; upvalues: AnalyticsUnit (val), AnalyticsKeys (val)
        if a1 == AnalyticsUnit.Percent then
            return AnalyticsKeys.ANALYTICS_PERCENT_TEMPLATE
        end

        if a1 == AnalyticsUnit.Minutes then
            return AnalyticsKeys.ANALYTICS_DURATION_MINUTES_TEMPLATE
        end

        if a1 == AnalyticsUnit.Temporal then
            return AnalyticsKeys.ANALYTICS_DURATION_TEMPLATE
        end

        return nil
    end,
    fillTemplate = function(a1, a2) -- Line: 24; types: a1: string, a2: string
        return (string.gsub(
            a1,
            "{number}",
            function() -- Line: 25; upvalues: a2 (val)
                return a2
            end
        ))
    end,
}