-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Analytics.setupFireEvent
-- Decompile time: 1.74 ms

local Parent = (script:FindFirstAncestor("ProfileQRCode")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local DiagActionList = require(script.Parent.DiagActionList)
local fireEventStream = SocialLuaAnalytics.Analytics.FireEvent.fireEventStream
local fireDiagCounter = SocialLuaAnalytics.Analytics.FireEvent.fireDiagCounter
local EventStreamActionList = require(script.Parent.EventStreamActionList)

return function(a1)
    -- Line: 10
    -- upvalues: fireEventStream (val), EventStreamActionList (val), fireDiagCounter (val), DiagActionList (val)
    -- types: a1: table
    local u7 = fireEventStream({
        eventStreamImpl = a1.analytics.EventStream,
        eventList = EventStreamActionList,
        infoForAllEvents = a1.infoForAllEvents,
    })
    local u13 = fireDiagCounter({diagImpl = a1.analytics.Diag, eventList = DiagActionList})

    return function(a1, a2) -- Line: 26; upvalues: DiagActionList (upval), u13 (val), u7 (val)
        if DiagActionList[a1] then
            u13(a1)
        end

        return u7(a1, a2)
    end
end