-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.GoalsSectionView
-- Decompile time: 2.02 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View

require(Parent.DataHydration.CreatorAnalytics)
require(BuildExperience.Analytics.AnalyticsWindow)

local FFlagBuildAnalyticsFunnelTrackingCTA = require(BuildExperience.Flags.FFlagBuildAnalyticsFunnelTrackingCTA)
local GoalCard = require(script.Parent.GoalCard)

require(BuildExperience.Analytics.Goals.GoalTypes)
require(script.Parent.useGoalsSectionViewModel)

return function(a1)
    -- Line: 34
    -- upvalues: React (val), GoalCard (val), FFlagBuildAnalyticsFunnelTrackingCTA (val), View (val)
    -- types: a1: table
    local goal, id
    local v1 = a1.testId or "GoalsSection"
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a1.entries, v3, v4 do
        goal = j.goal
        id = goal.id
        v2[id] = (React.createElement(
            GoalCard,
            {
                onOpenChat = if not FFlagBuildAnalyticsFunnelTrackingCTA then nil else v5.onOpenChat,
                onActivated = j.onActivated,
                goal = goal,
                universeId = v5.universeId,
                window = v5.window,
                latestByMetric = v5.latestByMetric,
                metadataStatus = v5.metadataStatus,
                isLocked = j.isLocked,
                lockedActions = v5.lockedActions,
                layoutOrder = j.layoutOrder,
                testId = ("%*.%*"):format(v1, goal.id),
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "col gap-xxlarge size-full-0 auto-y", LayoutOrder = v5.layoutOrder, testId = v1},
        v2
    )
end