-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsProfiler.CoreScriptsProfiler.CoreScriptsProfilerTelemetry
-- Decompile time: 6.70 ms

local CoreScriptsProfiler = require(script.Parent.CoreScriptsProfiler)
local ProfilerDataParser = require(script.Parent.ProfilerDataParser)
local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("CoreScriptsProfiler")).Parent
local DeviceTier = require(Parent.Devices).DeviceTier

game:DefineFastInt("CoreScriptsProfilerSamplingHundredthsPercentv1", 0)

local u36 = game:DefineFastInt("CoreScriptsProfilerDelaySeconds", 5)
local u42 = game:DefineFastInt("CoreScriptsProfilerDurationSeconds", 10)
local u48 = game:DefineFastInt("CoreScriptsProfilerTelemetryLimit", 20)

if not ((math.random(0, 10000)) <= game:GetFastInt("CoreScriptsProfilerSamplingHundredthsPercentv1")) then
    return nil
end

local u62 = {
    eventName = "CorescriptPackageStats",
    description = "Task stats for each corescript package, all in milliseconds",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/4084400405/Lua+time+break-down+CoreScriptsProfiler",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 11, 25},
}
local u69 = {}
u69.__index = u69

function u69.new(a1) -- Line: 50; upvalues: u69 (val); types: a1: string?
    return (setmetatable(
        {profilingActive = false, context = a1},
        u69
    ))
end

function u69.start(a1) -- Line: 61; upvalues: CoreScriptsProfiler (val), u36 (val)
    a1.profiler = CoreScriptsProfiler.new(function(a1_2, a2)
        -- Line: 63
        -- upvalues: a1 (val)
        -- types: a1_2: boolean, a2: string
        a1:reportResults(a2)
        a1:cleanup()
    end)
    task.delay(
        u36,
        function() -- Line: 69; upvalues: a1 (val)
            a1:startProfilingSession()
        end
    )
end

function u69:startProfilingSession() -- Line: 74; upvalues: u42 (val)
    if self.profilingActive or not self.profiler then
        return
    end

    self.profilingActive = true
    self.profiler:ClientStart()

    task.delay(
        u42,
        function() -- Line: 86; upvalues: self (val)
            self:stopProfilingSession()
        end
    )
end

function u69:stopProfilingSession() -- Line: 92
    if not self.profilingActive or not self.profiler then
        return
    end

    self.profiler:ClientStop()

    self.profilingActive = false
end

local function sortPackageStatsByDuration(a1) -- Line: 107; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {packageName = i, count = j.count, totalDuration = j.totalDuration}
        )
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 120
            return a2.totalDuration < a1.totalDuration
        end
    )

    return v1
end

function u69:reportResults(a2)
    -- Line: 128
    -- upvalues: ProfilerDataParser (val), sortPackageStatsByDuration (val), u48 (val), DeviceTier (val)
    -- upvalues: TelemetryService (val), u62 (val)
    -- types: self: table, a2: string
    local v1
    local v2 = sortPackageStatsByDuration((ProfilerDataParser.new(a2):getPackageStatistics()))
    local v3 = math.min(#v2, u48)
    local v4 = DeviceTier.GetDeviceMemoryTier()

    for i = 1, v3 do
        v1 = v2[i]
        TelemetryService:LogStat(
            u62,
            {
                customFields = {packageName = v1.packageName, context = self.context, deviceTier = v4},
            },
            v1.totalDuration * 1000
        )
    end
end

function u69:cleanup() -- Line: 157
    if self.profiler then
        self.profiler:Disconnect()

        self.profiler = nil
        self.profilingActive = false
    end
end

local u84 = nil

return function(a1) -- Line: 167; upvalues: u84 (ref), u69 (val); types: a1: string?
    if not u84 then
        u84 = u69.new(a1)
    end

    return u84
end