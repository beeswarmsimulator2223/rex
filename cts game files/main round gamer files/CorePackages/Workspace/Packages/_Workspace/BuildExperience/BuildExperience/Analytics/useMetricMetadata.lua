-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Analytics.useMetricMetadata
-- Decompile time: 2.96 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getCreatorAnalyticsStore = require(Parent.DataHydration.CreatorAnalytics).getCreatorAnalyticsStore

return function(a1, a2)
    -- Line: 36
    -- upvalues: getCreatorAnalyticsStore (val), SignalsReact (val), React (val)
    -- types: a1: table, a2: number?
    local v1 = table.concat(a1, ",")
    local v2 = getCreatorAnalyticsStore(false).getAndFetchMetricMetadata(a1)
    local v3 = SignalsReact.useSignalState(v2.data)
    local v4 = SignalsReact.useSignalState(v2.status)
    local u23 = React.useRef(a1)
    u23.current = a1
    local u24 = a2 or 600
    local v5 = {v1, u24}

    React.useEffect(
        function() -- Line: 49; upvalues: u24 (val), getCreatorAnalyticsStore (upval), u23 (val)
            local scheduleRefresh
            local u0 = nil

            function scheduleRefresh()
                -- Line: 55
                -- upvalues: u0 (ref), u24 (upval), getCreatorAnalyticsStore (upval), u23 (upval), scheduleRefresh (val)
                u0 = task.delay(
                    u24,
                    function()
                        -- Line: 56
                        -- upvalues: getCreatorAnalyticsStore (upval), u23 (upval), scheduleRefresh (upval)
                        getCreatorAnalyticsStore(false).getAndFetchMetricMetadata(u23.current)
                        scheduleRefresh()
                    end
                )
            end

            u0 = task.delay(
                u24,
                function() -- Line: 56; upvalues: getCreatorAnalyticsStore (upval), u23 (upval), scheduleRefresh (val)
                    getCreatorAnalyticsStore(false).getAndFetchMetricMetadata(u23.current)
                    scheduleRefresh()
                end
            )

            return function() -- Line: 62; upvalues: u0 (ref)
                if u0 ~= nil then
                    task.cancel(u0)
                end
            end
        end,
        v5
    )

    return {latestByMetric = v3, status = v4}
end