-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.useGoalsSectionViewModel
-- Decompile time: 3.85 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Cryo = require(Parent.Cryo)

require(Parent.DataHydration.CreatorAnalytics)
require(BuildExperience.Analytics.Goals.GoalTypes)

local function isReached(a1, a2) -- Line: 27; types: a1: table
    local v1 = true

    if a1.requiredMilestone ~= nil then
        v1 = a2[a1.requiredMilestone]
    end

    return v1
end

local function withReachedMilestoneItems(a1, a2) -- Line: 31; upvalues: Cryo (val)
    local v1 = Cryo.List.filter(
        a1.metricSummaries,
        function(a1) -- Line: 32; upvalues: a2 (val)
            local v1 = true

            if a1.requiredMilestone ~= nil then
                v1 = a2[a1.requiredMilestone]
            end

            return v1
        end
    )
    local charts = a1.charts
    local v2 = if charts == nil then
        nil
    else
        Cryo.List.filter(
            charts,
            function(a1) -- Line: 37; upvalues: a2 (val)
                local v1 = true

                if a1.requiredMilestone ~= nil then
                    v1 = a2[a1.requiredMilestone]
                end

                return v1
            end
        )

    if #v1 ~= #a1.metricSummaries then
        return Cryo.Dictionary.join(
            a1,
            {metricSummaries = v1, charts = v2}
        )
    end

    if v2 ~= nil and charts ~= nil and #v2 ~= #charts then
        return Cryo.Dictionary.join(
            a1,
            {metricSummaries = v1, charts = v2}
        )
    end

    return a1
end

return function(a1) -- Line: 47; upvalues: withReachedMilestoneItems (val); types: a1: table
    local v1, v2
    local v3 = {}
    local v4 = false
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in a1.goals, v5, v6 do
        local u18 = withReachedMilestoneItems(j, v7.milestones)
        v2 = v4 or not v7.milestones[u18.unlockMilestone]
        v1 = nil
        local onGoalSelected = v7.onGoalSelected

        if onGoalSelected ~= nil and u18.charts ~= nil and #u18.charts > 0 then
            function v1() -- Line: 57; upvalues: onGoalSelected (val), u18 (val)
                onGoalSelected(u18)
            end
        end

        table.insert(
            v3,
            {goal = u18, isLocked = v2, layoutOrder = i, onActivated = v1}
        )

        v4 = v2
    end

    return v3
end