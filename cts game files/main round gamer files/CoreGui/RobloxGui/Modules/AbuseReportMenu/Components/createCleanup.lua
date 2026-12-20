-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.createCleanup
-- Decompile time: 2.35 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
require(AbuseReportMenu.Components.Types)

local CorePackages = game:GetService("CorePackages")
local Constants = require(AbuseReportMenu.Components.Constants)
local ReportTypes = Constants.ReportTypes
local EventIngestService = game:GetService("EventIngestService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ReportAnythingAnalytics = require(AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics)
local EventIngest = (require(CorePackages.Workspace.Packages.Analytics)).AnalyticsReporters.EventIngest
local v1 = require(CorePackages.Workspace.Packages.Analytics).Analytics.new(RbxAnalyticsService)
local ReportAbuseAnalytics = require(AbuseReportMenu.Analytics.ReportAbuseAnalytics)
local collectAnalyticsParameters = require(AbuseReportMenu.Analytics.collectAnalyticsParameters)
local u65 = ReportAbuseAnalytics.new(EventIngest.new(EventIngestService), v1.Diag, ReportAbuseAnalytics.MenuContexts.NewMenu)

return function(a1, a2, a3, a4)
    -- Line: 22
    -- upvalues: ReportTypes (val), collectAnalyticsParameters (val), ReportAnythingAnalytics (val), u65 (val)
    -- upvalues: Constants (val)
    -- types: a2: function, a3: function, a4: string
    return function(a1_2, a2_2)
        -- Line: 28
        -- upvalues: a1 (val), a4 (val), ReportTypes (upval), collectAnalyticsParameters (upval)
        -- upvalues: ReportAnythingAnalytics (upval), u65 (upval), Constants (upval), a2 (val), a3 (val)
        if not a1.menuEverShown then
            return
        end

        local v1 = if a4 ~= ReportTypes.Person then
            collectAnalyticsParameters.forExperienceReport(a1, a1_2, ReportAnythingAnalytics.getAccumulatedParameters())
        else
            collectAnalyticsParameters.forPersonReport(a1, a1_2, ReportAnythingAnalytics.getAccumulatedParameters())
        u65:reportInGameAbuseReportInteraction(v1)
        a2_2({type = Constants.ReportAnythingActions.ClearAnnotationFlowProperties})
        a2({type = Constants.AnalyticsActions.Reset})
        ReportAnythingAnalytics.clear()
        a3(nil)
        u65:endAbuseReportSession()
    end
end