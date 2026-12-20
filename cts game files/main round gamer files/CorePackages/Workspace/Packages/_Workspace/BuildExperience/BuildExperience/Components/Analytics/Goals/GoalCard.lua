-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.GoalCard
-- Decompile time: 5.00 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text

require(Parent.DataHydration.CreatorAnalytics)
require(BuildExperience.Analytics.AnalyticsWindow)

local FFlagBuildAnalyticsFunnelTrackingCTA = require(BuildExperience.Flags.FFlagBuildAnalyticsFunnelTrackingCTA)
require(BuildExperience.Analytics.Goals.GoalTypes)

local GoalLockedContent = require(script.Parent.GoalLockedContent)
local GoalMetricRow = require(script.Parent.GoalMetricRow)

return function(a1)
    -- Line: 39
    -- upvalues: useLocalization (val), React (val), GoalMetricRow (val), FFlagBuildAnalyticsFunnelTrackingCTA (val)
    -- upvalues: View (val), Text (val), GoalLockedContent (val)
    -- types: a1: table
    local id, v1
    local v2 = a1.testId or "GoalCard"
    local goal = a1.goal
    local v3 = {title = goal.titleKey}

    for i, j in goal.metricSummaries do
        v3[j.id] = j.titleKey
    end

    local v4 = useLocalization(v3)
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for k, n in goal.metricSummaries, v6, v7 do
        v1 = if v8.latestByMetric == nil then
            nil
        else
            v8.latestByMetric[n.source.query.metric]
        id = n.id
        v5[id] = (React.createElement(
            GoalMetricRow,
            {
                onOpenChat = if not FFlagBuildAnalyticsFunnelTrackingCTA then nil else v8.onOpenChat,
                title = v4[n.id],
                universeId = v8.universeId,
                summary = n,
                window = v8.window,
                latestAvailableTime = v1,
                metadataStatus = v8.metadataStatus,
                layoutOrder = k,
                testId = ("%*.%*"):format(v2, n.id),
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "col gap-large size-full-0 auto-y", LayoutOrder = v8.layoutOrder, testId = v2},
        {
            Heading = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-heading-small text-align-x-left content-emphasis",
                    Text = v4.title,
                    testId = ("%*.Heading"):format(v2),
                }
            ),
            Card = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "col gap-large size-full-0 auto-y padding-large stroke-standard stroke-default radius-large",
                    onActivated = if v8.isLocked then nil else v8.onActivated,
                    testId = ("%*.Card"):format(v2),
                },
                if not v8.isLocked then
                    v5
                else
                    {
                        Locked = React.createElement(
                            GoalLockedContent,
                            {
                                locked = goal.locked,
                                actionHandlers = v8.lockedActions,
                                goalId = goal.id,
                                universeId = v8.universeId,
                                testId = ("%*.Locked"):format(v2),
                            }
                        ),
                    }
            ),
        }
    )
end