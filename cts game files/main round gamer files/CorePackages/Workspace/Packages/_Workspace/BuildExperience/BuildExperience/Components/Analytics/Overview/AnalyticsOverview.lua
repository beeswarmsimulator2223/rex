-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Overview.AnalyticsOverview
-- Decompile time: 4.17 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local AnalyticsEventContext = require(BuildExperience.Analytics.AnalyticsEventContext)

require(BuildExperience.Analytics.AnalyticsMetric)
require(BuildExperience.Analytics.AnalyticsPageEvents)

local AnalyticsWindow = require(BuildExperience.Analytics.AnalyticsWindow)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildAnalyticsFunnelTrackingCTA = require(BuildExperience.Flags.FFlagBuildAnalyticsFunnelTrackingCTA)
local AnalyticsOverviewView = require(script.Parent.AnalyticsOverviewView)
local useAnalyticsOverviewViewModel = require(script.Parent.useAnalyticsOverviewViewModel)
local useGamePermissions = require(BuildExperience.useGamePermissions)

return function(a1)
    -- Line: 32
    -- upvalues: React (val), AnalyticsWindow (val), useAnalyticsOverviewViewModel (val)
    -- upvalues: FFlagBuildExperienceEventContextTelemetry (val), FFlagBuildCheckGamePermissions (val)
    -- upvalues: useGamePermissions (val), AnalyticsOverviewView (val), FFlagBuildAnalyticsFunnelTrackingCTA (val)
    -- upvalues: AnalyticsEventContext (val)
    -- types: a1: table
    local v1, v2
    local v3, v4 = React.useState(a1.initialWindowId or AnalyticsWindow.DEFAULT_WINDOW_ID)
    local v5, u14 = React.useState(nil)
    local v6 = a1.initialMetricId or "UniqueUsersWithPlaySessions"
    local LastWeek = AnalyticsWindow.WindowById[v3] or AnalyticsWindow.LastWeek
    local v7 = useAnalyticsOverviewViewModel(a1.universeId, LastWeek, v6, v5, u14)
    local v8 = React.useCallback(
        function() -- Line: 45; upvalues: u14 (val)
            u14(nil)
        end,
        {}
    )

    if not FFlagBuildExperienceEventContextTelemetry then
        v2 = nil
    else
        local useMemo = React.useMemo
        v1 = {a1.placeId, a1.conversationId}
        v2 = useMemo(
            function() -- Line: 49; upvalues: a1 (val)
                return {placeId = a1.placeId, conversationId = a1.conversationId}
            end,
            v1
        )
    end

    local onOpenChat = a1.onOpenChat

    if FFlagBuildCheckGamePermissions
        and not useGamePermissions({universeId = a1.universeId}).canEditOnBuild then
        onOpenChat = nil
    end

    v1 = React.createElement(
        AnalyticsOverviewView,
        {
            overviewTitle = v7.overviewTitle,
            keyStatsTitle = v7.keyStatsTitle,
            instantStats = v7.instantStats,
            statsCards = v7.statsCards,
            windows = v7.windows,
            selectedWindowId = v3,
            onWindowSelected = v4,
            universeId = a1.universeId,
            window = LastWeek,
            sheet = v7.sheet,
            onSheetClose = v8,
            onOpenChat = onOpenChat,
            onOpenFunnelChat = if not FFlagBuildAnalyticsFunnelTrackingCTA then nil else onOpenChat,
            layoutOrder = a1.layoutOrder,
            testId = a1.testId,
        }
    )

    if v2 ~= nil then
        return (React.createElement(
            AnalyticsEventContext.Provider,
            {value = v2},
            v1
        ))
    end

    return v1
end