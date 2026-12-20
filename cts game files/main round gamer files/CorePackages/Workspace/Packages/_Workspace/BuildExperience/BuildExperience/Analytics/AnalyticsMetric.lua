-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.AnalyticsMetric
-- Decompile time: 5.39 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)
local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)
local FFlagBuildAnalyticsGoals = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)
local MetricId = CreatorAnalytics.MetricId
local IconName = Foundation.Enums.IconName
local v1 = {overviewPath = "analytics/engagement", id = MetricId.DailyActiveUsers}
local ANALYTICS_OVERVIEW_METRIC_TITLE_DAILY_ACTIVE_USERS = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_DAILY_ACTIVE_USERS
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_DAILY_ACTIVE_USERS
v1.titleKey = ANALYTICS_OVERVIEW_METRIC_TITLE_DAILY_ACTIVE_USERS
v1.unit = AnalyticsUnit.Scalar
v1.chartIcon = IconName.ThreePeople
local ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_DAILY_ACTIVE_USERS
else
    AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD
v1.summaryKey = ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD
local ANALYTICS_OVERVIEW_METRIC_DESC_DAILY_ACTIVE_USERS = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_DESC_DAILY_ACTIVE_USERS
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_DESC_DAILY_ACTIVE_USERS
v1.descriptionKey = ANALYTICS_OVERVIEW_METRIC_DESC_DAILY_ACTIVE_USERS
v1.improvementKey = AnalyticsKeys.ANALYTICS_IMPROVE_DAILY_ACTIVE_USERS
v1.analyzeNameKey = AnalyticsKeys.ANALYTICS_METRIC_ANALYZE_NAME_DAILY_ACTIVE_USERS
local v2 = {
    overviewPath = "analytics/engagement",
    id = MetricId.TotalPlayTimeHours,
    titleKey = AnalyticsKeys.ANALYTICS_METRIC_TITLE_TOTAL_PLAYTIME,
    unit = AnalyticsUnit.Temporal,
    chartIcon = IconName.Clock,
    summaryKey = AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_TOTAL_PLAYTIME,
    descriptionKey = AnalyticsKeys.ANALYTICS_METRIC_DESC_TOTAL_PLAYTIME,
    analyzeNameKey = AnalyticsKeys.ANALYTICS_METRIC_ANALYZE_NAME_TOTAL_PLAYTIME,
}
local v3 = {
    overviewPath = "analytics/acquisition",
    requiredMilestone = "universe_first_home_recommendation_impression_achieved",
    id = MetricId.RFYPlayThroughRate,
    titleKey = AnalyticsKeys.ANALYTICS_METRIC_TITLE_PLAYTHROUGH_RATE,
    unit = AnalyticsUnit.Percent,
    chartIcon = IconName.CirclePlay,
}
local ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD_2 = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_PLAYTHROUGH_RATE
else
    AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD
v3.summaryKey = ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD_2
v3.descriptionKey = AnalyticsKeys.ANALYTICS_METRIC_DESC_PLAYTHROUGH_RATE
v3.analyzeNameKey = AnalyticsKeys.ANALYTICS_METRIC_ANALYZE_NAME_PLAYTHROUGH_RATE
local v4 = {overviewPath = "analytics/retention", id = MetricId.ForwardD1Retention}
local ANALYTICS_OVERVIEW_METRIC_TITLE_D1_RETENTION = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_D1_RETENTION
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_D1_RETENTION
v4.titleKey = ANALYTICS_OVERVIEW_METRIC_TITLE_D1_RETENTION
v4.unit = AnalyticsUnit.Percent
v4.chartIcon = IconName.ArrowRotateRight
local ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD_3 = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_D1_RETENTION
else
    AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD
v4.summaryKey = ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD_3
local ANALYTICS_OVERVIEW_METRIC_DESC_D1_RETENTION = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_DESC_D1_RETENTION
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_DESC_D1_RETENTION
v4.descriptionKey = ANALYTICS_OVERVIEW_METRIC_DESC_D1_RETENTION
v4.improvementKey = AnalyticsKeys.ANALYTICS_IMPROVE_D1_RETENTION
v4.analyzeNameKey = AnalyticsKeys.ANALYTICS_METRIC_ANALYZE_NAME_D1_RETENTION
local v5 = {overviewPath = "analytics/monetization", id = MetricId.PayingUsersCVR}
local ANALYTICS_OVERVIEW_METRIC_TITLE_PAYER_CONVERSION = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_PAYER_CONVERSION
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_PAYER_CONVERSION
v5.titleKey = ANALYTICS_OVERVIEW_METRIC_TITLE_PAYER_CONVERSION
v5.unit = AnalyticsUnit.Percent
v5.chartIcon = IconName.PersonCheck
local ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD_4 = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_PAYER_CONVERSION
else
    AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD
v5.summaryKey = ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD_4
local ANALYTICS_OVERVIEW_METRIC_DESC_PAYER_CONVERSION = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_DESC_PAYER_CONVERSION
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_DESC_PAYER_CONVERSION
v5.descriptionKey = ANALYTICS_OVERVIEW_METRIC_DESC_PAYER_CONVERSION
v5.improvementKey = AnalyticsKeys.ANALYTICS_IMPROVE_PAYER_CONVERSION
v5.analyzeNameKey = AnalyticsKeys.ANALYTICS_METRIC_ANALYZE_NAME_PAYER_CONVERSION
local v6 = {
    overviewPath = "analytics/monetization",
    id = MetricId.AverageRevenuePerPayingUser,
    titleKey = AnalyticsKeys.ANALYTICS_METRIC_TITLE_ARPPU,
    unit = AnalyticsUnit.Scalar,
    icon = IconName.Robux,
    chartIcon = IconName.Robux,
    summaryKey = AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_ARPPU,
    descriptionKey = AnalyticsKeys.ANALYTICS_METRIC_DESC_ARPPU,
    analyzeNameKey = AnalyticsKeys.ANALYTICS_METRIC_ANALYZE_NAME_ARPPU,
}
local v7 = {overviewPath = "analytics/engagement", id = MetricId.AveragePlayTimeMinutesPerDAU}
local ANALYTICS_OVERVIEW_METRIC_TITLE_NEW_USER_SESSION_TIME = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_NEW_USER_SESSION_TIME
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_NEW_USER_SESSION_TIME
v7.titleKey = ANALYTICS_OVERVIEW_METRIC_TITLE_NEW_USER_SESSION_TIME
v7.summaryKey = AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD
v7.unit = AnalyticsUnit.Minutes
local ANALYTICS_OVERVIEW_METRIC_TITLE_NEW_USER_SESSION_TIME_2 = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_NEW_USER_SESSION_TIME
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_NEW_USER_SESSION_TIME
v7.analyzeNameKey = ANALYTICS_OVERVIEW_METRIC_TITLE_NEW_USER_SESSION_TIME_2
v7.descriptionKey = AnalyticsKeys.ANALYTICS_METRIC_DESC_NEW_USER_SESSION_TIME
v7.improvementKey = AnalyticsKeys.ANALYTICS_IMPROVE_NEW_USER_SESSION_TIME
v7.filters = {{dimension = "IsNewUser", operation = "Equals", values = {"New"}}}
local v8 = {overviewPath = "analytics/retention", id = MetricId.ForwardD7Retention}
local ANALYTICS_OVERVIEW_METRIC_TITLE_D7_RETENTION = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_D7_RETENTION
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_D7_RETENTION
v8.titleKey = ANALYTICS_OVERVIEW_METRIC_TITLE_D7_RETENTION
v8.summaryKey = AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD
v8.unit = AnalyticsUnit.Percent
local ANALYTICS_OVERVIEW_METRIC_TITLE_D7_RETENTION_2 = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_D7_RETENTION
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_D7_RETENTION
v8.analyzeNameKey = ANALYTICS_OVERVIEW_METRIC_TITLE_D7_RETENTION_2
v8.descriptionKey = AnalyticsKeys.ANALYTICS_METRIC_DESC_D7_RETENTION
v8.improvementKey = AnalyticsKeys.ANALYTICS_IMPROVE_D7_RETENTION
local v9 = {overviewPath = "analytics/monetization", id = MetricId.DailyRevenue}
local ANALYTICS_OVERVIEW_METRIC_TITLE_ROBUX_SPENT = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_ROBUX_SPENT
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_ROBUX_SPENT
v9.titleKey = ANALYTICS_OVERVIEW_METRIC_TITLE_ROBUX_SPENT
v9.summaryKey = AnalyticsKeys.ANALYTICS_METRIC_SUMMARY_AVERAGE_OVER_SELECTED_PERIOD
v9.unit = AnalyticsUnit.Scalar
local ANALYTICS_OVERVIEW_METRIC_TITLE_ROBUX_SPENT_2 = if not FFlagBuildAnalyticsGoals then
    AnalyticsKeys.ANALYTICS_METRIC_TITLE_ROBUX_SPENT
else
    AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_ROBUX_SPENT
v9.analyzeNameKey = ANALYTICS_OVERVIEW_METRIC_TITLE_ROBUX_SPENT_2
v9.descriptionKey = AnalyticsKeys.ANALYTICS_METRIC_DESC_ROBUX_SPENT
v9.improvementKey = AnalyticsKeys.ANALYTICS_IMPROVE_ROBUX_SPENT
local v10 = {v1, v2, v3, v4, v5, v6}
local v11 = {}

for i, j in v10 do
    v11[j.id] = j
end

return {
    OverviewMetrics = v10,
    MetricById = v11,
    DailyActiveUsers = v1,
    TotalPlaytime = v2,
    PlaythroughRate = v3,
    D1Retention = v4,
    PayerConversion = v5,
    Arppu = v6,
    NewUserSessionTime = v7,
    D7Retention = v8,
    RobuxSpent = v9,
}