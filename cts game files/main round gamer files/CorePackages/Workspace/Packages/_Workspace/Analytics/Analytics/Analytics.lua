-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.Analytics
-- Decompile time: 2.80 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local AnalyticsReporters = script.Parent.AnalyticsReporters
local Diag = require(AnalyticsReporters.Diag)
local EventStream = require(AnalyticsReporters.EventStream)
local GoogleAnalytics = require(AnalyticsReporters.GoogleAnalytics)
local Influx = require(AnalyticsReporters.Influx)
local u20 = {}
u20.__index = u20

function u20.new(a1)
    -- Line: 35
    -- upvalues: RbxAnalyticsService (val), Diag (val), EventStream (val), GoogleAnalytics (val), Influx (val)
    -- upvalues: u20 (val)
    -- types: a1: userdata?
    if not a1 then
        a1 = RbxAnalyticsService
    end

    local v1 = {
        Diag = Diag.new(a1),
        EventStream = EventStream.new(a1),
        GoogleAnalytics = GoogleAnalytics.new(a1),
        InfluxDb = Influx.new(a1),
    }
    setmetatable(v1, u20)

    return v1
end

function u20.mock() -- Line: 63; upvalues: u20 (val)
    return u20.new({
        ReportCounter = function() -- Line: 66
        end,
        ReportInfluxSeries = function() -- Line: 67
        end,
        ReportStats = function() -- Line: 68
        end,
        SetRBXEvent = function() -- Line: 69
        end,
        SetRBXEventStream = function() -- Line: 70
        end,
        TrackEvent = function() -- Line: 71
        end,
        UpdateHeartbeatObject = function() -- Line: 72
        end,
        SendEventDeferred = function() -- Line: 73
        end,
    })
end

return u20