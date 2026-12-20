-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.Goals.useGoalMetricSummary
-- Decompile time: 4.08 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)
local getCreatorAnalyticsStore = CreatorAnalytics.getCreatorAnalyticsStore
local DataStatus = CreatorAnalytics.DataStatus

require(BuildExperience.Analytics.AnalyticsWindow)
require(BuildExperience.Analytics.Goals.GoalTypes)

local FFlagBuildAnalyticsGoals = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)

local function toParams(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: FFlagBuildAnalyticsGoals (val), CreatorAnalytics (val)
    -- types: a1: number, a4: string
    local v1
    local v2 = a4
    local endOffsetDays = a2.endOffsetDays

    if endOffsetDays ~= nil then
        v1 = DateTime.fromIsoDate(a4)

        if v1 ~= nil then
            v2 = os.date("!%Y-%m-%dT%H:%M:%SZ", v1.UnixTimestamp - endOffsetDays * 86400)
        end
    end

    v1 = a3.lookbackSeconds * (a2.lookbackWindows or 1)

    if FFlagBuildAnalyticsGoals
        and a2.metric == CreatorAnalytics.MetricId.TotalSessionsEndedInBucket then
        v1 = v1 - 86400
    end

    local v3 = {universeId = a1, metric = a2.metric}
    local granularity = a2.granularity or a3.granularity
    v3.granularity = granularity
    v3.lookbackSeconds = v1
    v3.endTime = v2
    v3.filters = a2.filters
    v3.breakdowns = a2.breakdowns

    return v3
end

return function(a1, a2, a3, a4)
    -- Line: 65
    -- upvalues: React (val), Signals (val), DataStatus (val), getCreatorAnalyticsStore (val), toParams (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: number, a4: string?
    local query = a2.query
    local v1 = {a1, query, a3, a4}
    local u17 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 73
                -- upvalues: Signals (upval), a4 (val), DataStatus (upval), getCreatorAnalyticsStore (upval)
                -- upvalues: toParams (upval), a1 (val), query (val), a3 (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 74
                    -- upvalues: a4 (upval), DataStatus (upval), getCreatorAnalyticsStore (upval), toParams (upval)
                    -- upvalues: a1 (upval), query (upval), a3 (upval)
                    if a4 == nil then
                        return {status = DataStatus.NotReady}
                    end

                    local v1 = getCreatorAnalyticsStore(a1_2).getAndFetchMetric((toParams(a1, query, a3, a4)))

                    return {series = v1.data(a1_2), status = v1.status(a1_2)}
                end)
            end,
            v1
        ))
    )
    local useMemo_2 = React.useMemo
    local v2 = {u17.series, a2, query, a3, a4}

    return {
        status = u17.status,
        value = useMemo_2(
            function() -- Line: 92; upvalues: u17 (val), a4 (val), a2 (val), a3 (val), query (val)
                if u17.series ~= nil and a4 ~= nil then
                    local v1 = DateTime.fromIsoDate(a4)

                    if not v1 then
                        return nil
                    end

                    return a2.derive(
                        u17.series,
                        {
                            lookbackSeconds = a3.lookbackSeconds,
                            endUnix = v1.UnixTimestamp - (query.endOffsetDays or 0) * 86400,
                        }
                    )
                end

                return nil
            end,
            v2
        ),
    }
end