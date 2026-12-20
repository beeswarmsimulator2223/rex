-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.formatMetricValue
-- Decompile time: 3.80 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local NumberLocalization = (require(Parent.Localization)).NumberLocalization
local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)
local formatStatNumber = require(BuildExperience.Analytics.formatStatNumber)
local fillTemplate = (require(BuildExperience.Analytics.metricUnitTemplate)).fillTemplate

local function formatNumber(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: formatStatNumber (val), AnalyticsUnit (val), NumberLocalization (val)
    -- types: a1: number, a3: string, a4: string?
    if a4 ~= "Full" then
        return formatStatNumber(a1, a2, "Abbreviated", a3)
    end

    if a2 == AnalyticsUnit.Percent then
        return NumberLocalization.localizeDecimal(a1 * 100, a3, 2)
    end

    if a2 == AnalyticsUnit.Temporal then
        return NumberLocalization.localizeDecimal(a1 / 60, a3, 2)
    end

    return NumberLocalization.localizeDecimal(a1, a3, if a1 ~= math.floor(a1) then 2 else 0)
end

return function(a1, a2, a3, a4, a5)
    -- Line: 40
    -- upvalues: formatNumber (val), AnalyticsUnit (val), fillTemplate (val)
    -- types: a1: number, a3: string, a5: string?
    local v1 = formatNumber(a1, a2, a3, a5)

    if a2 == AnalyticsUnit.Percent then
        return fillTemplate(a4.percent, v1)
    end

    if a2 ~= AnalyticsUnit.Temporal and a2 ~= AnalyticsUnit.Minutes then
        return v1
    end

    return fillTemplate(a4.duration, v1)
end