-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.useExperienceMetricSeries
-- Decompile time: 5.43 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local getCreatorAnalyticsStore = require(Parent.DataHydration.CreatorAnalytics).getCreatorAnalyticsStore
local DataStatus = (require(Parent.DataHydration.CreatorAnalytics)).DataStatus

require(BuildExperience.Analytics.AnalyticsMetric)
require(BuildExperience.Analytics.AnalyticsWindow)

local getMetricQueryParams = require(BuildExperience.Analytics.getMetricQueryParams)
local deriveMetricSummary = require(BuildExperience.Analytics.deriveMetricSummary)
local FFlagBuildAnalyticsCreatorHubWindowFix = require(BuildExperience.Flags.FFlagBuildAnalyticsCreatorHubWindowFix)

return function(a1, a2, a3, a4, a5)
    -- Line: 46
    -- upvalues: React (val), Signals (val), DataStatus (val), getMetricQueryParams (val)
    -- upvalues: getCreatorAnalyticsStore (val), SignalsReact (val), FFlagBuildAnalyticsCreatorHubWindowFix (val)
    -- upvalues: deriveMetricSummary (val)
    -- types: a1: number, a4: string?, a5: number?
    local v1 = {a1, a2, a3, a4}
    local u17 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 53
                -- upvalues: Signals (upval), a4 (val), DataStatus (upval), getMetricQueryParams (upval), a1 (val)
                -- upvalues: a2 (val), a3 (val), getCreatorAnalyticsStore (upval)
                return Signals.createComputed(function(a1_2)
                    -- Line: 54
                    -- upvalues: a4 (upval), DataStatus (upval), getMetricQueryParams (upval), a1 (upval), a2 (upval)
                    -- upvalues: a3 (upval), getCreatorAnalyticsStore (upval)
                    if a4 == nil then
                        return {status = DataStatus.NotReady}
                    end

                    local v1 = getMetricQueryParams(a1, a2, a3, a4)
                    local v2 = getCreatorAnalyticsStore(a1_2).getAndFetchMetric(v1)

                    return {series = v2.data(a1_2), status = v2.status(a1_2)}
                end)
            end,
            v1
        ))
    )
    local u18 = a5 or 600
    local v2 = {a1, a2, a3, a4, u18}

    React.useEffect(
        function()
            -- Line: 79
            -- upvalues: FFlagBuildAnalyticsCreatorHubWindowFix (upval), a4 (val), getMetricQueryParams (upval)
            -- upvalues: a1 (val), a2 (val), a3 (val), u18 (val), getCreatorAnalyticsStore (upval)
            local scheduleRefresh

            if not FFlagBuildAnalyticsCreatorHubWindowFix or a4 == nil then
                return
            end

            local u7 = getMetricQueryParams(a1, a2, a3, a4)
            local u8 = nil

            function scheduleRefresh()
                -- Line: 88
                -- upvalues: u8 (ref), u18 (upval), getCreatorAnalyticsStore (upval), u7 (val), scheduleRefresh (val)
                u8 = task.delay(
                    u18,
                    function()
                        -- Line: 89
                        -- upvalues: getCreatorAnalyticsStore (upval), u7 (upval), scheduleRefresh (upval)
                        getCreatorAnalyticsStore(false).refetchMetric(u7)
                        scheduleRefresh()
                    end
                )
            end

            u8 = task.delay(
                u18,
                function() -- Line: 89; upvalues: getCreatorAnalyticsStore (upval), u7 (val), scheduleRefresh (val)
                    getCreatorAnalyticsStore(false).refetchMetric(u7)
                    scheduleRefresh()
                end
            )

            return function() -- Line: 95; upvalues: u8 (ref)
                if u8 ~= nil then
                    task.cancel(u8)
                end
            end
        end,
        v2
    )

    local useMemo_2 = React.useMemo
    v2 = {u17.series, a3, a4}
    local v3 = useMemo_2(
        function() -- Line: 102; upvalues: a4 (val), a3 (val), deriveMetricSummary (upval), u17 (val)
            local v1 = nil

            if a4 ~= nil then
                local v2 = DateTime.fromIsoDate(a4)

                if v2 ~= nil then
                    v1 = {lookbackSeconds = a3.lookbackSeconds, endUnix = v2.UnixTimestamp}
                end
            end

            return deriveMetricSummary(u17.series, v1)
        end,
        v2
    )

    return {
        series = u17.series,
        status = u17.status,
        hasData = v3.hasData,
        latest = v3.latest,
        trendPct = v3.trendPct,
        priorValue = v3.priorValue,
    }
end