-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiLogger
-- Decompile time: 44.20 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Cryo = require(Parent.Cryo)
local LoggingProtocol = require(Parent.LoggingProtocol)
local tutils = require(Parent.tutils)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiComponentType)
require(SduiCoreSystem.SduiErrors)

local FFlagLuaAppAddHasOneByTwoField = require(Parent.SharedFlags).FFlagLuaAppAddHasOneByTwoField
local FFlagLuaAppAddHasOneByTwoFieldSdui = require(Parent.SharedFlags).FFlagLuaAppAddHasOneByTwoFieldSdui
local FFlagLuaAppSduiHomeFeedStats = (require(Parent.SharedFlags)).FFlagLuaAppSduiHomeFeedStats
local v1 = game:DefineFastInt("DiscoverySduiErrorHundredthsPercent", 0)
local v2 = game:DefineFastInt("DiscoverySduiTimerEventsHundredthsPercent", 0)
local v3 = game:DefineFastInt("DiscoveryFeedStatsHundredthsPercent", 0)
local u54 = {
    eventName = "DiscoverySdui_ErrorDetails",
    description = "Error details related to discovery server-driven ui",
    links = "",
}
u54.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u54.throttlingPercentage = v1
u54.lastUpdated = {24, 11, 4}
local u64 = {
    eventName = "DiscoverySdui_ErrorCounter",
    throttlingPercentage = 0,
    description = "Error related to discovery server-driven ui",
}
u64.backends = {LoggingProtocol.TelemetryBackends.Counter}
u64.lastUpdated = {24, 12, 14}
local u72 = {
    eventName = "DiscoverySdui_Timers",
    description = "Timers related to discovery server-driven ui",
    links = "",
}
u72.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u72.throttlingPercentage = v2
u72.lastUpdated = {25, 3, 14}
local u82 = {
    eventName = "DiscoverySdui_FeedStats",
    description = "Stats for feed response. Number of items per collection",
    links = "",
}
u82.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u82.throttlingPercentage = v3
u82.lastUpdated = {25, 5, 27}

local function makeErrorKey(a1, a2) -- Line: 71
    return (("%*_%*_%*_%*_%*"):format(a1, a2.name, a2.componentType, a2.parserName, a2.propName))
end

local u93 = {}

return {
    clearSeenErrors = function() -- Line: 77; upvalues: u93 (ref)
        u93 = {}
    end,
    reportError = function(a1, a2, a3, a4)
        -- Line: 81
        -- upvalues: LoggingProtocol (val), u93 (ref), u64 (val), u54 (val), Cryo (val), tutils (val)
        -- types: a3: string
        local v1 = a4 or LoggingProtocol.default
        assert(v1, "loggingProtocol must exist")

        local v2 = ("%*_%*_%*_%*_%*"):format(a1, a2.name, a2.componentType, a2.parserName, a2.propName)

        if u93[v2] then
            return
        end

        u93[v2] = true
        v1:logRobloxTelemetryCounter(
            u64,
            1,
            {
                errorType = a1,
                name = if not a2 then nil else a2.name,
                componentType = if not a2 then nil else a2.componentType,
                propName = if not a2 then nil else a2.propName,
                parserName = if not a2 then nil else a2.parserName,
                page = a3,
            }
        )

        v1:logRobloxTelemetryEvent(
            u54,
            {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            Cryo.Dictionary.union(
                {errorType = a1, page = a3},
                a2 or {}
            ),
            a3
        )

        if not _G.__TESTEZ_RUNNING_TEST__ then
            warn((("Discovery server-driven ui error \n%* \n%*"):format(a1, (tutils.toString(a2)))))
        end
    end,
    reportCounter = function(a1, a2, a3, a4)
        -- Line: 129
        -- upvalues: LoggingProtocol (val), tutils (val)
        -- types: a1: string, a3: boolean?
        local v1
        local v2 = a4 or LoggingProtocol.default

        assert(v2, "loggingProtocol must exist")

        local v3 = {
            throttlingPercentage = 0,
            description = "Counters related to discovery server-driven ui",
            eventName = ("DiscoverySdui_Counter_%*"):format(a1),
        }
        v3.backends = {LoggingProtocol.TelemetryBackends.Counter}
        v3.lastUpdated = {25, 2, 5}

        if not a2 then
            v1 = nil
        else
            v1 = {name = if not a2 then nil else a2.name}
            v1.componentType = if not a2 then nil else a2.componentType
            v1.propName = if not a2 then nil else a2.propName
            v1.parserName = if not a2 then nil else a2.parserName
        end

        v2:logRobloxTelemetryCounter(v3, 1, v1)

        if not a3 and not _G.__TESTEZ_RUNNING_TEST__ and not _G.__TEST_SUITE_PACKAGE__ then
            warn((("Discovery server-driven ui counter \n%* \n%*"):format(a1, (tutils.toString(a2)))))
        end
    end,
    reportTimers = function(a1, a2, a3) -- Line: 165; upvalues: LoggingProtocol (val), u72 (val); types: a1: table, a2: string
        local v1 = a3 or LoggingProtocol.default
        assert(v1, "loggingProtocol must exist")

        for i, j in a1 do
            v1:logRobloxTelemetryEvent(
                u72,
                {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                {
                    flow = i,
                    durationMs = j.durationMs,
                    count = j.count,
                    failed = j.failed,
                },
                a2
            )
        end
    end,
    reportOmniFeedStats = function(a1, a2, a3, a4, a5, a6)
        -- Line: 191
        -- upvalues: LoggingProtocol (val), FFlagLuaAppAddHasOneByTwoField (val), u82 (val)
        -- types: a6: boolean?
        local feed, props, topicId, v1, v2
        local v3 = a5 or LoggingProtocol.default

        assert(v3, "loggingProtocol must exist")

        if not a1 then
            return
        end

        local v4 = a2 or {}
        local v5 = {}
        local v6 = {}
        local v7 = nil
        local v8 = nil
        local v9, v10, v11 = a3, a4, a6

        for i, j in a1, v7, v8 do
            if j.topicId then
                v1 = j.treatmentType == "sdui"
                v6[j.topicId] = v1

                if not v1 then
                    topicId = j.topicId
                    v5[topicId] = (v5[j.topicId] or 0)
                        + (j.recommendationList and #j.recommendationList or 0)
                else
                    v2 = 0
                    feed = v4.feed and v4.feed.props and v4.feed.props.feedItems

                    if feed then
                        for k, n in feed do
                            if n.feedItemKey == j.feedItemKey then
                                props = n.props and n.props.items

                                if props then
                                    v2 = #props
                                    break
                                end

                                if not n.props or not n.props.item then
                                    break
                                end

                                v2 = 1
                                break
                            end
                        end
                    end

                    v5[j.topicId] = (v5[j.topicId] or 0) + v2
                end
            end
        end

        local v12 = {}
        v8 = nil
        local v13 = nil

        for m, i5 in v5, v8, v13 do
            v12[("%*_item_count"):format(m)] = i5
            v2 = ("%*_is_sdui"):format(m)
            v12[v2] = if not v6[m] then 0 else 1
        end

        v12.appPage = v9
        v12.sduiResponseRequestId = v10

        if FFlagLuaAppAddHasOneByTwoField then
            v12.hasOneByTwo = v11
        end

        v3:logRobloxTelemetryEvent(
            u82,
            {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            v12,
            v9
        )
    end,
    reportSduiV2FeedStats = if not FFlagLuaAppSduiHomeFeedStats then
        nil
    else
        function(a1, a2, a3, a4, a5)
            -- Line: 256
            -- upvalues: LoggingProtocol (val), FFlagLuaAppAddHasOneByTwoFieldSdui (val), u82 (val)
            -- types: a1: table, a2: string, a3: string?, a5: boolean?
            local v1
            local v2 = a4 or LoggingProtocol.default

            assert(v2, "loggingProtocol must exist")

            if next(a1) == nil then
                return
            end

            local v3 = {}
            local v4 = nil
            local v5 = nil
            local v6, v7, v8 = a2, a3, a5

            for i, j in a1, v4, v5 do
                if j.itemCount ~= nil then
                    v1 = ("%*_item_count"):format(i)
                    v3[v1] = j.itemCount
                end

                v3[(("%*_is_sdui"):format(i))] = 1
                v1 = ("%*_position"):format(i)
                v3[v1] = j.position
            end

            v3.appPage = v6
            v3.sduiResponseRequestId = v7
            v3.feedSource = "SduiV2FullPage"

            if FFlagLuaAppAddHasOneByTwoFieldSdui then
                v3.hasOneByTwo = v8
            end

            v2:logRobloxTelemetryEvent(
                u82,
                {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    LoggingProtocol.StandardizedFields.addOsInfo,
                },
                v3,
                v6
            )
        end,
}