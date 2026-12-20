-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.usePostInsightsAnalytics
-- Decompile time: 12.93 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local CreatorAnalytics = require(Parent.DataHydration.CreatorAnalytics)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local getPostInsightsQueryParams = require(script.Parent.getPostInsightsQueryParams)
local metricSeriesToChartPoints = require(script.Parent.metricSeriesToChartPoints)
local DataStatus = CreatorAnalytics.DataStatus
local getCreatorAnalyticsStore = CreatorAnalytics.getCreatorAnalyticsStore
local u37 = {
    views = "lifetime_views",
    watchTime = "lifetime_watch_time",
    watchTimeNoReplay = "lifetime_watch_time_no_replay",
    joins = "lifetime_joins",
}

local function seriesTotal(a1) -- Line: 80
    if a1 == nil then
        return nil
    end

    local v1 = 0

    for i, j in a1.dataPoints do
        v1 = v1 + j.value
    end

    return v1
end

local function combineStatus(a1) -- Line: 92; upvalues: DataStatus (val); types: a1: table
    local Ready = DataStatus.Ready

    for i, j in a1 do
        if j == DataStatus.Failed then
            return DataStatus.Failed
        end

        if j == DataStatus.NotReady then
            Ready = DataStatus.NotReady
        end
    end

    return Ready
end

return function(a1, a2, a3)
    -- Line: 104
    -- upvalues: React (val), getPostInsightsQueryParams (val), Signals (val), DataStatus (val)
    -- upvalues: getCreatorAnalyticsStore (val), combineStatus (val), SignalsReact (val)
    -- upvalues: metricSeriesToChartPoints (val), MomentsCommon (val), u37 (val)
    -- types: a2: number?, a3: number?
    local v1, v2
    local useMemo = React.useMemo
    local v3 = {a1.momentId, a1.createdAt or false, a2 or false}
    local u114 = useMemo(
        function() -- Line: 111; upvalues: getPostInsightsQueryParams (upval), a1 (val), a2 (val)
            return getPostInsightsQueryParams(a1, a2 or os.time())
        end,
        v3
    )
    local v4 = {u114}
    local u84 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 115
                -- upvalues: Signals (upval), u114 (val), DataStatus (upval), getCreatorAnalyticsStore (upval)
                -- upvalues: combineStatus (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 116
                    -- upvalues: u114 (upval), DataStatus (upval), getCreatorAnalyticsStore (upval)
                    -- upvalues: combineStatus (upval)
                    local v1

                    if u114 == nil then
                        return {
                            params = u114,
                            viewsStatus = DataStatus.Failed,
                            lifetimeStatus = DataStatus.Failed,
                            lifetime = {},
                            lifetimeStatuses = {},
                        }
                    end

                    local v2 = getCreatorAnalyticsStore(a1)
                    local v3 = v2.getAndFetchResourceMetric(u114.views)
                    local v4 = {}
                    local v5 = {}
                    local v6 = {}

                    for i, j in u114.lifetime do
                        v1 = v2.getAndFetchResourceMetric(j)
                        v4[i] = (v1.data(a1))
                        v5[i] = (v1.status(a1))

                        table.insert(v6, (v1.status(a1)))
                    end

                    return {
                        params = u114,
                        viewsStatus = v3.status(a1),
                        views = v3.data(a1),
                        lifetimeStatus = combineStatus(v6),
                        lifetime = v4,
                        lifetimeStatuses = v5,
                    }
                end)
            end,
            v4
        ))
    )
    local current = React.useRef({params = u114, lifetimeTotals = {}, lifetimeFailed = {}}).current

    if current.params ~= u114 then
        current.params = u114
        current.views = nil
        current.lifetimeTotals = {}
        current.lifetimeFailed = {}
    end

    if u84.params ~= u114 then
        v2 = a3
    else
        local lifetimeTotals_2, v5, v6

        if u84.viewsStatus == DataStatus.Ready then
            current.views = u84
        end

        local v7 = nil
        local v8 = nil
        v2 = a3

        for i, j in u84.lifetimeStatuses, v7, v8 do
            if j == DataStatus.Ready then
                lifetimeTotals_2 = current.lifetimeTotals
                v1 = u84.lifetime[i]

                if v1 ~= nil then
                    v6 = 0

                    for k, n in v1.dataPoints do
                        v6 = v6 + n.value
                    end

                    v5 = v6
                else
                    v5 = nil
                end

                lifetimeTotals_2[i] = v5
            elseif j == DataStatus.Failed then
                current.lifetimeFailed[i] = true
            end
        end
    end

    local views = if u84.viewsStatus == DataStatus.Ready then
        u84
    else
        if current.views == nil then u84 else current.views
    local lifetimeTotals = current.lifetimeTotals

    local function lifetimeQueryStatus(a1)
        -- Line: 183
        -- upvalues: lifetimeTotals (val), DataStatus (upval), current (val), u84 (val)
        -- types: a1: string
        if lifetimeTotals[a1] ~= nil then
            return DataStatus.Ready
        end

        if current.lifetimeFailed[a1] then
            return DataStatus.Failed
        end

        return u84.lifetimeStatuses[a1] or DataStatus.Failed
    end

    local v9 = false

    if u114 ~= nil then
        v9 = false

        if lifetimeTotals.views ~= nil then
            v9 = false

            if lifetimeTotals.watchTime ~= nil then
                v9 = false

                if lifetimeTotals.watchTimeNoReplay ~= nil then
                    v9 = lifetimeTotals.joins ~= nil
                end
            end
        end
    end

    local u134 = v2 or 600
    v1 = {u114, u134}

    React.useEffect(
        function() -- Line: 199; upvalues: u114 (val), u134 (val), getCreatorAnalyticsStore (upval)
            local scheduleRefresh

            if u114 == nil then
                return
            end

            local u1 = nil

            function scheduleRefresh()
                -- Line: 204
                -- upvalues: u1 (ref), u134 (upval), getCreatorAnalyticsStore (upval), u114 (upval)
                -- upvalues: scheduleRefresh (val)
                u1 = task.delay(
                    u134,
                    function()
                        -- Line: 205
                        -- upvalues: getCreatorAnalyticsStore (upval), u114 (upval), scheduleRefresh (upval)
                        local v1 = getCreatorAnalyticsStore(false)
                        v1.refetchResourceMetric(u114.views)

                        for i, j in u114.lifetime do
                            v1.refetchResourceMetric(j)
                        end

                        scheduleRefresh()
                    end
                )
            end

            u1 = task.delay(
                u134,
                function()
                    -- Line: 205
                    -- upvalues: getCreatorAnalyticsStore (upval), u114 (upval), scheduleRefresh (val)
                    local v1 = getCreatorAnalyticsStore(false)
                    v1.refetchResourceMetric(u114.views)

                    for i, j in u114.lifetime do
                        v1.refetchResourceMetric(j)
                    end

                    scheduleRefresh()
                end
            )

            return function() -- Line: 215; upvalues: u1 (ref)
                if u1 ~= nil then
                    task.cancel(u1)
                end
            end
        end,
        v1
    )

    local useMemo_3 = React.useMemo
    v1 = {u114, views.viewsStatus, views.views}
    local v10 = useMemo_3(
        function()
            -- Line: 222
            -- upvalues: u114 (val), views (val), DataStatus (upval), metricSeriesToChartPoints (upval)
            if u114 ~= nil and views.viewsStatus == DataStatus.Ready then
                return metricSeriesToChartPoints(views.views, u114.window)
            end

            return nil
        end,
        v1
    )
    local u158 = React.useRef({queries = {}, inFlight = {}})
    local v11 = {u114, u84}

    React.useEffect(
        function()
            -- Line: 242
            -- upvalues: u114 (val), u158 (val), DataStatus (upval), MomentsCommon (upval), u84 (val), u37 (upval)
            if u114 == nil then
                return
            end

            local current = u158.current

            if current.params ~= u114 then
                current.params = u114
                current.queries = {}
                current.inFlight = {}
            end

            local function reportOnce(a1, a2)
                -- Line: 252
                -- upvalues: current (val), DataStatus (upval), MomentsCommon (upval)
                -- types: a1: string
                local v1

                if current.queries[a1] then
                    return
                end

                if a2 == DataStatus.NotReady then
                    if current.inFlight[a1] == nil then
                        current.inFlight[a1] = (os.clock())
                    end

                    return
                end

                local v2 = current.inFlight[a1]

                if v2 == nil then
                    return
                end

                if (if a2 ~= DataStatus.Ready then
                    if a2 ~= DataStatus.Failed then nil else "failed"
                else
                    "success")
                    == nil then
                    return
                end

                current.queries[a1] = true
                MomentsCommon.Analytics.reportMomentsPostInsightsRequest(a1, v1)

                local v3 = math.round(((os.clock()) - v2) * 1000)
                MomentsCommon.Analytics.reportMomentsPostInsightsRequestLatency(a1, v1, v3)
            end

            reportOnce("views", u84.viewsStatus)

            for i, j in u37 do
                reportOnce(j, u84.lifetimeStatuses[i])
            end
        end,
        v11
    )

    v1 = {
        viewsStatus = views.viewsStatus,
        viewsSeries = v10,
        window = if u114 == nil then nil else u114.window,
    }
    local Ready = if not v9 then u84.lifetimeStatus else DataStatus.Ready
    v1.lifetimeStatus = Ready
    v1.lifetimeViews = lifetimeTotals.views
    local Ready_2 = if lifetimeTotals.views == nil then
        not current.lifetimeFailed.views and u84.lifetimeStatuses.views
            or DataStatus.Failed
    else
        DataStatus.Ready
    v1.lifetimeViewsStatus = Ready_2
    v1.lifetimeWatchTimeSeconds = lifetimeTotals.watchTime
    local Ready_3 = if lifetimeTotals.watchTime == nil then
        not current.lifetimeFailed.watchTime and u84.lifetimeStatuses.watchTime
            or DataStatus.Failed
    else
        DataStatus.Ready
    v1.lifetimeWatchTimeStatus = Ready_3
    v1.lifetimeWatchTimeNoReplaySeconds = lifetimeTotals.watchTimeNoReplay
    local Ready_4 = if lifetimeTotals.watchTimeNoReplay == nil then
        not current.lifetimeFailed.watchTimeNoReplay
            and u84.lifetimeStatuses.watchTimeNoReplay
            or DataStatus.Failed
    else
        DataStatus.Ready
    v1.lifetimeWatchTimeNoReplayStatus = Ready_4
    v1.lifetimeJoins = lifetimeTotals.joins
    local Ready_5 = if lifetimeTotals.joins == nil then
        not current.lifetimeFailed.joins and u84.lifetimeStatuses.joins
            or DataStatus.Failed
    else
        DataStatus.Ready
    v1.lifetimeJoinsStatus = Ready_5

    return v1
end