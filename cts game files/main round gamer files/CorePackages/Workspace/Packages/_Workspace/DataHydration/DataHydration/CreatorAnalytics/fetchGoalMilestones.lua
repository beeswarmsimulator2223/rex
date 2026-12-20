-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAnalytics.fetchGoalMilestones
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local FStringBuildAnalyticsGoalMilestonesFeatureName = require(script.Parent.FStringBuildAnalyticsGoalMilestonesFeatureName)

require(script.Parent.GoalMilestonesTypes)

local function toMilestones(a1, a2) -- Line: 29; types: a1: table, a2: string
    local v1, v2, v3, values
    local v4 = {}
    local features = a1.features or {}
    local v5 = nil
    local v6 = nil

    for i, j in features, v5, v6 do
        if j.name == a2 then
            values = j.values or {}
            v3 = nil
            v1 = nil

            for k, n in values, v3, v1 do
                v2 = string.lower(n) == "true"
                v4[k] = v2
            end
        end
    end

    return v4
end

return function(a1, a2)
    -- Line: 46
    -- upvalues: UrlBase (val), FStringBuildAnalyticsGoalMilestonesFeatureName (val), HttpClient (val)
    -- upvalues: toMilestones (val)
    -- types: a1: number, a2: table?
    local v1 = a2 or {}
    local u8 = FStringBuildAnalyticsGoalMilestonesFeatureName

    return HttpClient.asPromise(
        (HttpClient.fetch({
            method = "GET",
            analyticsKey = "analytics-features.goal-milestones.get",
            url = ("%*/analytics-features/v1/universes/%*/features?featureNames=%*"):format(v1.baseUrl or UrlBase.APIS, a1, u8),
            network = v1.network,
            decode = function(a1) -- Line: 56; upvalues: toMilestones (upval), u8 (val)
                return (toMilestones(a1, u8))
            end,
        }))
    )
end