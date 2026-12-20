-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Analytics.setupFireEvent
-- Decompile time: 1.55 ms

local Parent = script.Parent.Parent.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local fireDiagCounter = SocialLuaAnalytics.Analytics.FireEvent.fireDiagCounter
local fireEventStream = SocialLuaAnalytics.Analytics.FireEvent.fireEventStream
local EventStreamActionList = require(script.Parent.EventStreamActionList)
local DiagActionList = require(script.Parent.DiagActionList)

return function(a1)
    -- Line: 11
    -- upvalues: fireEventStream (val), EventStreamActionList (val), fireDiagCounter (val), DiagActionList (val)
    -- types: a1: table
    local u7 = fireEventStream({
        eventStreamImpl = a1.analytics.EventStream,
        eventList = EventStreamActionList,
        infoForAllEvents = a1.infoForAllEvents,
    })
    local u13 = fireDiagCounter({diagImpl = a1.analytics.Diag, eventList = DiagActionList})

    return function(a1, a2) -- Line: 26; upvalues: u13 (val), DiagActionList (upval), u7 (val)
        if u13 and DiagActionList[a1] then
            u13(a1)
        end

        return u7(a1, a2)
    end
end