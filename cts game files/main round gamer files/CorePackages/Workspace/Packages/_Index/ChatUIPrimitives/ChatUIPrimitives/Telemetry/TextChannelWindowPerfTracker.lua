-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Telemetry.TextChannelWindowPerfTracker
-- Decompile time: 4.72 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local u14 = {"duration", "averageFPS", "longestFrameTime"}
local u23 = game:DefineFastFlag("TextChannelWindowPerfTrackingEnabled", false)
local u24 = nil
local u25 = {}
local u26 = {}
local v1 = {}

local function toStatNameComponent(a1) -- Line: 31; types: a1: string
    return (string.gsub(a1, "[^%w_%-%.]", "_"))
end

local function isEnabled() -- Line: 35; upvalues: u24 (ref), u23 (val)
    if u24 ~= nil then
        return u24
    end

    return u23
end

function v1.withTrackers(a1, a2)
    -- Line: 43
    -- upvalues: TimeToInteractiveTracker (ref), IntervalPerformanceTracker (ref)
    TimeToInteractiveTracker = a1
    IntervalPerformanceTracker = a2
end

function v1._setEnabledForTesting(a1) -- Line: 48; upvalues: u24 (ref); types: a1: boolean?
    u24 = a1
end

function v1.startMountTTI(a1)
    -- Line: 54
    -- upvalues: u24 (ref), u23 (val), TimeToInteractiveTracker (ref)
    -- types: a1: string
    if not (if u24 == nil then u23 else u24) then
        return
    end

    TimeToInteractiveTracker.trackStart("TextChannelWindow_MountTTI_" .. string.gsub(a1, "[^%w_%-%.]", "_"))
end

function v1.finishMountTTI(a1)
    -- Line: 61
    -- upvalues: u24 (ref), u23 (val), TimeToInteractiveTracker (ref)
    -- types: a1: string
    if not (if u24 == nil then u23 else u24) then
        return
    end

    TimeToInteractiveTracker.trackEnd("TextChannelWindow_MountTTI_" .. string.gsub(a1, "[^%w_%-%.]", "_"))
end

local function sendIntervalName(a1) -- Line: 68; types: a1: string
    return "TextChannelWindow_MessageSendToRenderInterval_" .. string.gsub(a1, "[^%w_%-%.]", "_")
end

local function receiveIntervalName(a1) -- Line: 72; types: a1: string
    return "TextChannelWindow_MessageReceiveToRenderInterval_" .. string.gsub(a1, "[^%w_%-%.]", "_")
end

function v1.startSendInterval(a1, a2)
    -- Line: 76
    -- upvalues: u24 (ref), u23 (val), u25 (ref), IntervalPerformanceTracker (ref), u14 (val)
    -- types: a1: string, a2: string
    local v1

    if not (if u24 == nil then u23 else u24) then
        return
    end

    local v2 = u25[a2]
    local v3 = not (v2 == nil) and v2.timestamp or 0

    if v2 ~= nil and v2.id ~= nil then
        v1 = v3 + 5

        if os.clock() < v1 then
            return
        end
    end

    u25[a2] = {id = a1, timestamp = os.clock()}
    v1 = "TextChannelWindow_MessageSendToRenderInterval_" .. string.gsub(a2, "[^%w_%-%.]", "_")

    IntervalPerformanceTracker:cancelTracking(v1)
    IntervalPerformanceTracker:startTracking(v1, nil, u14, true, true)
end

function v1.startReceiveInterval(a1, a2)
    -- Line: 91
    -- upvalues: u24 (ref), u23 (val), u26 (ref), IntervalPerformanceTracker (ref), u14 (val)
    -- types: a1: string, a2: string
    local v1

    if not (if u24 == nil then u23 else u24) then
        return
    end

    local v2 = u26[a2]
    local v3 = not (v2 == nil) and v2.timestamp or 0

    if v2 ~= nil and v2.id ~= nil then
        v1 = v3 + 5

        if os.clock() < v1 then
            return
        end
    end

    u26[a2] = {id = a1, timestamp = os.clock()}
    v1 = "TextChannelWindow_MessageReceiveToRenderInterval_" .. string.gsub(a2, "[^%w_%-%.]", "_")

    IntervalPerformanceTracker:cancelTracking(v1)
    IntervalPerformanceTracker:startTracking(v1, nil, u14, true, true)
end

function v1.finishMessageIntervals(a1)
    -- Line: 108
    -- upvalues: u24 (ref), u23 (val), u25 (ref), IntervalPerformanceTracker (ref), u26 (ref)
    -- types: a1: string
    if not (if u24 == nil then u23 else u24) then
        return
    end

    for i, j in u25 do
        if j.id == a1 then
            u25[i] = {}
            IntervalPerformanceTracker:stopAndLogTracking("TextChannelWindow_MessageSendToRenderInterval_" .. (string.gsub(i, "[^%w_%-%.]", "_")))
        end
    end

    for k, n in u26 do
        if n.id == a1 then
            u26[k] = {}
            IntervalPerformanceTracker:stopAndLogTracking("TextChannelWindow_MessageReceiveToRenderInterval_" .. (string.gsub(k, "[^%w_%-%.]", "_")))
        end
    end
end

function v1.cancelForChannel(a1)
    -- Line: 127
    -- upvalues: u24 (ref), u23 (val), u25 (ref), IntervalPerformanceTracker (ref), u26 (ref)
    -- types: a1: string
    if not (if u24 == nil then u23 else u24) then
        return
    end

    if u25[a1] then
        u25[a1] = {}
        IntervalPerformanceTracker:cancelTracking("TextChannelWindow_MessageSendToRenderInterval_" .. (string.gsub(a1, "[^%w_%-%.]", "_")))
    end

    if u26[a1] then
        u26[a1] = {}
        IntervalPerformanceTracker:cancelTracking("TextChannelWindow_MessageReceiveToRenderInterval_" .. (string.gsub(a1, "[^%w_%-%.]", "_")))
    end
end

function v1.cancelAll() -- Line: 142; upvalues: u25 (ref), IntervalPerformanceTracker (ref), u26 (ref)
    for i in u25 do
        IntervalPerformanceTracker:cancelTracking("TextChannelWindow_MessageSendToRenderInterval_" .. (string.gsub(i, "[^%w_%-%.]", "_")))
    end

    for j in u26 do
        IntervalPerformanceTracker:cancelTracking("TextChannelWindow_MessageReceiveToRenderInterval_" .. (string.gsub(j, "[^%w_%-%.]", "_")))
    end

    u25 = {}
    u26 = {}
end

return v1