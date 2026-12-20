-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.formatStatNumber
-- Decompile time: 2.96 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local NumberLocalization = require(Parent.Localization).NumberLocalization
local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)
local roundToDecimals = require(BuildExperience.Analytics.roundToDecimals)
local FFlagBuildAnalyticsTwoDecimalPlaces = require(BuildExperience.Flags.FFlagBuildAnalyticsTwoDecimalPlaces)

local function formatNumber(a1, a2, a3)
    -- Line: 26
    -- upvalues: NumberLocalization (val), FFlagBuildAnalyticsTwoDecimalPlaces (val)
    -- types: a1: number, a2: string?, a3: string
    if a2 == "Regular" then
        return NumberLocalization.localizeDecimal(a1, a3, 2)
    end

    if FFlagBuildAnalyticsTwoDecimalPlaces then
        return NumberLocalization.abbreviateDecimal(a1, a3, 2)
    end

    return NumberLocalization.abbreviate(a1, a3)
end

return function(a1, a2, a3, a4)
    -- Line: 36
    -- upvalues: AnalyticsUnit (val), NumberLocalization (val), formatNumber (val), roundToDecimals (val)
    -- upvalues: FFlagBuildAnalyticsTwoDecimalPlaces (val)
    -- types: a1: number, a3: string?, a4: string
    if a2 == AnalyticsUnit.Minutes then
        return NumberLocalization.localizeDecimal(a1, a4, 2)
    end

    if a2 == AnalyticsUnit.Percent then
        return formatNumber(a1 * 100, a3, a4)
    end

    if a2 ~= AnalyticsUnit.Temporal then
        return formatNumber(a1, a3, a4)
    end

    local v1 = a1 / 60

    if (math.abs(v1)) < 1 then
        return NumberLocalization.localizeDecimal(roundToDecimals(v1, 2), a4, 2)
    end

    return formatNumber(roundToDecimals(v1, if not FFlagBuildAnalyticsTwoDecimalPlaces then 1 else 2), a3, a4)
end