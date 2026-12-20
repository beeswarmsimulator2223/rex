-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.Goals.Goals
-- Decompile time: 4.86 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)
local AnalyticsUnit = require(BuildExperience.Analytics.AnalyticsUnit)
local AnalyticsMetric = require(BuildExperience.Analytics.AnalyticsMetric)
local GoalLockedActionId = require(BuildExperience.Analytics.Goals.GoalLockedActionId)
local GoalMetricSummarySources = require(BuildExperience.Analytics.Goals.GoalMetricSummarySources)

require(BuildExperience.Analytics.Goals.GoalTypes)

local MetricId = CreatorAnalytics.MetricId
local u41 = {
    Charts = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_CHARTS,
    ContinueToPlay = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_CONTINUE_TO_PLAY,
    CrossGame = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_CROSS_GAME,
    Curation = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_CURATION,
    Friends = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_FRIENDS,
    HomeNonRecommendation = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_HOME_NON_RECOMMENDATION,
    HomeRecommendation = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_HOME_RECOMMENDATION,
    Moments = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_MOMENTS,
    Others = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_OTHERS,
    PortalAds = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_PORTAL_ADS,
    Search = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_SEARCH,
    SearchAds = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_SEARCH_ADS,
    SponsoredAds = AnalyticsKeys.ANALYTICS_ACQUISITION_SOURCE_SPONSORED_ADS,
}

return {
    Goals = {
        {
            id = "GetMorePlayers",
            unlockMilestone = "universe_dau_5_achieved",
            titleKey = AnalyticsKeys.ANALYTICS_GOAL_TITLE_GET_MORE_PLAYERS,
            charts = {AnalyticsMetric.DailyActiveUsers, AnalyticsMetric.PlaythroughRate},
            metricSummaries = {
                {
                    kind = "number",
                    id = "DailyActiveUsers",
                    titleKey = AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_DAILY_ACTIVE_USERS,
                    source = GoalMetricSummarySources.summary({metric = MetricId.DailyActiveUsers}),
                    format = {unit = AnalyticsUnit.Scalar},
                },
                {
                    kind = "number",
                    id = "PlaythroughRate",
                    requiredMilestone = "universe_first_home_recommendation_impression_achieved",
                    titleKey = AnalyticsKeys.ANALYTICS_METRIC_TITLE_PLAYTHROUGH_RATE,
                    source = GoalMetricSummarySources.summary({metric = MetricId.RFYPlayThroughRate}),
                    format = {unit = AnalyticsUnit.Percent},
                },
                {
                    kind = "breakdown",
                    id = "TopAcquisitionSource",
                    titleKey = AnalyticsKeys.ANALYTICS_METRIC_TITLE_TOP_ACQUISITION_SOURCE,
                    source = GoalMetricSummarySources.topBreakdown({
                        dimension = "SessionAcquisitionSource",
                        metric = MetricId.UniqueUsersWithPlaySessions,
                    }),
                    format = {
                        type = "translated",
                        translationKeyFor = function(a1, a2) -- Line: 66; upvalues: u41 (val)
                            return u41[a2.value]
                        end,
                    },
                },
            },
            locked = {
                messageKey = AnalyticsKeys.ANALYTICS_GOAL_LOCKED_GET_MORE_PLAYERS,
                actions = {
                    primary = {
                        id = GoalLockedActionId.CreateAd,
                        textKey = AnalyticsKeys.ANALYTICS_GOAL_ACTION_CREATE_AD,
                    },
                    secondary = {
                        id = GoalLockedActionId.ShareWithFriends,
                        textKey = AnalyticsKeys.ANALYTICS_GOAL_ACTION_SHARE_WITH_FRIENDS,
                    },
                },
            },
        },
        {
            id = "FirstImpression",
            unlockMilestone = "universe_dau_5_achieved",
            titleKey = AnalyticsKeys.ANALYTICS_GOAL_TITLE_FIRST_IMPRESSION,
            charts = {AnalyticsMetric.NewUserSessionTime},
            metricSummaries = {
                {
                    kind = "number",
                    id = "NewUserSessionTime",
                    titleKey = AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_NEW_USER_SESSION_TIME,
                    source = GoalMetricSummarySources.summary({
                        metric = MetricId.AveragePlayTimeMinutesPerDAU,
                        filters = {{dimension = "IsNewUser", operation = "Equals", values = {"New"}}},
                    }),
                    format = {unit = AnalyticsUnit.Minutes},
                },
                {
                    kind = "number",
                    id = "FirstSessionRetention",
                    titleKey = AnalyticsKeys.ANALYTICS_METRIC_TITLE_FIRST_SESSION_RETENTION,
                    source = GoalMetricSummarySources.firstSessionRetention({durationSeconds = 300}),
                    format = {unit = AnalyticsUnit.Percent},
                },
                {
                    kind = "breakdown",
                    id = "TopDropOffStep",
                    titleKey = AnalyticsKeys.ANALYTICS_METRIC_TITLE_TOP_DROP_OFF_STEP,
                    source = GoalMetricSummarySources.topBreakdown({
                        dimension = "FunnelStep",
                        metric = MetricId.FunnelUserChurnRate,
                        filters = {
                            {
                                dimension = "FunnelName",
                                operation = "Equals",
                                values = {"FUNNEL_TYPE_ONBOARDING"},
                            },
                        },
                    }),
                    format = {
                        type = "custom",
                        formatter = function(a1, a2) -- Line: 123
                            local displayValue = a2.displayValue

                            if displayValue ~= nil and displayValue ~= "" then
                                return (("%*. %*"):format(a2.value, displayValue))
                            end

                            return a2.value
                        end,
                    },
                },
            },
            locked = {messageKey = AnalyticsKeys.ANALYTICS_GOAL_LOCKED_FIRST_IMPRESSION},
        },
        {
            id = "KeepPlayersComingBack",
            unlockMilestone = "universe_first_returning_user_achieved",
            titleKey = AnalyticsKeys.ANALYTICS_GOAL_TITLE_KEEP_PLAYERS_COMING_BACK,
            charts = {AnalyticsMetric.D1Retention, AnalyticsMetric.D7Retention},
            metricSummaries = {
                {
                    kind = "number",
                    id = "ForwardD1Retention",
                    titleKey = AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_D1_RETENTION,
                    source = GoalMetricSummarySources.summary({endOffsetDays = 1, metric = MetricId.ForwardD1Retention}),
                    format = {unit = AnalyticsUnit.Percent},
                },
                {
                    kind = "number",
                    id = "ForwardD7Retention",
                    titleKey = AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_D7_RETENTION,
                    source = GoalMetricSummarySources.summary({endOffsetDays = 7, metric = MetricId.ForwardD7Retention}),
                    format = {unit = AnalyticsUnit.Percent},
                },
            },
            locked = {messageKey = AnalyticsKeys.ANALYTICS_GOAL_LOCKED_KEEP_PLAYERS_COMING_BACK},
        },
        {
            id = "EarnRobux",
            unlockMilestone = "universe_first_robux_spent_achieved",
            titleKey = AnalyticsKeys.ANALYTICS_GOAL_TITLE_EARN_ROBUX,
            charts = {AnalyticsMetric.RobuxSpent, AnalyticsMetric.PayerConversion},
            metricSummaries = {
                {
                    kind = "number",
                    id = "DailyRevenue",
                    titleKey = AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_ROBUX_SPENT,
                    icon = Foundation.Enums.IconName.Robux,
                    source = GoalMetricSummarySources.summary({metric = MetricId.DailyRevenue}),
                    format = {unit = AnalyticsUnit.Scalar},
                },
                {
                    kind = "number",
                    id = "PayingUsersCVR",
                    titleKey = AnalyticsKeys.ANALYTICS_OVERVIEW_METRIC_TITLE_PAYER_CONVERSION,
                    source = GoalMetricSummarySources.summary({metric = MetricId.PayingUsersCVR}),
                    format = {unit = AnalyticsUnit.Percent},
                },
            },
            locked = {
                messageKey = AnalyticsKeys.ANALYTICS_GOAL_LOCKED_EARN_ROBUX,
                actions = {
                    primary = {
                        id = GoalLockedActionId.SellItems,
                        textKey = AnalyticsKeys.ANALYTICS_GOAL_ACTION_SELL_ITEMS,
                    },
                },
            },
        },
    },
}