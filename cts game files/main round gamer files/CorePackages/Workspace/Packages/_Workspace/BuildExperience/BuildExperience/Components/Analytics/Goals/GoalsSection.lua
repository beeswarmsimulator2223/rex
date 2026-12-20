-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.GoalsSection
-- Decompile time: 6.04 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(Parent.DataHydration.CreatorAnalytics)
require(BuildExperience.Analytics.AnalyticsWindow)

local useMetricMetadata = require(BuildExperience.Analytics.useMetricMetadata)
local Goals = require(BuildExperience.Analytics.Goals.Goals)
local useGoalMilestones = require(BuildExperience.Analytics.Goals.useGoalMilestones)
local GoalsSectionView = require(script.Parent.GoalsSectionView)
local useGoalLockedActions = require(script.Parent.useGoalLockedActions)
local useGoalClickTelemetry = require(script.Parent.useGoalClickTelemetry)
local useGoalsSectionTelemetry = require(script.Parent.useGoalsSectionTelemetry)
local useGoalsSectionViewModel = require(script.Parent.useGoalsSectionViewModel)

require(BuildExperience.Analytics.Goals.GoalTypes)

local FFlagBuildAnalyticsFunnelTrackingCTA = require(BuildExperience.Flags.FFlagBuildAnalyticsFunnelTrackingCTA)
local MetricDetailSheet = require(BuildExperience.Components.Analytics.MetricDetailSheet.MetricDetailSheet)
local v2 = {}
local u141 = {}
local v3 = nil
local v4 = nil

for i, j in Goals.Goals, v3, v4 do
    for k, n in j.metricSummaries do
        if not v2[n.source.query.metric] then
            v2[n.source.query.metric] = true
            table.insert(u141, n.source.query.metric)
        end
    end

    if j.charts ~= nil then
        for m, i5 in j.charts do
            if not v2[i5.id] then
                v2[i5.id] = true
                table.insert(u141, i5.id)
            end
        end
    end
end

return function(a1)
    -- Line: 54
    -- upvalues: useMetricMetadata (val), u141 (val), useGoalMilestones (val), React (val), useGoalClickTelemetry (val)
    -- upvalues: useGoalsSectionViewModel (val), Goals (val), useGoalLockedActions (val), useGoalsSectionTelemetry (val)
    -- upvalues: GoalsSectionView (val), FFlagBuildAnalyticsFunnelTrackingCTA (val), MetricDetailSheet (val)
    -- types: a1: table
    local v1 = a1.testId or "GoalsSection"
    local v2 = useMetricMetadata(u141)
    local v3, v4 = useGoalMilestones(a1.universeId)
    local v5, u14 = React.useState(nil)
    local v6 = React.useCallback(
        function() -- Line: 60; upvalues: u14 (val)
            u14(nil)
        end,
        {}
    )
    local universeId = a1.universeId
    local id = a1.window.id
    local u25 = useGoalClickTelemetry(universeId)
    local v7 = {u25}
    local v8 = useGoalsSectionViewModel({
        goals = Goals.Goals,
        milestones = v3,
        onGoalSelected = React.useCallback(
            function(a1) -- Line: 66; upvalues: u25 (val), u14 (val)
                u25(a1.id)
                u14(a1)
            end,
            v7
        ),
    })
    v7 = useGoalLockedActions(a1.universeId)
    local v9 = {}
    local v10 = false
    local v11 = nil
    local v12 = nil

    for i, j in v7.actions, v11, v12 do
        v9[i] = j.overlay
        v10 = v10 or j.isLoading == true
    end

    local v13 = v4 and not v10
    useGoalsSectionTelemetry(universeId, id, v13, v8)

    return React.createElement(
        React.Fragment,
        nil,
        {
            Goals = React.createElement(
                GoalsSectionView,
                {
                    onOpenChat = if not FFlagBuildAnalyticsFunnelTrackingCTA then nil else v14.onOpenFunnelChat,
                    entries = if not v13 then {} else v8,
                    universeId = v14.universeId,
                    window = v14.window,
                    latestByMetric = v2.latestByMetric,
                    metadataStatus = v2.status,
                    lockedActions = v7.actions,
                    layoutOrder = v14.layoutOrder,
                    testId = v1,
                }
            ),
            ActionOverlays = React.createElement(React.Fragment, nil, v9),
            Sheet = if v5 == nil then
                nil
            else
                React.createElement(
                    MetricDetailSheet,
                    {
                        metrics = v5.charts,
                        titleKey = v5.titleKey,
                        universeId = v14.universeId,
                        window = v14.window,
                        latestByMetric = v2.latestByMetric,
                        metadataStatus = v2.status,
                        onClose = v6,
                        onOpenChat = v14.onOpenChat,
                        testId = ("%*.Sheet"):format(v1),
                    }
                ),
        }
    )
end