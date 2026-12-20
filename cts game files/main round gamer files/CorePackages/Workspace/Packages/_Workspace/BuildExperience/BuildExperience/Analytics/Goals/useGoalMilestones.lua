-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.Goals.useGoalMilestones
-- Decompile time: 0.90 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsReact = require(Parent.SignalsReact)
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)
local u13 = {}

return function(a1) -- Line: 12; upvalues: CreatorAnalytics (val), SignalsReact (val), u13 (val); types: a1: number
    local v1 = CreatorAnalytics.getGoalMilestonesStore(false).getAndFetchGoalMilestones(a1)
    local v2 = SignalsReact.useSignalState(v1.data)
    local v3 = SignalsReact.useSignalState(v1.status)
    local v4 = true

    if v2 == nil then
        v4 = v3 == "Failed"
    end

    return v2 or u13, v4
end