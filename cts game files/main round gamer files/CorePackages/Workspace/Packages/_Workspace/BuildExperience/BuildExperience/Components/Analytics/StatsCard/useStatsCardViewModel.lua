-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.StatsCard.useStatsCardViewModel
-- Decompile time: 4.24 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")

require(Parent.Foundation)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
require(script.Parent.StatsCardView)
require(BuildExperience.Analytics.AnalyticsUnit)
require(script.Parent.StatsCardValueFormat)

local formatStatNumber = require(BuildExperience.Analytics.formatStatNumber)
local metricValueRoundsToZero = require(BuildExperience.Analytics.metricValueRoundsToZero)
local metricUnitTemplate = require(BuildExperience.Analytics.metricUnitTemplate)
local noDataPlaceholder = require(BuildExperience.Components.Analytics.noDataPlaceholder)
local templateFor = metricUnitTemplate.templateFor

return function(a1)
    -- Line: 46
    -- upvalues: LocalizationService (val), formatStatNumber (val), templateFor (val), metricValueRoundsToZero (val)
    -- upvalues: useLocalization (val), noDataPlaceholder (val)
    -- types: a1: table
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local hasData = if a1.hasData ~= nil then a1.hasData else true
    local v1 = formatStatNumber(a1.statValue, a1.statUnit, a1.statValueFormat, RobloxLocaleId)
    local v2 = templateFor(a1.statUnit)
    local v3 = math.abs(a1.deltaValue)
    local v4 = hasData

    if v4 then
        v4 = false

        if v3 ~= 0 then
            v4 = not metricValueRoundsToZero(v3, a1.deltaUnit, a1.deltaValueFormat, RobloxLocaleId)
        end
    end

    local v5 = if not v4 then
        nil
    else
        formatStatNumber(v3, a1.deltaUnit, a1.deltaValueFormat, RobloxLocaleId)
    local v6 = templateFor(a1.deltaUnit)
    local v7 = {}

    if hasData and v2 ~= nil then
        v7.statText = {v2, number = v1}
    end

    if v4 and v6 ~= nil then
        v7.deltaText = {v6, number = v5}
    end

    local v8 = useLocalization(v7)
    local statText = if hasData then if v2 ~= nil then v8.statText else v1 else noDataPlaceholder
    local deltaText = nil

    if v4 then
        deltaText = if v6 ~= nil then v8.deltaText else v5
    end

    return {
        title = a1.title,
        statText = statText,
        statIcon = if not hasData then nil else a1.statIcon,
        statIconPosition = a1.statIconPosition,
        deltaText = deltaText,
        deltaIcon = a1.deltaIcon,
        deltaIconPosition = a1.deltaIconPosition,
        isDeltaPositive = hasData and 0 < a1.deltaValue,
        isLoading = a1.isLoading == true,
        isSelected = a1.isSelected,
        onActivated = a1.onActivated,
        layoutOrder = a1.layoutOrder,
        testId = a1.testId,
    }
end