-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.setupFireEvent
-- Decompile time: 1.55 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local SocialLuaAnalytics = dependencies.SocialLuaAnalytics
local DiagActionList = require(script.Parent.DiagActionList)
local fireEventStream = SocialLuaAnalytics.Analytics.FireEvent.fireEventStream
local fireDiagCounter = SocialLuaAnalytics.Analytics.FireEvent.fireDiagCounter
local EventStreamActionList = require(script.Parent.EventStreamActionList)
local AnalyticsService = dependencies.AnalyticsService

return function(a1)
    -- Line: 11
    -- upvalues: fireEventStream (val), EventStreamActionList (val), fireDiagCounter (val), AnalyticsService (val)
    -- upvalues: DiagActionList (val)
    -- types: a1: table
    local u7 = fireEventStream({
        eventStreamImpl = a1.analytics.EventStream,
        eventList = EventStreamActionList,
        infoForAllEvents = a1.infoForAllEvents,
    })
    local v1 = {}
    local Diag = if a1.analytics.Diag then a1.analytics.Diag else AnalyticsService.Diag
    v1.diagImpl = Diag
    v1.eventList = DiagActionList
    local u20 = fireDiagCounter(v1)

    return function(a1, a2) -- Line: 27; upvalues: u20 (val), DiagActionList (upval), u7 (val)
        if u20 and DiagActionList[a1] then
            u20(a1)
        end

        return u7(a1, a2)
    end
end