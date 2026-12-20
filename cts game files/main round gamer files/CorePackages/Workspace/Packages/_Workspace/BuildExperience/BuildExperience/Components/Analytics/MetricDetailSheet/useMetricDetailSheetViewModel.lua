-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.MetricDetailSheet.useMetricDetailSheetViewModel
-- Decompile time: 10.84 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Responsive = require(Parent.Responsive)
local WebViewUtils = require(Parent.WebViewUtils)
local useOpenWebView = WebViewUtils.useOpenWebView
local openWebViewSession = WebViewUtils.openWebViewSession
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagBuildAnalyticsCreatorHubWindowFix = require(BuildExperience.Flags.FFlagBuildAnalyticsCreatorHubWindowFix)
local FFlagBuildAnalyticsGoals = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)
local AnalyticsMetric = require(BuildExperience.Analytics.AnalyticsMetric)

require(BuildExperience.Analytics.AnalyticsWindow)
require(Parent.DataHydration.CreatorAnalytics)

local GameConfigurationActions = require(BuildExperience.utils.GameConfigurationActions)
require(script.Parent.MetricDetailSheetView)

local useClosableFocusRoot = require(BuildExperience.utils.useClosableFocusRoot)

return function(a1)
    -- Line: 47
    -- upvalues: FFlagBuildAnalyticsGoals (val), useClosableFocusRoot (val), FocusNavigationUtils (val)
    -- upvalues: Responsive (val), AnalyticsMetric (val), React (val), useOpenWebView (val), AnalyticsKeys (val)
    -- upvalues: useLocalization (val), LocalizationStrings (val), FFlagBuildAnalyticsCreatorHubWindowFix (val)
    -- upvalues: GameConfigurationActions (val), openWebViewSession (val), FFlagBuildCheckGamePermissions (val)
    -- types: a1: table
    local v1 = nil
    local v2 = true

    if FFlagBuildAnalyticsGoals then
        v1 = useClosableFocusRoot({
            isOpen = true,
            surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
            onClose = a1.onClose,
        })
        v2 = Responsive.usePreferredInput() ~= Responsive.Input.Directional
    end

    local DailyActiveUsers = not (a1.metricId == nil)
        and AnalyticsMetric.MetricById[a1.metricId]
        or AnalyticsMetric.DailyActiveUsers
    local latestAvailableTime = a1.latestAvailableTime
    local v3 = nil

    if FFlagBuildAnalyticsGoals then
        local v4, u38 = React.useState(1)
        local metrics = a1.metrics
        local u41 = if metrics == nil then 0 else #metrics
        local u51 = math.clamp(v4, 1, (math.max(1, u41)))
        local v5 = {metrics}

        React.useEffect(
            function() -- Line: 68; upvalues: u38 (val)
                u38(1)
            end,
            v5
        )

        if metrics ~= nil and u41 > 0 then
            DailyActiveUsers = metrics[u51]
            latestAvailableTime = if a1.latestByMetric == nil then
                nil
            else
                a1.latestByMetric[DailyActiveUsers.id]
        end

        if u41 > 1 then
            v3 = {
                index = u51,
                count = u41,
                onPrevious = function() -- Line: 79; upvalues: u38 (val), u51 (val)
                    u38((math.max(1, u51 - 1)))
                end,
                onNext = function() -- Line: 82; upvalues: u38 (val), u41 (val), u51 (val)
                    u38((math.min(u41, u51 + 1)))
                end,
            }
        end
    end

    local u77 = useOpenWebView()
    local u78 = {}
    local ANALYTICS_SHEET_ASK_ABOUT_THIS = if not FFlagBuildAnalyticsGoals then
        AnalyticsKeys.ANALYTICS_SHEET_ANALYZE
    else
        AnalyticsKeys.ANALYTICS_SHEET_ASK_ABOUT_THIS
    u78.analyze = ANALYTICS_SHEET_ASK_ABOUT_THIS
    local ANALYTICS_SHEET_VIEW_MORE_STATS = if not FFlagBuildAnalyticsGoals then
        AnalyticsKeys.ANALYTICS_SHEET_VIEW_IN_OVERVIEW
    else
        AnalyticsKeys.ANALYTICS_SHEET_VIEW_MORE_STATS
    u78.viewInOverview = ANALYTICS_SHEET_VIEW_MORE_STATS
    local titleKey = FFlagBuildAnalyticsGoals and a1.titleKey or DailyActiveUsers.titleKey
    u78.title = titleKey
    u78.summary = DailyActiveUsers.summaryKey
    u78.description = DailyActiveUsers.descriptionKey
    u78.analyzeName = DailyActiveUsers.analyzeNameKey
    local improvementKey = if not FFlagBuildAnalyticsGoals then nil else DailyActiveUsers.improvementKey

    if improvementKey ~= nil then
        u78.howToImprove = AnalyticsKeys.ANALYTICS_HOW_TO_IMPROVE
        u78.improvement = improvementKey
    end

    local u123 = useLocalization(u78)

    local function copy(a1) -- Line: 111; upvalues: u78 (val), u123 (val); types: a1: string
        if u78[a1] == nil then
            return ""
        end

        return u123[a1]
    end

    local onClose = a1.onClose
    local analyzeName = if u78.analyzeName ~= nil then u123.analyzeName else ""
    local analyzePrompt = useLocalization({
        analyzePrompt = {
            AnalyticsKeys.ANALYTICS_ANALYZE_CHAT_PROMPT,
            analyzeName = analyzeName,
            days = tostring(a1.window.days),
        },
    }).analyzePrompt
    local onOpenChat = a1.onOpenChat
    local v6 = {onOpenChat, analyzePrompt, analyzeName, onClose}
    local v7 = React.useCallback(
        function() -- Line: 134; upvalues: onOpenChat (val), analyzeName (val), analyzePrompt (val), onClose (val)
            if onOpenChat ~= nil and analyzeName ~= "" then
                onOpenChat(analyzePrompt)
            end

            onClose()
        end,
        v6
    )
    local creatorHub = useLocalization({creatorHub = LocalizationStrings.GAME_CONFIGURATION_CREATOR_HUB}).creatorHub
    local overviewPath = DailyActiveUsers.overviewPath
    local universeId = a1.universeId
    local creatorHubRangeType = if not FFlagBuildAnalyticsCreatorHubWindowFix then
        nil
    else
        a1.window.creatorHubRangeType
    local v8 = {u77, overviewPath, universeId, creatorHubRangeType, creatorHub, onClose}
    local v9 = React.useCallback(
        function()
            -- Line: 150
            -- upvalues: overviewPath (val), GameConfigurationActions (upval), universeId (val)
            -- upvalues: creatorHubRangeType (val), FFlagBuildAnalyticsGoals (upval), openWebViewSession (upval)
            -- upvalues: creatorHub (val), u77 (val), onClose (val)
            if overviewPath ~= nil then
                local v1 = GameConfigurationActions.getCreatorHubAnalyticsUrl(universeId, overviewPath, creatorHubRangeType)

                if not FFlagBuildAnalyticsGoals then
                    u77(v1, creatorHub)
                else
                    openWebViewSession(v1, creatorHub)
                end
            end

            onClose()
        end,
        v8
    )

    return {
        focusRootRef = v1,
        showCloseButton = v2,
        metric = DailyActiveUsers,
        universeId = a1.universeId,
        window = a1.window,
        latestAvailableTime = latestAvailableTime,
        navigation = v3,
        metadataStatus = a1.metadataStatus,
        titleText = if u78.title ~= nil then u123.title else "",
        summaryText = if u78.summary ~= nil then u123.summary else "",
        descriptionText = if u78.description ~= nil then u123.description else "",
        improvementTitleText = if u78.howToImprove ~= nil then u123.howToImprove else "",
        improvementText = if u78.improvement ~= nil then u123.improvement else "",
        analyzeText = if u78.analyze ~= nil then u123.analyze else "",
        viewInOverviewText = if u78.viewInOverview ~= nil then u123.viewInOverview else "",
        onAnalyze = v7,
        isAnalyzeDisabled = FFlagBuildCheckGamePermissions and onOpenChat == nil,
        onViewInOverview = v9,
        onClose = a1.onClose,
        testId = a1.testId,
    }
end