-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Analytics.setupFireAnalyticsEvents
-- Decompile time: 1.50 ms

local Parent_2 = script.Parent.Parent
local SocialLuaAnalytics = require(Parent_2.dependencies).SocialLuaAnalytics
local DiagEvents = require(script.Parent.DiagEvents)
local fireEventStream = SocialLuaAnalytics.Analytics.FireEvent.fireEventStream
local fireDiagCounter = SocialLuaAnalytics.Analytics.FireEvent.fireDiagCounter
local AnalyticsEvents = require(script.Parent.AnalyticsEvents)

return function(a1)
    -- Line: 10
    -- upvalues: fireEventStream (val), AnalyticsEvents (val), fireDiagCounter (val), DiagEvents (val)
    -- types: a1: table
    local v1 = {}
    local EventStream = if not a1.analytics then
        a1.eventStreamImpl
    else
        a1.analytics.EventStream
    v1.eventStreamImpl = EventStream
    v1.eventList = AnalyticsEvents
    v1.infoForAllEvents = a1.defaultAnalyticsInfo
    local u13 = fireEventStream(v1)
    local v2 = {}
    local Diag = if not a1.analytics then a1.diag else a1.analytics.Diag
    v2.diagImpl = Diag
    v2.eventList = DiagEvents
    local u24 = fireDiagCounter(v2)

    return function(a1, a2) -- Line: 28; upvalues: u24 (val), u13 (val)
        u24(a1)
        u13(a1, a2)
    end
end