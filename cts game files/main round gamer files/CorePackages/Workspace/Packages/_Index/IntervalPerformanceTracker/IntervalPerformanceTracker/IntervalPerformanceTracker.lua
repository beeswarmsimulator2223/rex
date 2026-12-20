-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IntervalPerformanceTracker.IntervalPerformanceTracker.IntervalPerformanceTracker
-- Decompile time: 21.80 ms

local IntervalPerformanceTracker = script:FindFirstAncestor("IntervalPerformanceTracker")
local Parent = IntervalPerformanceTracker.Parent
local default = require(Parent.LoggingProtocol).default
local MockableProxyServices = require(Parent.MockableProxyServices)
local RunService = MockableProxyServices.RunService
local u21 = (require(IntervalPerformanceTracker.Logger)):new(script.Name)
local IntervalPerformanceTrackerTelemetryConfig = require(script.Parent.IntervalPerformanceTrackerTelemetryConfig)

game:DefineFastFlag("DebugPrintIntervalPerformanceTrackerResults", false)

local sendFPSStat = require(script.Parent.sendFPSStat)
local sendScrollFrameCounters = require(script.Parent.sendScrollFrameCounters)

require(Parent.ScrollIntervalTracker)

local u51 = game:DefineFastFlag("AXFixAverageFPSCasing", false)
local v1 = game:DefineFastFlag("AXIntervalPerformanceTrackerFPSStandardDeviation", false)
local u63 = game:DefineFastFlag("AXIntervalPerformanceTrackerScrollFrameCounters", false)
local u69 = game:DefineFastFlag("IntervalPerformanceTrackerScrollPositionSamples", false)
local u75 = game:DefineFastFlag("IntervalPerformanceTrackerCancelOnAppHide", false)
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels
local GetFIntIntervalPerformanceTrackerEventStream = (require(Parent.SharedFlags)).GetFIntIntervalPerformanceTrackerEventStream
local u87 = math.random(0, 1000)
local u89 = GetFIntIntervalPerformanceTrackerEventStream()
local u91 = u87 < u89

local function isSessionSampled(a1) -- Line: 53; upvalues: u87 (val), u89 (val); types: a1: number
    local v1 = true

    if not (a1 >= 1000) then
        v1 = u87 < math.max(a1, u89)
    end

    return v1
end

local u95 = {}
u95.averageFPS = {
    reducer = function(a1) -- Line: 88; types: a1: table
        local v1 = {framesCount = if a1.framesCount ~= nil then a1.framesCount + 1 else 0}
        local startTime = a1.startTime or tick()
        v1.startTime = startTime

        return v1
    end,
    getResult = function(self) -- Line: 94; types: self: table
        local v1 = tick()

        if self.framesCount ~= nil
            and self.framesCount ~= 0
            and self.startTime ~= nil
            and v1 ~= self.startTime then
            return self.framesCount / (v1 - self.startTime)
        end

        return nil
    end,
}
u95.framesCount = {
    reducer = function(a1) -- Line: 109; types: a1: table
        return {framesCount = if a1.framesCount ~= nil then a1.framesCount + 1 else 0}
    end,
    getResult = function(self) -- Line: 114
        return self.framesCount
    end,
}
u95.longestFrameTime = {
    reducer = function(a1) -- Line: 119; types: a1: table
        local v1 = {framesCount = if a1.framesCount ~= nil then a1.framesCount + 1 else 0}
        v1.longestFrameTime = if a1.longestFrameTime == nil then
            0
        else
            if a1.previousTime ~= nil then
                math.max(a1.longestFrameTime, (tick()) - a1.previousTime)
            else
                0
        v1.previousTime = tick()

        return v1
    end,
    getResult = function(self) -- Line: 128
        if self.framesCount < 1 then
            return nil
        end

        return self.longestFrameTime
    end,
}
u95.duration = {
    reducer = function(a1) -- Line: 136; types: a1: table
        local v1 = {}
        local startTime = a1.startTime or tick()
        v1.startTime = startTime

        return v1
    end,
    getResult = function(self) -- Line: 141
        return tick() - self.startTime
    end,
}

if v1 then
    u95.standardDeviationFPS = {
        reducer = function(a1) -- Line: 149; types: a1: table
            local v1 = tick()
            local v2 = a1.framesCount or 0
            local v3 = a1.sumFPS or 0
            local v4 = a1.sumSquaredFPS or 0

            if a1.previousTime ~= nil and a1.previousTime < v1 then
                local v5 = 1 / (v1 - a1.previousTime)
                v2 = v2 + 1
                v3 = v3 + v5
                v4 = v4 + v5 * v5
            end

            return {framesCount = v2, previousTime = v1, sumFPS = v3, sumSquaredFPS = v4}
        end,
        getResult = function(self) -- Line: 169; types: self: table
            if self.framesCount ~= nil and not (self.framesCount < 1) then
                local v1 = (self.sumFPS or 0) / self.framesCount
                return (math.sqrt((math.max((self.sumSquaredFPS or 0) / self.framesCount - v1 * v1, 0))))
            end

            return nil
        end,
    }
end

local u112 = {}
local u113 = {}

for i, j in u95 do
    u112[i] = i
    table.insert(u113, i)
end

local FRAME_BUCKET_KEYS = if not u63 then
    {"under_16", "16_to_16_7", "16_7_to_17_5", "17_5_to_18", "18_to_21", "21_to_25", "over_25"}
else
    require(script.Parent.ScrollFrameBands).FRAME_BUCKET_KEYS
local u140 = {"rawFrameTimesMs", "rawScrollPositionSamplesCsv"}

local function bucketKeyForFrameTimeMs(a1) -- Line: 225; types: a1: number
    if a1 < 16 then
        return "under_16"
    end

    if a1 < 16.666666666666668 then
        return "16_to_16_7"
    end

    if a1 < 17.5 then
        return "16_7_to_17_5"
    end

    if a1 < 18 then
        return "17_5_to_18"
    end

    if a1 < 21 then
        return "18_to_21"
    end

    if a1 < 25 then
        return "21_to_25"
    end

    return "over_25"
end

local function percentile(a1, a2) -- Line: 244; types: a1: table, a2: number
    local v1 = #a1
    local v2 = math.ceil(a2 / 100 * v1)

    if v2 < 1 then
        v2 = 1
    elseif v1 < v2 then
        v2 = v1
    end

    return a1[v2]
end

local function roundTo(a1, a2) -- Line: 255; types: a1: number, a2: number
    local v1 = 10 ^ a2
    return math.round(a1 * v1) / v1
end

local function appendFrameSample(a1, a2, a3) -- Line: 285; types: a1: table, a2: number?, a3: number
    if a2 ~= nil then
        table.insert(a1, (a3 - a2) * 1000)
    end
end

local HttpService = game:GetService("HttpService")
u95.rawFrameTimesMs = {
    reducer = function(a1, a2) -- Line: 297; types: a1: table, a2: number
        local frames = a1.frames or {}
        local previousTime = a1.previousTime

        if previousTime ~= nil then
            table.insert(frames, (a2 - previousTime) * 1000)
        end

        return {frames = frames, previousTime = a2}
    end,
    getResult = function(self) -- Line: 305; upvalues: HttpService (val); types: self: table
        if self.frames ~= nil then
            local v1 = #self.frames

            if not (v1 < 1) then
                v1 = {}

                for i, j in self.frames do
                    table.insert(v1, (math.round(j * 100)) / 100)
                end

                return HttpService:JSONEncode(v1)
            end
        end

        return nil
    end,
}

if u69 then
    u95.rawScrollPositionSamplesCsv = {
        reducer = function(a1, a2, a3) -- Line: 319; types: a1: table, a2: number, a3: number?
            local timestampsMs = a1.timestampsMs or {}
            local positionsY = a1.positionsY or {}

            if a1.startTime ~= nil and a3 ~= nil then
                table.insert(timestampsMs, (a2 - a1.startTime) * 1000)
                table.insert(positionsY, a3)
            end

            return {
                timestampsMs = timestampsMs,
                positionsY = positionsY,
                startTime = a1.startTime or a2,
            }
        end,
        getResult = function(self) -- Line: 334; upvalues: HttpService (val); types: self: table
            local timestampsMs = self.timestampsMs
            local positionsY = self.positionsY

            if timestampsMs ~= nil and positionsY ~= nil and not (#timestampsMs < 1) then
                local v1, v2
                local v3 = table.create(#timestampsMs)

                for i, j in timestampsMs do
                    v1 = math.round(j * 100) / 100
                    v2 = (math.round(positionsY[i] * 100)) / 100
                    v3[i] = (("%*,%*"):format(v1, v2))
                end

                return HttpService:JSONEncode((table.concat(v3, "\n")))
            end

            return nil
        end,
    }
end

u95.frameTimeAvgMs = {
    reducer = function(a1, a2) -- Line: 351; types: a1: table, a2: number
        local v1 = a1.framesCount or 0
        local v2 = a1.sumMs or 0

        if a1.previousTime ~= nil then
            v1 = v1 + 1
            v2 = v2 + (a2 - a1.previousTime) * 1000
        end

        return {framesCount = v1, sumMs = v2, previousTime = a2}
    end,
    getResult = function(self) -- Line: 364; types: self: table
        if self.framesCount ~= nil and not (self.framesCount < 1) then
            return self.sumMs / self.framesCount
        end

        return nil
    end,
}
u95.frameTimeStdDevMs = {
    reducer = function(a1, a2) -- Line: 374; types: a1: table, a2: number
        local v1 = a1.framesCount or 0
        local v2 = a1.sumMs or 0
        local v3 = a1.sumSquaredMs or 0

        if a1.previousTime ~= nil then
            local v4 = (a2 - a1.previousTime) * 1000
            v1 = v1 + 1
            v2 = v2 + v4
            v3 = v3 + v4 * v4
        end

        return {framesCount = v1, sumMs = v2, sumSquaredMs = v3, previousTime = a2}
    end,
    getResult = function(self) -- Line: 391; types: self: table
        if self.framesCount ~= nil and not (self.framesCount < 1) then
            local v1 = self.sumMs / self.framesCount
            return (math.sqrt((math.max(self.sumSquaredMs / self.framesCount - v1 * v1, 0))))
        end

        return nil
    end,
}
u95.frameTimeDistributionMs = {
    reducer = function(a1, a2) -- Line: 404; types: a1: table, a2: number
        local frames = a1.frames or {}
        local previousTime = a1.previousTime

        if previousTime ~= nil then
            table.insert(frames, (a2 - previousTime) * 1000)
        end

        return {frames = frames, previousTime = a2}
    end,
    getResult = function(self) -- Line: 412; upvalues: HttpService (val); types: self: table
        if self.frames ~= nil then
            local v1 = #self.frames

            if not (v1 < 1) then
                v1 = table.clone(self.frames)
                table.sort(v1)

                local v2 = {}
                local v3 = #v1
                local v4 = math.ceil(v3 * 0.5)

                if v4 < 1 then
                    v4 = 1
                elseif v3 < v4 then
                    v4 = v3
                end

                v4 = v1[v4] * 100
                v2.p50 = math.round(v4) / 100
                v3 = #v1
                v4 = math.ceil(v3 * 0.95)

                if v4 < 1 then
                    v4 = 1
                elseif v3 < v4 then
                    v4 = v3
                end

                v4 = v1[v4] * 100
                v2.p95 = math.round(v4) / 100
                v3 = #v1
                v4 = math.ceil(v3 * 0.99)

                if v4 < 1 then
                    v4 = 1
                elseif v3 < v4 then
                    v4 = v3
                end

                v4 = v1[v4] * 100
                v2.p99 = math.round(v4) / 100

                return HttpService:JSONEncode(v2)
            end
        end

        return nil
    end,
}
u95.frameBuckets = {
    reducer = function(a1, a2) -- Line: 428; upvalues: FRAME_BUCKET_KEYS (val); types: a1: table, a2: number
        local counts

        if a1.counts == nil then
            counts = {}

            for i, j in FRAME_BUCKET_KEYS do
                counts[j] = 0
            end
        else
            counts = a1.counts
        end

        if a1.previousTime ~= nil then
            local v1 = (a2 - a1.previousTime) * 1000
            local v2 = if not (v1 < 16) then
                if not (v1 < 16.666666666666668) then
                    if not (v1 < 17.5) then
                        if not (v1 < 18) then
                            if not (v1 < 21) then
                                if not (v1 < 25) then "over_25" else "21_to_25"
                            else
                                "18_to_21"
                        else
                            "17_5_to_18"
                    else
                        "16_7_to_17_5"
                else
                    "16_to_16_7"
            else
                "under_16"
            counts[v2] = counts[v2] + 1
        end

        return {counts = counts, previousTime = a2}
    end,
    getResult = function(self) -- Line: 448; upvalues: HttpService (val); types: self: table
        if self.counts == nil then
            return nil
        end

        return HttpService:JSONEncode(self.counts)
    end,
}

for k, n in {"rawFrameTimesMs", "frameTimeAvgMs", "frameTimeStdDevMs", "frameTimeDistributionMs", "frameBuckets"} do
    u112[n] = n
end

if u69 then
    u112.rawScrollPositionSamplesCsv = "rawScrollPositionSamplesCsv"
end

local u196 = {}
u196.__index = u196

function u196.new(a1, a2, a3, a4, a5, a6)
    -- Line: 484
    -- upvalues: u196 (val)
    -- types: a1: number?, a2: table?, a3: boolean?, a4: boolean?, a5: table?, a6: userdata?
    local v1 = {
        _metricsData = {},
        _timeout = a1,
        _metricsToTrack = a2,
        _countersEnabled = a3,
        _eventStreamEnabled = a4,
        _extraFields = a5,
        _scrollFrame = a6,
    }
    setmetatable(v1, u196)

    return v1
end

function u196:getMetricsToTrack() -- Line: 506; upvalues: u113 (val)
    if self._metricsToTrack and #self._metricsToTrack > 0 then
        return self._metricsToTrack
    end

    return u113
end

function u196:hasReachedTimeout() -- Line: 514
    if self._timeout ~= nil and self._startTime ~= nil then
        return self._timeout < tick() - self._startTime
    end

    return false
end

function u196:updateMetrics() -- Line: 521; upvalues: u69 (val), u95 (val)
    local _metricsData, reducer, v1, v2

    if self._startTime == nil then
        self._startTime = tick()
    end

    local v3 = tick()
    local Y = if not u69 then
        nil
    else
        if not self._scrollFrame then nil else self._scrollFrame.CanvasPosition.Y
    local v4 = self:getMetricsToTrack()
    local v5 = nil
    local v6 = nil
    local v7 = self

    for i, j in v4, v5, v6 do
        v2 = u95[j]

        if v2 then
            if not v7._metricsData[j] then
                v7._metricsData[j] = {}
            end

            _metricsData = v7._metricsData
            reducer = v2.reducer
            v1 = v7._metricsData[j]
            _metricsData[j] = (reducer(v1, v3, Y))
        end
    end
end

function u196:getResult() -- Line: 548; upvalues: u95 (val)
    local v1
    local v2 = {}

    for i, j in (self:getMetricsToTrack()) do
        v1 = u95[j]

        if v1 then
            v2[j] = (v1.getResult(self._metricsData[j]))
        end
    end

    return v2
end

local u207 = {}
u207.__index = u207

function u207.new() -- Line: 576; upvalues: u95 (val), u112 (val), u207 (val), u75 (val), MockableProxyServices (val)
    local u0 = {_metricsTrackers = u95}
    u0._intervals = {}
    u0.availableMetricsEnum = u112

    setmetatable(u0, u207)

    if u75 then
        local success, err = pcall(function() -- Line: 588; upvalues: MockableProxyServices (upval)
            return MockableProxyServices.AppLifecycleObserverService
        end)

        if success and err then
            err.OnHide:Connect(function() -- Line: 592; upvalues: u0 (val)
                table.clear(u0._intervals)
                u0:disconnectUnusedRenderStepped()
            end)
        end
    end

    return u0
end

function u207:_updateIntervals() -- Line: 603
    for i, j in self._intervals do
        j:updateMetrics()

        if j:hasReachedTimeout() then
            self:stopAndLogTracking(i)
        end
    end
end

function u207.startTracking(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 619
    -- upvalues: u87 (val), u89 (val), u91 (val), u196 (val), RunService (val)
    -- types: a2: string, a3: number?, a4: table?, a5: boolean?, a6: boolean?, a7: table?, a8: userdata?, a9: number?
    local v1

    if a9 == nil then
        if not u91 then
            return
        end

        if not a1._intervals[a2] then
            v1 = u196.new(a3, a4, a5, a6, a7, a8)
            a1._intervals[a2] = v1

            v1:updateMetrics()
        end

        if not a1._renderSteppedConnection then
            a1._renderSteppedConnection = RunService.RenderStepped:Connect(function() -- Line: 648; upvalues: a1 (val)
                a1:_updateIntervals()
            end)
        end

        return
    end

    v1 = true

    if not (a9 >= 1000) then
        v1 = u87 < math.max(a9, u89)
    end

    if not v1 then
        return
    end

    if not a1._intervals[a2] then
        v1 = u196.new(a3, a4, a5, a6, a7, a8)
        a1._intervals[a2] = v1

        v1:updateMetrics()
    end

    if not a1._renderSteppedConnection then
        a1._renderSteppedConnection = RunService.RenderStepped:Connect(function() -- Line: 648; upvalues: a1 (val)
            a1:_updateIntervals()
        end)
    end
end

function u207:_fireStatsTracking(a2, a3)
    -- Line: 662
    -- upvalues: u21 (val), u140 (val), u69 (val), u51 (val), sendFPSStat (val), u63 (val)
    -- upvalues: sendScrollFrameCounters (val), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (val)
    -- types: a2: table
    local v1
    local averageFPS = a2.averageFPS
    local framesCount = a2.framesCount
    local longestFrameTime = a2.longestFrameTime
    local intervalName = a2.intervalName
    local v2 = self._intervals[intervalName]

    if not v2 then
        u21:warning((("Missing interval %*"):format(intervalName)))
        return
    end

    local _countersEnabled = v2._countersEnabled
    local _eventStreamEnabled = v2._eventStreamEnabled

    local function makeStatName(a1, a2) -- Line: 682; types: a1: string, a2: string
        return "IntervalPerformanceTracker_" .. a1 .. "_" .. a2
    end

    local function cloneWithoutBulkSamples() -- Line: 688; upvalues: a2 (val), u140 (upval)
        local v1 = table.clone(a2)

        for i, j in u140 do
            v1[j] = nil
        end

        return v1
    end

    if not _countersEnabled and not _eventStreamEnabled then
        return
    end

    if not intervalName then
        return
    end

    if averageFPS then
        if not u69 then
            v1 = table.clone(a2)
        else
            v1 = table.clone(a2)

            for i, j in u140 do
                v1[j] = nil
            end
        end

        v1.duration = averageFPS
        v1.averageFps = if not u51 then nil else averageFPS

        sendFPSStat({
            statName = "IntervalPerformanceTracker_" .. "AverageFPS" .. "_" .. intervalName,
            eventStreamName = intervalName,
            metaData = v1,
            interval = averageFPS,
            excludeCounters = not _countersEnabled,
            excludeEventStream = not _eventStreamEnabled,
        })
    end

    if framesCount and _countersEnabled then
        if not u69 then
            v1 = table.clone(a2)
        else
            v1 = table.clone(a2)

            for k, n in u140 do
                v1[n] = nil
            end
        end

        v1.duration = framesCount
        sendFPSStat({
            statName = "IntervalPerformanceTracker_" .. "FramesCount" .. "_" .. intervalName,
            metaData = v1,
            interval = framesCount,
        })
    end

    if longestFrameTime and v2._countersEnabled then
        if not u69 then
            v1 = table.clone(a2)
        else
            v1 = table.clone(a2)

            for m, i5 in u140 do
                v1[i5] = nil
            end
        end

        v1.duration = longestFrameTime
        sendFPSStat({
            statName = "IntervalPerformanceTracker_" .. "LongestFrameTime" .. "_" .. intervalName,
            metaData = v1,
            interval = longestFrameTime,
        })
    end

    if u63 and _countersEnabled then
        local frameBuckets = a2.frameBuckets

        if frameBuckets then
            local v3 = {
                intervalName = intervalName,
                scrollType = a2.scroll_type,
                frameBucketsJson = frameBuckets,
            }
            v3.scrollSeconds = if not FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then
                nil
            else
                if not a3 then nil else a3.movingSeconds
            v3.distanceScreens = if not FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then
                nil
            else
                if not a3 then nil else a3.distanceScreens

            sendScrollFrameCounters(v3)
        end
    end
end

function u207:stopAndLogTracking(a2, a3)
    -- Line: 773
    -- upvalues: u91 (val), default (val), IntervalPerformanceTrackerTelemetryConfig (val)
    -- types: a2: string
    local v1

    if not u91 and not self._intervals[a2] then
        return
    end

    local v2 = self._intervals[a2]

    if not v2 then
        v1 = self
    else
        local v3, v4
        local v5 = v2:getResult()
        local v6 = {intervalName = a2}

        if v2._extraFields then
            for i, j in v2._extraFields do
                v6[i] = j
            end
        end

        local v7 = 0
        local v8 = nil
        local v9 = nil
        v3, v4, v1 = a2, a3, self

        for k, n in v5, v8, v9 do
            if n ~= nil then
                v7 = v7 + 1
            end

            v6[k] = n
        end

        if v7 > 0 then
            default:logRobloxTelemetryEvent(IntervalPerformanceTrackerTelemetryConfig, nil, v6)

            if game:GetFastFlag("DebugPrintIntervalPerformanceTrackerResults") then
                print("IntervalPerformanceTracker:" .. (tostring(v3)) .. " logged with results:")

                for m, i5 in v6 do
                    print("\t" .. (tostring(m)) .. " = " .. tostring(i5))
                end
            end
        end

        v1:_fireStatsTracking(v6, v4)

        v1._intervals[v3] = nil
    end

    v1:disconnectUnusedRenderStepped()
end

function u207.cancelTracking(a1, a2) -- Line: 829; upvalues: u91 (val); types: a2: string
    if not u91 and not a1._intervals[a2] then
        return
    end

    a1._intervals[a2] = nil
    a1:disconnectUnusedRenderStepped()
end

function u207:disconnectUnusedRenderStepped() -- Line: 839
    if not next(self._intervals) and self._renderSteppedConnection then
        self._renderSteppedConnection:Disconnect()

        self._renderSteppedConnection = nil
    end
end

u207.class = u207

return u207.new()