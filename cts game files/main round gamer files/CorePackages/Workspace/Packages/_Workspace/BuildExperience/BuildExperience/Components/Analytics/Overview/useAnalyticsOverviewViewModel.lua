-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Overview.useAnalyticsOverviewViewModel
-- Decompile time: 17.07 ms

local v1, v2, v3, v4
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local NumberLocalization = Localization.NumberLocalization
local useLocalization = Localization.Hooks.useLocalization
local IconName = Foundation.Enums.IconName
local DataStatus = require(Parent.DataHydration.CreatorAnalytics).DataStatus
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)
local AnalyticsMetric = require(BuildExperience.Analytics.AnalyticsMetric)
local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)
local AnalyticsWindow = require(BuildExperience.Analytics.AnalyticsWindow)
local useMetricMetadata = require(BuildExperience.Analytics.useMetricMetadata)
local useOverviewStats = require(BuildExperience.Analytics.useOverviewStats)
local useInstantStats = require(BuildExperience.Analytics.useInstantStats)

require(BuildExperience.Components.Analytics.StatsCard.StatsCard)
require(script.Parent.InstantStatCard)
require(script.Parent.AnalyticsOverviewView)

local metricValueRoundsToZero = require(BuildExperience.Analytics.metricValueRoundsToZero)
local scaleValueToUnit = require(BuildExperience.Analytics.scaleValueToUnit)
local u82 = {}

for i, j in AnalyticsMetric.OverviewMetrics do
    table.insert(u82, j.id)
end

local noDataPlaceholder = require(BuildExperience.Components.Analytics.noDataPlaceholder)

return function(a1, a2, a3, a4, a5)
    -- Line: 63
    -- upvalues: LocalizationService (val), useMetricMetadata (val), u82 (val), useOverviewStats (val)
    -- upvalues: useInstantStats (val), AnalyticsKeys (val), AnalyticsWindow (val), AnalyticsMetric (val)
    -- upvalues: useLocalization (val), scaleValueToUnit (val), DataStatus (val), metricValueRoundsToZero (val)
    -- upvalues: AnalyticsUnit (val), React (val), IconName (val), NumberLocalization (val), noDataPlaceholder (val)
    -- types: a1: number, a5: function
    local Percent, trendPct, v1, v2, v3, v4, v5, v6, v7
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local v8 = useMetricMetadata(u82)
    local v9 = useOverviewStats(a1, a2, v8.latestByMetric)
    local u348 = useInstantStats(a1)
    local v10 = {
        overviewTitle = AnalyticsKeys.ANALYTICS_OVERVIEW_TITLE,
        keyStatsTitle = AnalyticsKeys.ANALYTICS_KEY_STATS_TITLE,
        visits = AnalyticsKeys.ANALYTICS_INSTANT_VISITS,
        players = AnalyticsKeys.ANALYTICS_INSTANT_PLAYERS,
        likes = AnalyticsKeys.ANALYTICS_INSTANT_LIKES,
    }
    v10[AnalyticsWindow.LastWeek.id] = AnalyticsWindow.LastWeek.labelKey
    v10[AnalyticsWindow.LastMonth.id] = AnalyticsWindow.LastMonth.labelKey
    local v11 = table.clone(v10)

    for i, j in AnalyticsMetric.OverviewMetrics do
        v11[j.id] = j.titleKey
    end

    local u350 = useLocalization(v11)

    local function copy(a1) -- Line: 92; upvalues: u350 (val); types: a1: string
        return u350[a1]
    end

    local function titleFor(a1) -- Line: 95; upvalues: u350 (val)
        return u350[a1.id]
    end

    local v12 = {}
    local v13 = nil
    local v14 = nil

    for k, n in AnalyticsMetric.OverviewMetrics, v13, v14 do
        v1 = v9[n.id]
        v2 = scaleValueToUnit(v1.latest or 0, n.unit)
        v3 = false

        if v8.latestByMetric ~= nil then
            v3 = v8.latestByMetric[n.id] ~= nil
        end

        v4 = true

        if v8.status ~= DataStatus.NotReady then
            v4 = false

            if v8.status == DataStatus.Ready then
                v4 = v3 and v1.status == DataStatus.NotReady
            end
        end

        v5 = if v1.priorValue == nil then nil else scaleValueToUnit(v1.priorValue, n.unit)
        v6 = true

        if v5 ~= nil then
            v6 = not metricValueRoundsToZero(v5, n.unit, nil, RobloxLocaleId)
        end

        trendPct = if not v6 then v2 else v1.trendPct
        Percent = if not v6 then n.unit else AnalyticsUnit.Percent
        v7 = {
            title = u350[n.id],
            statValue = v2,
            statUnit = n.unit,
            statIcon = n.icon,
            deltaValue = trendPct,
            deltaUnit = Percent,
            hasData = v1.hasData,
            isLoading = v4,
            isSelected = n.id == v15,
            onActivated = if not v1.hasData then
                nil
            else
                function() -- Line: 136; upvalues: a5 (val), n (val)
                    a5(n.id)
                end,
            layoutOrder = k,
            testId = "stat-" .. n.id,
        }
        v12[k] = v7
    end

    local visits = u350.visits
    local players = u350.players
    local likes = u350.likes
    v1 = {u348, RobloxLocaleId, visits, players, likes}
    local v16 = React.useMemo(
        function()
            -- Line: 146
            -- upvalues: visits (val), IconName (upval), u348 (val), players (val), likes (val)
            -- upvalues: NumberLocalization (upval), RobloxLocaleId (val), noDataPlaceholder (upval)
            local v1
            local v2 = {
                {
                    key = "visits",
                    label = visits,
                    icon = IconName.Eye,
                    value = u348.visits,
                    isLoading = u348.visitsLoading,
                },
                {
                    key = "players",
                    label = players,
                    icon = IconName.ThreePeople,
                    value = u348.players,
                    isLoading = u348.playersLoading,
                },
                {
                    key = "likes",
                    label = likes,
                    icon = IconName.ThumbUp,
                    value = u348.likes,
                    isLoading = u348.likesLoading,
                },
            }
            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in v2, v4, v5 do
                v1 = {
                    label = j.label,
                    valueText = if j.value == nil then
                        noDataPlaceholder
                    else
                        NumberLocalization.localize(j.value, RobloxLocaleId),
                    icon = j.icon,
                    isLoading = j.isLoading,
                    testId = "instant-" .. j.key,
                }
                v3[i] = v1
            end

            return v3
        end,
        v1
    )
    local v17 = {}

    for m, i5 in AnalyticsWindow.Windows do
        v6 = {id = i5.id, label = u350[i5.id]}
        v17[m] = v6
    end

    v1 = nil

    if v18 ~= nil and AnalyticsMetric.MetricById[v18] ~= nil then
        v1 = {
            metricId = v18,
            universeId = v19,
            window = v20,
            latestAvailableTime = if v8.latestByMetric == nil then nil else v8.latestByMetric[v18],
            metadataStatus = v8.status,
        }
    end

    return {
        overviewTitle = u350.overviewTitle,
        keyStatsTitle = u350.keyStatsTitle,
        instantStats = v16,
        statsCards = v12,
        windows = v17,
        sheet = v1,
    }
end