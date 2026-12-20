-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.ChatLineReportAnalytics
-- Decompile time: 3.02 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local EventIngestService = game:GetService("EventIngestService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = ChatLineReporting.Parent
local EventIngest = require(Parent.Analytics).AnalyticsReporters.EventIngest
local u27 = require(Parent.Analytics).Analytics.new(RbxAnalyticsService)
local Cryo = require(Parent.Cryo)

require(ChatLineReporting.Common.Types)

local u35 = {}
u35.ReportTimeSpent = game:DefineFastString("ChatLineReportingTimeSpentStat", "TimeSpent")
u35.SubmittedAbuseType = game:DefineFastString("ChatLineReportingSubmittedAbuseTypeStat", "SubmittedAbuseType")

function submitAnalytics(a1, a2, a3)
    -- Line: 17
    -- upvalues: EventIngest (val), EventIngestService (val), u27 (val), Cryo (val), u35 (val)
    -- types: a2: number, a3: boolean
    local v1 = EventIngest.new(EventIngestService)
    local Diag = u27.Diag
    local v2 = math.floor(workspace:GetServerTimeNow() * 1000 - a1.accumulated_time_ms)
    local v3 = Cryo.Dictionary.join(
        a1,
        {accumulated_time_ms = v2, interaction_type = a2, mute_button_clicked = a3}
    )
    local v4 = a1.context .. "_" .. u35.ReportTimeSpent
    local v5 = a1.context .. "_" .. u35.SubmittedAbuseType .. "_" .. a1.reason_selection

    Diag:reportStats(v4, v2)
    Diag:reportCounter(v5, 1)
    v1:sendEventDeferred(a1.context, a1.event_type, v3)
end

return submitAnalytics