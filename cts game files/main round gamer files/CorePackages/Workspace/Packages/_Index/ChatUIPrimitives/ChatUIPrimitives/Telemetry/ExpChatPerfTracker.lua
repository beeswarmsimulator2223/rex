-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Telemetry.ExpChatPerfTracker
-- Decompile time: 4.70 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local u21 = require(Parent.Lumberyak).Logger.new(nil, "ExpChatPerfTracker")
local ExpChatPerfEventConfig = require(script.Parent.ExpChatPerfEventConfig)
local EventTypes = ExpChatPerfEventConfig.EventTypes
local Events = ExpChatPerfEventConfig.Events
local EventConfig = ExpChatPerfEventConfig.EventConfig
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local ScrollIntervalTracker = require(Parent.ScrollIntervalTracker)
local FFlagExpChatMigrateScrollIntervalTracker = require(ChatUIPrimitives.Flags.FFlagExpChatMigrateScrollIntervalTracker)
local FFlagExpChatPerfTrackerTabName = require(ChatUIPrimitives.Flags.FFlagExpChatPerfTrackerTabName)
local u44 = {}

function u44.start(a1, a2, a3)
    -- Line: 25
    -- upvalues: EventConfig (val), EventTypes (val), TimeToInteractiveTracker (val)
    -- upvalues: FFlagExpChatPerfTrackerTabName (val), IntervalPerformanceTracker (val), u21 (val)
    -- types: a3: table?
    local v1 = EventConfig[a1] or {}

    if v1.type == EventTypes.TTI then
        v1.onStart(a2)
        TimeToInteractiveTracker.trackStart(v1.baseName)

        if FFlagExpChatPerfTrackerTabName and a3 and a3.tabName then
            TimeToInteractiveTracker.updateMetadata(
                v1.baseName,
                {page = a3.tabName}
            )
        end

        return true
    end

    if v1.type ~= EventTypes.Interval then
        u21:warning((("ExpChatPerfTracker.start: unknown event type for event: %*"):format(a1)))
        return false
    end

    if not v1.canStart(a2) then
        return false
    end

    IntervalPerformanceTracker:cancelTracking(v1.name)
    v1.onStart(a2)

    if not FFlagExpChatPerfTrackerTabName or not a3 then
        IntervalPerformanceTracker:startTracking(v1.name, nil, v1.intervalMetrics, true, true)
    else
        IntervalPerformanceTracker:startTracking(v1.name, nil, v1.intervalMetrics, true, true, a3)
    end

    return true
end

function u44.finish(a1, a2, a3)
    -- Line: 61
    -- upvalues: EventConfig (val), EventTypes (val), FFlagExpChatPerfTrackerTabName (val)
    -- upvalues: TimeToInteractiveTracker (val), u21 (val), IntervalPerformanceTracker (val)
    -- types: a3: table?
    local v1 = EventConfig[a1] or {}

    if v1.type == EventTypes.TTI then
        if not v1.canFinish(a2) then
            return
        end

        if FFlagExpChatPerfTrackerTabName and a3 and a3.tabName then
            TimeToInteractiveTracker.updateMetadata(
                v1.baseName,
                {page = a3.tabName}
            )
        end

        TimeToInteractiveTracker.trackEnd(v1.baseName)

        return
    end

    if v1.type ~= EventTypes.Interval then
        u21:warning((("ExpChatPerfTracker.finish: unknown event type for event: %*"):format(a1)))
        return
    end

    if not v1.canFinish(a2) then
        return
    end

    if FFlagExpChatPerfTrackerTabName and a3 then
        u21:warning("Unable to update finished interval extra fields")
    end

    v1.onFinish(a2)
    IntervalPerformanceTracker:stopAndLogTracking(v1.name)
end

function u44.cancel(a1, a2)
    -- Line: 85
    -- upvalues: EventConfig (val), EventTypes (val), TimeToInteractiveTracker (val), IntervalPerformanceTracker (val)
    -- upvalues: u21 (val)
    local v1 = EventConfig[a1] or {}

    if v1.type == EventTypes.TTI then
        TimeToInteractiveTracker.resetEvent(v1.baseName)
        return
    end

    if v1.type ~= EventTypes.Interval then
        u21:warning((("ExpChatPerfTracker.cancel: unknown event type for event: %*"):format(a1)))
        return
    end

    v1.onFinish(a2)
    IntervalPerformanceTracker:cancelTracking(v1.name)
end

function u44.cancelAll() -- Line: 97; upvalues: EventConfig (val), u44 (val)
    for i, j in EventConfig do
        u44.cancel(i)
    end
end

u44.Events = Events

function u44.startChatWindowScrollInterval(a1, a2, a3, a4)
    -- Line: 104
    -- upvalues: u44 (val), FFlagExpChatMigrateScrollIntervalTracker (val), ScrollIntervalTracker (val)
    -- upvalues: SocialLuaAnalytics (val)
    -- types: a2: userdata, a4: table?
    local v1 = {debugName = a1}

    local function v2(a1_2) -- Line: 113; upvalues: u44 (upval), a1 (val), a4 (val)
        return u44.start(a1, a1_2, a4)
    end

    local function v3(a1_2) -- Line: 116; upvalues: u44 (upval), a1 (val)
        u44.finish(a1, a1_2)
    end

    if FFlagExpChatMigrateScrollIntervalTracker then
        return ScrollIntervalTracker.createScrollIntervalTracker(v2, v3, a2, a3, v1)
    end

    return SocialLuaAnalytics.Performance.createScrollIntervalTracker(v2, v3, a2, a3, v1)
end

return u44