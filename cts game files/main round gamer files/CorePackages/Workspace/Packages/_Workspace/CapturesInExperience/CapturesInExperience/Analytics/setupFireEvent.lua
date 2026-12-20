-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Analytics.setupFireEvent
-- Decompile time: 3.87 ms

local Parent = script.Parent.Parent.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local fireDiagCounter = SocialLuaAnalytics.Analytics.FireEvent.fireDiagCounter
local fireEventStream = SocialLuaAnalytics.Analytics.FireEvent.fireEventStream
local fireTelemetry = SocialLuaAnalytics.Analytics.FireEvent.fireTelemetry
local DiagActionList = require(script.Parent.DiagActionList)

require(script.Parent.EventNames)

local EventStreamActionList = require(script.Parent.EventStreamActionList)
local TelemetryActionList = require(script.Parent.TelemetryActionList)

return function(a1)
    -- Line: 15
    -- upvalues: fireEventStream (val), EventStreamActionList (val), fireDiagCounter (val), DiagActionList (val)
    -- upvalues: fireTelemetry (val), TelemetryActionList (val)
    -- types: a1: table
    local u7 = fireEventStream({
        eventStreamImpl = a1.analytics.EventStream,
        eventList = EventStreamActionList,
        infoForAllEvents = a1.infoForAllEvents,
    })
    local u13 = fireDiagCounter({diagImpl = a1.analytics.Diag, eventList = DiagActionList})
    local u19 = fireTelemetry({telemetryImpl = a1.analytics.Telemetry, eventList = TelemetryActionList})

    return function(a1, a2)
        -- Line: 35
        -- upvalues: DiagActionList (upval), u13 (val), TelemetryActionList (upval), u19 (val)
        -- upvalues: EventStreamActionList (upval), u7 (val)
        if DiagActionList[a1] then
            u13(a1)
        end

        if TelemetryActionList[a1] then
            u19(a1, a2)
        end

        if EventStreamActionList[a1] then
            u7(a1, a2)
        end
    end
end