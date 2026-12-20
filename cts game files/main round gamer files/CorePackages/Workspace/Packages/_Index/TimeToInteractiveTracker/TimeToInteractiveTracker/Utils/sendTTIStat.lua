-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.sendTTIStat
-- Decompile time: 12.54 ms

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local Dash = require(Parent.Dash)
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local AppCommonLib = require(Parent.AppCommonLib)
local u37 = require(Parent.TelemetryService).EventStreamReporter.new(default)
local isSpatial = AppCommonLib.isSpatial
local ttiDebugLog = require(script.Parent.ttiDebugLog)
local Util = require(script.Parent.Util)
local FFlagTTITrackerMemoryTracking = require(script.Parent.FFlagTTITrackerMemoryTracking)
local FFlagTTIEventStreamPlaySessionContext = require(Parent.SharedFlags).FFlagTTIEventStreamPlaySessionContext
local FFlagLuaAppEdpPrefetch = require(Parent.SharedFlags).FFlagLuaAppEdpPrefetch

require(script.Parent.Parent.Stores.types)

local u74 = game:DefineFastString("TTIMetricsTableName", "marketplacePerformanceMetric")
local u80 = game:DefineFastFlag("AXTTIAddNumElementsRendered", false)
local u86 = game:DefineFastFlag("TTIEmitPointsEvent", false)
local u87 = {
    eventName = "ua_page_load_time",
    description = "Raw per-page-load TTI event to Elasticsearch (Points) for exact-percentile PLT dashboards.",
    links = "",
}
u87.backends = {LoggingProtocol.TelemetryBackends.Points}
u87.lastUpdated = {2026, 9, 3}

game:DefineFastInt("TimeToInteractiveTrackerSampleRate", 0)
game:DefineFastInt("TTIPointsEventSampleRate", 0)

local function getDefaultMetadata(a1)
    -- Line: 78
    -- upvalues: UserInputService (val), isSpatial (val), RunService (val), HttpService (val), Dash (val)
    local v1 = tostring((UserInputService:GetPlatform()))

    if isSpatial() then
        v1 = "VR"
    end

    return Dash.assign(
        {
            AppVersion = RunService:GetRobloxVersion(),
            UserAgent = HttpService:GetUserAgent(),
            CoreScriptVersion = RunService:GetCoreScriptVersion(),
            Platform = v1,
        },
        a1
    )
end

return function(a1)
    -- Line: 101
    -- upvalues: RunService (val), getDefaultMetadata (val), default (val), Util (val)
    -- upvalues: FFlagTTITrackerMemoryTracking (val), FFlagLuaAppEdpPrefetch (val), u80 (val), HttpService (val)
    -- upvalues: FFlagTTIEventStreamPlaySessionContext (val), u37 (val), u74 (val), u86 (val), u87 (val)
    -- upvalues: ttiDebugLog (val)
    -- types: a1: table
    if (math.clamp(if a1.samplingRateOverride == nil then game:GetFastInt("TimeToInteractiveTrackerSampleRate") else a1.samplingRateOverride, 0, 1000))
            < math.random(1, 1000)
        and not RunService:IsStudio() then
        return
    end

    local u21 = {
        description = "Stat to track Time-To-Interactive (TTI) latency metrics.",
        links = "",
        eventName = a1.statName,
    }
    u21.backends = {"RobloxTelemetryStat"}
    u21.lastUpdated = {2026, 1, 14}
    local u33 = getDefaultMetadata(a1.metaData)

    local function logMemoryStats(a1, a2, a3)
        -- Line: 140
        -- upvalues: u21 (val), default (upval), u33 (val)
        -- types: a1: string, a2: number?, a3: number?
        local v1

        if a2 then
            v1 = table.clone(u21)
            v1.eventName = a1 .. "_TotalMemoryMB"

            default:logRobloxTelemetryStat(v1, a2, u33)
        end

        if a3 then
            v1 = table.clone(u21)
            v1.eventName = a1 .. "_LuaHeapMB"

            default:logRobloxTelemetryStat(v1, a3, u33)
        end
    end

    default:logRobloxTelemetryStat(u21, a1.deltaMs, u33)

    if a1.milestones then
        local v1

        for i, j in (Util.generateMilestoneStats(a1.statName, a1.milestones)) do
            v1 = table.clone(u21)
            v1.eventName = j.eventName

            default:logRobloxTelemetryStat(v1, j.deltaMs, u33)

            if FFlagTTITrackerMemoryTracking then
                logMemoryStats(j.eventName, j.totalMemoryMB, j.luaHeapMB)
            end
        end
    end

    if FFlagTTITrackerMemoryTracking then
        logMemoryStats(a1.statName, a1.totalMemoryMB, a1.luaHeapMB)
    end

    local v2 = {deltaMs = a1.deltaMs, metricName = a1.statName}

    if a1.metaData then
        v2.coldStart = a1.metaData.coldStart
        v2.category = a1.metaData.category
        v2.subcategory = a1.metaData.subcategory
        v2.page = a1.metaData.page
        v2.opaquePage = a1.metaData.opaquePage

        if FFlagLuaAppEdpPrefetch then
            v2.prefetch = a1.metaData.prefetch
        end

        if u80 then
            v2.num_elements_rendered = a1.metaData.numElementsRendered
        end
    end

    local v3 = getDefaultMetadata({})
    v2.appVersion = v3.AppVersion
    v2.userAgent = v3.UserAgent
    v2.coreScriptVersion = v3.CoreScriptVersion
    v2.platform = v3.Platform
    v2.total_memory_mb = a1.totalMemoryMB
    v2.lua_heap_mb = a1.luaHeapMB

    if a1.milestones then
        local u125 = Util.milestonesToProto(a1.milestones)
        local success, err = pcall(function() -- Line: 212; upvalues: HttpService (upval), u125 (val)
            return HttpService:JSONEncode(u125)
        end)

        if success then
            v2.milestones_json = err
        end
    end

    local v4 = v2

    if FFlagTTIEventStreamPlaySessionContext then
        if a1.playSessionId or a1.universeId then
            v4 = table.clone(v2)
            v4.play_session_id = a1.playSessionId
            v4.universe_id = a1.universeId
        end
    end

    u37:sendTelemetryEvent(u74, u74, v4)

    if u86 then
        local v5
        local v6 = math.clamp(game:GetFastInt("TTIPointsEventSampleRate"), 0, 1000)

        if math.random(1, 1000) <= v6 then
            v5 = table.clone(v2)
            v5.milestones_json = nil

            if a1.milestones then
                for k, n in Util.milestonesToPointsFields(a1.milestones) do
                    v5[k] = n
                end
            end

            default:logRobloxTelemetryEvent(u87, nil, v5)
        elseif RunService:IsStudio() then
            v5 = table.clone(v2)
            v5.milestones_json = nil

            if a1.milestones then
                for m, i5 in Util.milestonesToPointsFields(a1.milestones) do
                    v5[m] = i5
                end
            end

            default:logRobloxTelemetryEvent(u87, nil, v5)
        end
    end

    ttiDebugLog("sendTTIStat", a1.statName, a1.deltaMs, v2, a1.milestones)
end