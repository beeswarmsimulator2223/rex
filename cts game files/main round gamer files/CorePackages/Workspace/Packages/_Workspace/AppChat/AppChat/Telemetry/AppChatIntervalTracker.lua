-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.AppChatIntervalTracker
-- Decompile time: 13.19 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local u12 = require(AppChat.Logger):new("AppChatPerf")
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local AppChatPerfEvent = require(AppChat.Telemetry.AppChatPerfEvent)
local AppChatPerfEventInfo = require(AppChat.Telemetry.AppChatPerfEventInfo)
local AppChatTTITracker = require(AppChat.Telemetry.AppChatTTITracker)
local u29 = {"duration", "averageFPS", "longestFrameTime"}
local u33 = {
    "duration",
    "averageFPS",
    "framesCount",
    "longestFrameTime",
    "frameTimeAvgMs",
    "frameTimeStdDevMs",
    "frameTimeDistributionMs",
    "frameBuckets",
    "rawFrameTimesMs",
    "rawScrollPositionSamplesCsv",
}
local u44 = {}

local function canStartInterval(a1) -- Line: 53; upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val)
    local v1 = AppChatPerfEventInfo.getParentTTI(a1)
    local v2 = AppChatPerfEventInfo.getTTIPage(v1)

    if not AppChatTTITracker.isInteractive(v1) then
        return false, v2 .. "_not_interactive"
    end

    local v3 = AppChatTTITracker.getInteractiveTimestamp(v1)

    if v3 and os.clock() - v3 < 0.5 then
        return false, v2 .. "_interactive_settling_delay"
    end

    return true, nil
end

local function getMetricsToTrack(a1) -- Line: 73; upvalues: AppChatPerfEvent (val), u33 (val), u29 (val)
    if a1 ~= AppChatPerfEvent.ScrollConversationList and a1 ~= AppChatPerfEvent.ScrollMessageList then
        return u29
    end

    return u33
end

local u47 = {}

function u47.start(a1, a2, a3)
    -- Line: 86
    -- upvalues: AppChatPerfEventInfo (val), canStartInterval (val), u12 (val), IntervalPerformanceTracker (val)
    -- upvalues: AppChatPerfEvent (val), u33 (val), u29 (val), u44 (val)
    -- types: a3: userdata?
    local v1 = AppChatPerfEventInfo.getIntervalName(a1)
    local v2, v3 = canStartInterval(a1)

    if not v2 then
        u12:debug("Perf start ignored: {} (reason={})", a1, v3 or "unknown")
        return false
    end

    u12:debug("Interval Start: {}", v1)
    IntervalPerformanceTracker:startTracking(v1, nil, if a1 == AppChatPerfEvent.ScrollConversationList then u33 else if a1 ~= AppChatPerfEvent.ScrollMessageList then u29 else u33, true, true, nil, a3)

    u44[a1] = true

    return true
end

function u47.finish(a1)
    -- Line: 109
    -- upvalues: AppChatPerfEventInfo (val), u44 (val), u12 (val), IntervalPerformanceTracker (val)
    local v1 = AppChatPerfEventInfo.getIntervalName(a1)

    if not u44[a1] then
        return false
    end

    u12:debug("Interval Stop: {}", v1)
    IntervalPerformanceTracker:stopAndLogTracking(v1)

    u44[a1] = false

    return true
end

function u47.cancel(a1)
    -- Line: 120
    -- upvalues: AppChatPerfEventInfo (val), u44 (val), u12 (val), IntervalPerformanceTracker (val)
    local v1 = AppChatPerfEventInfo.getIntervalName(a1)

    if not u44[a1] then
        return false
    end

    u12:debug("Interval Cancel: {}", v1)
    IntervalPerformanceTracker:cancelTracking(v1)

    u44[a1] = false

    return true
end

function u47.isActive(a1) -- Line: 131; upvalues: u44 (val)
    return u44[a1] == true
end

function u47.cancelIntervalsForTTI(a1, a2)
    -- Line: 137
    -- upvalues: AppChatPerfEventInfo (val), u44 (val), u12 (val), IntervalPerformanceTracker (val)
    -- types: a2: string
    local v1

    for i, j in (AppChatPerfEventInfo.getIntervalsForTTI(a1)) do
        if u44[j] then
            v1 = AppChatPerfEventInfo.getIntervalName(j)
            u12:debug("Canceling interval ({}): {}", a2, v1)
            IntervalPerformanceTracker:cancelTracking(v1)

            u44[j] = false
        end
    end
end

AppChatTTITracker.setOnConversationSwitch(function(a1) -- Line: 150; upvalues: u47 (val)
    u47.cancelIntervalsForTTI(a1, "conversation_switch")
end)

return u47