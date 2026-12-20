-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.V2.safetyServiceSignals
-- Decompile time: 0.33 ms

local SafetyService = game:GetService("SafetyService")
return {
    reportMenuTabOpen = function() -- Line: 8; upvalues: SafetyService (val)
        SafetyService:ReportMenuTabOpen()
    end,
    reportMenuTabClose = function() -- Line: 12; upvalues: SafetyService (val)
        SafetyService:ReportMenuTabClose()
    end,
}