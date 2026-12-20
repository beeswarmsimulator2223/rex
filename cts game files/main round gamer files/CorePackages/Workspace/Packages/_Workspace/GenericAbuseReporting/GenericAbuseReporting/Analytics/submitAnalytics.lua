-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Analytics.submitAnalytics
-- Decompile time: 4.30 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local EventIngestService = game:GetService("EventIngestService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = GenericAbuseReporting.Parent
local EventIngest = require(Parent.Analytics).AnalyticsReporters.EventIngest
local u27 = require(Parent.Analytics).Analytics.new(RbxAnalyticsService)
local Cryo = require(Parent.Cryo)

require(script.Parent.AnalyticsReducer)

local u42 = require(GenericAbuseReporting.Logger):new("AbuseReport Analytics")
local u43 = {}
u43.ReportTimeSpent = game:DefineFastString("GenericAbuseReportingTimeSpentStat", "TimeSpent")
u43.SubmittedAbuseType = game:DefineFastString("GenericAbuseReportingSubmittedAbuseTypeStat", "SubmittedAbuseType")
local u56 = {"Unspecified", "Submit", "Abandon"}

return function(a1, a2)
    -- Line: 22
    -- upvalues: u27 (val), u43 (val), Cryo (val), u56 (val), EventIngest (val), EventIngestService (val), u42 (val)
    -- types: a2: string
    local Diag = u27.Diag
    Diag:reportStats(a1.context .. "_" .. u43.ReportTimeSpent, a1.accumulated_time_ms)

    local v1 = a1.context .. "_" .. u43.SubmittedAbuseType .. "_" .. a1.reason_selection
    Diag:reportCounter(v1, 1)

    local v2 = math.floor(workspace:GetServerTimeNow() * 1000 - a1.accumulated_time_ms)
    local v3 = Cryo.Dictionary.union(
        a1,
        {accumulated_time_ms = v2, interaction_type = (table.find(u56, a2) or 1) - 1}
    )

    ;(EventIngest.new(EventIngestService)):sendEventDeferred(a1.context, a1.event_type, v3)
    u42:info("Submitted. context: {} interaction_type: {} abuseTypeCategory: {} timeSpent (ms): {}", a1.context, a2, v1, v2)
end