-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Analytics.setupFireAnalyticsEvents
-- Decompile time: 2.18 ms

local Parent_2 = script.Parent.Parent
local SocialLuaAnalytics = require(Parent_2.dependencies).SocialLuaAnalytics
local EventNames = require(script.Parent.Enums.EventNames)
local fireReportStats = require(script.Parent.fireReportStats)
local fireEventStream = SocialLuaAnalytics.Analytics.FireEvent.fireEventStream
local fireDiagCounter = SocialLuaAnalytics.Analytics.FireEvent.fireDiagCounter
local AnalyticsEvents = require(script.Parent.AnalyticsEvents)
local DiagEvents = require(script.Parent.DiagEvents)

return function(a1)
    -- Line: 12
    -- upvalues: fireEventStream (val), AnalyticsEvents (val), fireDiagCounter (val), DiagEvents (val)
    -- upvalues: fireReportStats (val), EventNames (val)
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
    local v3 = {}
    local Diag_2 = if not a1.analytics then a1.diag else a1.analytics.Diag
    v3.diagImpl = Diag_2
    v3.eventList = DiagEvents
    local u36 = fireReportStats(v3)

    return function(a1, a2)
        -- Line: 35
        -- upvalues: DiagEvents (upval), EventNames (upval), u36 (val), u24 (val), AnalyticsEvents (upval), u13 (val)
        if DiagEvents[a1] then
            if a1 ~= EventNames.ContactImportingTime then
                u24(a1)
            else
                u36(EventNames.ContactImportingTime, a2)
            end
        end

        if AnalyticsEvents[a1] then
            u13(a1, a2)
        end
    end
end