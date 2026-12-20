-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Resources.InGameAssetReportAnalytics
-- Decompile time: 2.30 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local EventIngestService = game:GetService("EventIngestService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = InGameAssetReporting.Parent
local EventIngest = require(Parent.Analytics).AnalyticsReporters.EventIngest
local u27 = require(Parent.Analytics).Analytics.new(RbxAnalyticsService)
local Cryo = require(Parent.Cryo)

require(InGameAssetReporting.InGameAssetReportUI.Resources.Types)

local u36 = {}
u36.ReportTimeSpent = game:DefineFastString("InGameAssetReportingTimeSpentStat", "TimeSpent")
u36.SubmittedAbuseType = game:DefineFastString("InGameAssetReportingSubmittedAbuseTypeStat", "SubmittedAbuseType")

function submitAnalytics(a1, a2)
    -- Line: 17
    -- upvalues: EventIngest (val), EventIngestService (val), u27 (val), Cryo (val), u36 (val)
    -- types: a2: number
    local v1 = EventIngest.new(EventIngestService)
    local Diag = u27.Diag
    local v2 = math.floor(workspace:GetServerTimeNow() * 1000 - a1.accumulated_time_ms)
    local v3 = Cryo.Dictionary.join(
        a1,
        {accumulated_time_ms = v2, interaction_type = a2}
    )
    local v4 = a1.context .. "_" .. u36.ReportTimeSpent
    local v5 = a1.context .. "_" .. u36.SubmittedAbuseType .. "_" .. a1.reason_selection

    Diag:reportStats(v4, v2)
    Diag:reportCounter(v5, 1)
    v1:sendEventDeferred(a1.context, a1.event_type, v3)
end

return submitAnalytics