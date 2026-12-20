-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Players.AbuseReasonModalSelectorMenuConfig
-- Decompile time: 1.45 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Constants = require(AbuseReportMenu.Components.Constants)

require(AbuseReportMenu.Components.Types)

local Cryo = require(CorePackages.Packages.Cryo)

return {
    componentType = "modalSelector",
    fieldLabel = "ReasonForAbuse",
    componentName = "AbuseReason",
    getIsVisible = function(a1) -- Line: 9
        return true
    end,
    getMenuItems = function(a1, a2) -- Line: 12; upvalues: Constants (val), Cryo (val)
        return Cryo.List.map(
            Cryo.Dictionary.values(if a1.methodOfAbuse ~= Constants.AbuseMethods.VoiceChat then Constants.PlayerAbuseTypes else Constants.PlayerVoiceAbuseTypes),
            function(a1) -- Line: 17; upvalues: a2 (val)
                return {label = a2[a1], identifier = a1}
            end
        )
    end,
    getSelectedValue = function(a1) -- Line: 24
        return a1.abuseReason
    end,
    onUpdateSelectedOption = function(a1, a2, a3, a4) -- Line: 27; upvalues: Constants (val)
        a4.analyticsDispatch({type = Constants.AnalyticsActions.IncrementReasonChanged})

        a4.analyticsDispatch({
            type = Constants.AnalyticsActions.SetReasonSelection,
            selection = a1.identifier,
        })

        a3({
            type = Constants.PlayerMenuActions.UpdateAbuseReason,
            abuseReason = a1.identifier,
        })
    end,
}