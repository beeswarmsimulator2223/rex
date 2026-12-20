-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Players.AbuseReasonMenuConfig
-- Decompile time: 1.50 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Constants = require(AbuseReportMenu.Components.Constants)

require(AbuseReportMenu.Components.Types)

local Cryo = require(CorePackages.Packages.Cryo)

return {
    componentType = "dropdown",
    fieldLabel = "ReasonForAbuse",
    componentName = "AbuseReason",
    getIsVisible = function(a1) -- Line: 9
        return true
    end,
    getMenuItems = function(a1) -- Line: 12; upvalues: Constants (val), Cryo (val)
        return Cryo.Dictionary.values(if a1.methodOfAbuse ~= "Voice Chat" then Constants.PlayerAbuseTypes else Constants.PlayerVoiceAbuseTypes)
    end,
    onUpdateSelectedOption = function(a1, a2, a3, a4) -- Line: 18; upvalues: Constants (val)
        a4.analyticsDispatch({type = Constants.AnalyticsActions.IncrementReasonChanged})
        a4.analyticsDispatch({type = Constants.AnalyticsActions.SetReasonSelection, selection = a1})
        a3({type = Constants.PlayerMenuActions.UpdateAbuseReason, abuseReason = a1})
    end,
}