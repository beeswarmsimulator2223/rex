-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Experience.AbuseReasonMenuConfig
-- Decompile time: 0.65 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)

return {
    componentType = "dropdown",
    fieldLabel = "ReasonForAbuse",
    componentName = "AbuseReason",
    getIsVisible = function(a1) -- Line: 7
        return true
    end,
    getMenuItems = function(a1) -- Line: 10
        return {}
    end,
    onUpdateSelectedOption = function(a1, a2) -- Line: 13
    end,
    readonlyValue = Constants.InappropriateContentAbuseReason,
}