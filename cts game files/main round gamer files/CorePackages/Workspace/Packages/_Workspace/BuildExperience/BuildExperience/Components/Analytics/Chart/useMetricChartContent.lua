-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Chart.useMetricChartContent
-- Decompile time: 9.71 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")

require(Parent.AnalyticsMetricChart)

local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)

require(Parent.DataHydration.CreatorAnalytics)
require(BuildExperience.Analytics.AnalyticsMetric)

local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)
require(BuildExperience.Analytics.AnalyticsWindow)

local fillMetricSeriesGaps = require(BuildExperience.Analytics.fillMetricSeriesGaps)
local formatMetricValue = require(BuildExperience.Analytics.formatMetricValue)
local formatMetricTimestamp = require(BuildExperience.Analytics.formatMetricTimestamp)
local metricValueRoundsToZero = require(BuildExperience.Analytics.metricValueRoundsToZero)

require(BuildExperience.Analytics.metricUnitTemplate)

local scaleValueToUnit = require(BuildExperience.Analytics.scaleValueToUnit)
local FFlagBuildAnalyticsGoals = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)
local noDataPlaceholder = require(BuildExperience.Components.Analytics.noDataPlaceholder)
local u75 = {
    AnalyticsKeys.ANALYTICS_MONTH_JAN,
    AnalyticsKeys.ANALYTICS_MONTH_FEB,
    AnalyticsKeys.ANALYTICS_MONTH_MAR,
    AnalyticsKeys.ANALYTICS_MONTH_APR,
    AnalyticsKeys.ANALYTICS_MONTH_MAY,
    AnalyticsKeys.ANALYTICS_MONTH_JUN,
    AnalyticsKeys.ANALYTICS_MONTH_JUL,
    AnalyticsKeys.ANALYTICS_MONTH_AUG,
    AnalyticsKeys.ANALYTICS_MONTH_SEP,
    AnalyticsKeys.ANALYTICS_MONTH_OCT,
    AnalyticsKeys.ANALYTICS_MONTH_NOV,
    AnalyticsKeys.ANALYTICS_MONTH_DEC,
}

return function(a1)
    -- Line: 80
    -- upvalues: LocalizationService (val), AnalyticsKeys (val), FFlagBuildAnalyticsGoals (val), AnalyticsUnit (val)
    -- upvalues: u75 (val), useLocalization (val), React (val), fillMetricSeriesGaps (val), scaleValueToUnit (val)
    -- upvalues: formatMetricValue (val), noDataPlaceholder (val), metricValueRoundsToZero (val)
    -- upvalues: formatMetricTimestamp (val)
    -- types: a1: table
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local metric = a1.metric
    local unit = metric.unit
    local v1 = {title = metric.titleKey, percent = AnalyticsKeys.ANALYTICS_PERCENT_TEMPLATE}
    local ANALYTICS_DURATION_MINUTES_TEMPLATE = if not FFlagBuildAnalyticsGoals then
        AnalyticsKeys.ANALYTICS_DURATION_TEMPLATE
    else
        if unit ~= AnalyticsUnit.Minutes then
            AnalyticsKeys.ANALYTICS_DURATION_TEMPLATE
        else
            AnalyticsKeys.ANALYTICS_DURATION_MINUTES_TEMPLATE
    v1.duration = ANALYTICS_DURATION_MINUTES_TEMPLATE

    for i, j in u75 do
        v1["month" .. i] = j
    end

    local v2 = useLocalization(v1)
    local title = v2.title
    local u34 = {}

    for k, n in u75 do
        u34[k] = v2["month" .. k]
    end

    local u45 = {percent = v2.percent, duration = v2.duration}
    local useMemo = React.useMemo
    local v3 = {a1.series, a1.window, a1.latestAvailableTime}
    local v4 = useMemo(
        function() -- Line: 115; upvalues: a1 (val), fillMetricSeriesGaps (upval)
            local v1 = nil

            if a1.window ~= nil and a1.latestAvailableTime ~= nil then
                local v2 = DateTime.fromIsoDate(a1.latestAvailableTime)

                if v2 ~= nil then
                    v1 = {
                        lookbackSeconds = a1.window.lookbackSeconds,
                        endUnix = v2.UnixTimestamp,
                    }
                end
            end

            return fillMetricSeriesGaps(a1.series, v1)
        end,
        v3
    )
    local dataPoints = if v4 == nil then nil else v4.dataPoints
    local granularity = if v4 == nil then "None" else v4.granularity
    local v5 = scaleValueToUnit(a1.latest or 0, unit)
    local v6 = if not a1.hasData then
        noDataPlaceholder
    else
        if a1.latest == nil then
            noDataPlaceholder
        else
            formatMetricValue(v5, unit, RobloxLocaleId, u45)
    local v7 = if a1.priorValue == nil then nil else scaleValueToUnit(a1.priorValue, unit)
    local v8 = true

    if v7 ~= nil then
        v8 = not metricValueRoundsToZero(v7, unit, nil, RobloxLocaleId)
    end

    local v9 = nil
    local v10 = false

    if a1.hasData then
        if not v8 then
            if not metricValueRoundsToZero(v5, unit, nil, RobloxLocaleId) then
                v9 = formatMetricValue(v5, unit, RobloxLocaleId, u45)
                v10 = v5 > 0
            end
        elseif not metricValueRoundsToZero(a1.trendPct, AnalyticsUnit.Percent, nil, RobloxLocaleId) then
            v9 = formatMetricValue(math.abs(a1.trendPct), AnalyticsUnit.Percent, RobloxLocaleId, u45)
            v10 = 0 < a1.trendPct
        end
    end

    return {
        layoutOrder = a1.layoutOrder,
        plotId = metric.id,
        series = if dataPoints == nil then nil else {{id = metric.id, name = title, points = dataPoints}},
        hasData = a1.hasData,
        title = title,
        summary = a1.summary,
        valueText = v6,
        icon = if not a1.hideIcon then metric.chartIcon or metric.icon else nil,
        deltaText = v9,
        isDeltaPositive = v10,
        yAxisFormatter = function(a1)
            -- Line: 173
            -- upvalues: formatMetricValue (upval), scaleValueToUnit (upval), unit (val), RobloxLocaleId (val)
            -- upvalues: u45 (val)
            -- types: a1: table
            return formatMetricValue(scaleValueToUnit(a1.value, unit), unit, RobloxLocaleId, u45)
        end,
        xAxisFormatter = function(a1)
            -- Line: 176
            -- upvalues: formatMetricTimestamp (upval), granularity (val), u34 (val)
            -- types: a1: table
            return formatMetricTimestamp(a1.value, granularity, u34)
        end,
        tooltipFormatters = {
            formatXForPoint = function(a1)
                -- Line: 180
                -- upvalues: formatMetricTimestamp (upval), granularity (val), u34 (val)
                -- types: a1: string
                return formatMetricTimestamp(a1, granularity, u34)
            end,
            formatSeriesValueForPoint = function(a1)
                -- Line: 184
                -- upvalues: formatMetricValue (upval), scaleValueToUnit (upval), unit (val), RobloxLocaleId (val)
                -- upvalues: u45 (val)
                -- types: a1: table
                return formatMetricValue(scaleValueToUnit(a1.y, unit), unit, RobloxLocaleId, u45, "Full")
            end,
        },
    }
end