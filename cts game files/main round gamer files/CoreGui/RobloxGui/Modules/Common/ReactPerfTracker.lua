-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.ReactPerfTracker
-- Decompile time: 4.65 ms

local v1 = game:DefineFastInt("ReactPerfTrackerKibana", 0)

function applicationId() -- Line: 47
    local AppStorageService = game:GetService("AppStorageService")

    if not AppStorageService then
        return nil
    end

    local Item = AppStorageService:GetItem("AppInstallationId")
    local v1 = typeof(Item)

    if v1 == "number" then
        return tonumber(Item) or nil
    end

    if v1 ~= "string" or (string.len(Item)) <= 0 then
        return nil
    end

    return (tonumber((string.sub(Item, -(string.len((tostring(1000))))))))
end

local v2 = v1

if not (v2 > 0) then
    return nil
end

local v3 = math.random(0, 1000)
local v4 = applicationId()

if v4 ~= nil then
    v3 = (v4 + 327) % 1000
end

if not (v3 < v2) then
    v2 = 0
end

if not (v2 > 0) then
    return nil
end

local CorePackages = game:GetService("CorePackages")
local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local u50 = {
    eventName = "ReactCoreScriptPerformance",
    throttlingPercentage = 10000,
    description = "Reporting the time utilization of React in CoreScripts",
    links = "",
}
u50.backends = {LoggingProtocol.TelemetryBackends.Points}
u50.lastUpdated = {24, 10, 4}
local u58 = {}
u58.__index = u58

function u58.new() -- Line: 117; upvalues: LoggingProtocol (val), u58 (val)
    return (setmetatable(
        {
            totalTime = 0,
            componentTotalTime = {},
            componentMaxTime = {},
            componentCount = {},
            sampleCount = 0,
            loggingProtocol = LoggingProtocol.default,
            outgoingEvents = {},
            nextSendTime = 0,
            previousSendTime = 0,
        },
        u58
    ))
end

function u58.start(a1) -- Line: 132; upvalues: u50 (val), ReactRoblox (val)
    a1.eventSender = coroutine.create(function() -- Line: 134; upvalues: a1 (val), u50 (upval)
        local v1

        while true do
            v1 = table.remove(a1.outgoingEvents, 1)

            if not v1 then
                coroutine.yield()
            else
                wait()

                a1.loggingProtocol:logRobloxTelemetryEvent(
                    u50,
                    {},
                    v1
                )
            end
        end
    end)
    ReactRoblox.robloxReactProfiling.startTimerSampling(function(a1_2)
        -- Line: 147
        -- upvalues: a1 (val)
        -- types: a1_2: table
        local id = a1_2.id
        local v1 = (a1_2.endTime - a1_2.startTime) * 1000

        if not a1.componentTotalTime[id] then
            a1.componentTotalTime[id] = 0
            a1.componentMaxTime[id] = 0
            a1.componentCount[id] = 0
        end

        local componentTotalTime = a1.componentTotalTime
        componentTotalTime[id] = componentTotalTime[id] + v1
        local componentCount = a1.componentCount
        componentCount[id] = componentCount[id] + 1
        a1.sampleCount = a1.sampleCount + 1
        a1.totalTime = a1.totalTime + v1
        a1.componentMaxTime[id] = (math.max(a1.componentMaxTime[id], v1))

        if a1.nextSendTime <= a1_2.startTime then
            if 0 < a1.nextSendTime then
                a1:sendEvents()
            end

            a1.previousSendTime = a1.nextSendTime

            if a1.previousSendTime == 0 then
                a1.previousSendTime = a1_2.startTime
            end

            a1.nextSendTime = a1_2.startTime + 30
        end
    end)
end

function u58:genEvents() -- Line: 180; upvalues: RbxAnalyticsService (val)
    local v1 = 0
    local v2 = nil
    local v3 = nil
    local v4 = self

    for i, j in self.componentCount, v2, v3 do
        v1 = v1 + 1
        table.insert(
            v4.outgoingEvents,
            {
                sessionid = if not RbxAnalyticsService then "" else RbxAnalyticsService:GetSessionId(),
                component = i,
                time_ms_max = v4.componentMaxTime[i],
                time_ms_avg = v4.componentTotalTime[i] / v4.componentCount[i],
                total_time_ms = v4.componentTotalTime[i],
                total_time_pct = v4.componentTotalTime[i] / v4.totalTime,
                count = v4.componentCount[i],
                count_pct = v4.componentCount[i] / v4.sampleCount,
            }
        )
    end

    table.insert(
        v4.outgoingEvents,
        1,
        {
            summary_sessionid = if not RbxAnalyticsService then "" else RbxAnalyticsService:GetSessionId(),
            summary_total_time_ms = v4.totalTime,
            summary_sample_time_s = v4.nextSendTime - v4.previousSendTime,
            summary_num_components = v1,
            summary_sample_count = v4.sampleCount,
        }
    )
end

function u58:sendEvents() -- Line: 206
    if self.sampleCount == 0 then
        return
    end

    self:genEvents()
    self:resetCounts()
    coroutine.resume(self.eventSender)
end

function u58:resetCounts() -- Line: 218
    self.componentTotalTime = {}
    self.componentMaxTime = {}
    self.componentCount = {}
    self.sampleCount = 0
    self.totalTime = 0
end

return u58