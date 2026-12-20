-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.Navigation.fireNavigationEvent
-- Decompile time: 1.27 ms

local fireEventStream = require(script.Parent.Parent.FireEvent.fireEventStream)
local fireDiagCounter = require(script.Parent.Parent.FireEvent.fireDiagCounter)
local DiagEventList = require(script.Parent.DiagEventList)
local EventStreamEventList = require(script.Parent.EventStreamEventList)

require(script.Parent.Parent.FireEvent.Types)

return function(a1)
    -- Line: 8
    -- upvalues: fireEventStream (val), EventStreamEventList (val), fireDiagCounter (val), DiagEventList (val)
    -- types: a1: table
    local u8 = fireEventStream({
        eventStreamImpl = a1.analytics.EventStream,
        eventList = EventStreamEventList,
        loggerImpl = a1.loggerImpl,
        infoForAllEvents = a1.infoForAllEvents,
    })
    local u15 = fireDiagCounter({
        diagImpl = a1.analytics.Diag,
        eventList = DiagEventList,
        loggerImpl = a1.loggerImpl,
    })

    return function(a1, a2)
        -- Line: 21
        -- upvalues: EventStreamEventList (upval), u8 (val), DiagEventList (upval), u15 (val)
        if EventStreamEventList[a1] then
            u8(a1, a2)
        end

        if DiagEventList[a1] then
            u15(a1)
        end

        return DateTime.now()
    end
end