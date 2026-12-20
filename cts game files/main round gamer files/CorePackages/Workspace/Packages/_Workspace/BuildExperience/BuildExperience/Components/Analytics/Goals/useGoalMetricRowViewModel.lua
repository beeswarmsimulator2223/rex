-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.useGoalMetricRowViewModel
-- Decompile time: 8.99 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local DataStatus = (require(Parent.DataHydration.CreatorAnalytics)).DataStatus

require(BuildExperience.Analytics.AnalyticsWindow)
require(BuildExperience.Analytics.Goals.GoalTypes)

local useGoalMetricSummary = require(BuildExperience.Analytics.Goals.useGoalMetricSummary)
local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)
local FFlagBuildAnalyticsFunnelTrackingCTA = require(BuildExperience.Flags.FFlagBuildAnalyticsFunnelTrackingCTA)
local formatStatNumber = require(BuildExperience.Analytics.formatStatNumber)
local FFlagBuildAnalyticsTwoDecimalPlaces = require(BuildExperience.Flags.FFlagBuildAnalyticsTwoDecimalPlaces)
local metricValueRoundsToZero = require(BuildExperience.Analytics.metricValueRoundsToZero)
local roundToDecimals = require(BuildExperience.Analytics.roundToDecimals)
local scaleValueToUnit = require(BuildExperience.Analytics.scaleValueToUnit)
local metricUnitTemplate = require(BuildExperience.Analytics.metricUnitTemplate)
local noDataPlaceholder = require(BuildExperience.Components.Analytics.noDataPlaceholder)

require(script.Parent.GoalMetricRowView)

local function getNumberValueText(a1, a2)
    -- Line: 71
    -- upvalues: LocalizationService (val), formatStatNumber (val), metricUnitTemplate (val)
    local v1 = formatStatNumber(a2.value, a1.format.unit, "Regular", LocalizationService.RobloxLocaleId)
    local v2 = metricUnitTemplate.templateFor(a1.format.unit)

    if v2 == nil then
        return {type = "raw", value = v1}
    end

    return {type = "translationTemplate", template = v2, values = {number = v1}}
end

local function getBreakdownValueText(a1, a2) -- Line: 86
    local format = a1.format

    if format.type == "custom" then
        return {type = "raw", value = format.formatter(a2.metric, a2.breakdown)}
    end

    local v1 = format.translationKeyFor(a2.metric, a2.breakdown)

    if v1 == nil then
        return {type = "empty"}
    end

    return {type = "translationKey", key = v1}
end

local function getNumberDelta(a1, a2)
    -- Line: 103
    -- upvalues: LocalizationService (val), metricValueRoundsToZero (val), scaleValueToUnit (val), AnalyticsUnit (val)
    -- upvalues: FFlagBuildAnalyticsTwoDecimalPlaces (val), roundToDecimals (val)
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local priorValue = a2.priorValue
    local trendPct = a2.trendPct

    if priorValue ~= nil and trendPct ~= nil then
        local v1 = scaleValueToUnit(priorValue, a1.format.unit)

        if not metricValueRoundsToZero(v1, a1.format.unit, nil, RobloxLocaleId)
            and not metricValueRoundsToZero(trendPct, AnalyticsUnit.Percent, nil, RobloxLocaleId) then
            v1 = roundToDecimals(math.abs(trendPct) * 100, if not FFlagBuildAnalyticsTwoDecimalPlaces then 1 else 2)
                / 100

            if v1 == 0 then
                return nil
            end

            return {magnitude = v1, isPositive = trendPct > 0}
        end

        return nil
    end

    return nil
end

local function getDeltaValueText(a1)
    -- Line: 129
    -- upvalues: LocalizationService (val), formatStatNumber (val), AnalyticsUnit (val), metricUnitTemplate (val)
    -- types: a1: table
    local v1 = formatStatNumber(a1.magnitude, AnalyticsUnit.Percent, "Regular", LocalizationService.RobloxLocaleId)
    local v2 = metricUnitTemplate.templateFor(AnalyticsUnit.Percent)

    if v2 == nil then
        return {type = "raw", value = v1}
    end

    return {type = "translationTemplate", template = v2, values = {number = v1}}
end

local function buildLocalizationRequest(a1) -- Line: 141; types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if j.type == "translationTemplate" then
            v1 = {j.template}

            for k, n in j.values do
                v1[k] = n
            end

            v2[i] = v1
        elseif j.type == "translationKey" then
            v2[i] = j.key
        end
    end

    return v2
end

return function(a1)
    -- Line: 158
    -- upvalues: useGoalMetricSummary (val), DataStatus (val), getNumberValueText (val), getBreakdownValueText (val)
    -- upvalues: getNumberDelta (val), getDeltaValueText (val), buildLocalizationRequest (val)
    -- upvalues: FFlagBuildAnalyticsFunnelTrackingCTA (val), AnalyticsKeys (val), useLocalization (val)
    -- upvalues: noDataPlaceholder (val)
    -- types: a1: table
    local v1
    local summary = a1.summary
    local v2 = useGoalMetricSummary(a1.universeId, summary.source, a1.window, a1.latestAvailableTime)
    local value = v2.value
    local v3 = a1.latestAvailableTime ~= nil
    local v4 = true

    if a1.metadataStatus ~= DataStatus.NotReady then
        v4 = false

        if a1.metadataStatus == DataStatus.Ready then
            v4 = v3 and v2.status == DataStatus.NotReady
        end
    end

    local v5 = nil

    if value == nil then
        v5 = {type = "empty"}
    elseif summary.kind == "number" then
        v5 = getNumberValueText(summary, value)
    elseif summary.kind == "breakdown" then
        v5 = getBreakdownValueText(summary, value)
    end

    local v6 = nil

    if value ~= nil and summary.kind == "number" then
        v6 = getNumberDelta(summary, value)
    end

    local v7 = buildLocalizationRequest({
        valueText = v5,
        deltaText = if v6 == nil then {type = "empty"} else getDeltaValueText(v6),
    })

    if FFlagBuildAnalyticsFunnelTrackingCTA then
        v7.addFunnelTracking = AnalyticsKeys.ANALYTICS_ADD_FUNNEL_TRACKING
        v7.funnelTrackingPrompt = AnalyticsKeys.ANALYTICS_FUNNEL_TRACKING_PROMPT
    end

    local v8 = useLocalization(v7)
    local value_2 = if v5.type ~= "empty" then
        if v5.type ~= "raw" then v8.valueText else v5.value
    else
        noDataPlaceholder
    local value_3 = nil

    if v1.type == "raw" then
        value_3 = v1.value
    elseif v1.type ~= "empty" then
        value_3 = v8.deltaText
    end

    local v9 = nil

    if FFlagBuildAnalyticsFunnelTrackingCTA and summary.id == "TopDropOffStep" then
        local onOpenChat = a1.onOpenChat
        local v10 = false

        if a1.metadataStatus == DataStatus.Ready then
            if not v3 then
                v10 = value == nil
            else
                v10 = false

                if v2.status == DataStatus.Ready then
                    v10 = value == nil
                end
            end
        end

        if v10 and onOpenChat ~= nil then
            local funnelTrackingPrompt = v8.funnelTrackingPrompt
            v9 = {
                text = v8.addFunnelTracking,
                onActivated = function() -- Line: 216; upvalues: onOpenChat (val), funnelTrackingPrompt (val)
                    onOpenChat(funnelTrackingPrompt)
                end,
            }
        end
    end

    local v11 = {
        emptyStateAction = v9,
        title = a1.title,
        valueText = value_2,
        icon = if summary.kind ~= "number" then nil else summary.icon,
        deltaText = value_3,
    }
    local isPositive = false

    if v6 ~= nil then
        isPositive = v6.isPositive
    end

    v11.isDeltaPositive = isPositive
    v11.isLoading = v4
    v11.layoutOrder = a1.layoutOrder
    v11.testId = a1.testId

    return v11
end