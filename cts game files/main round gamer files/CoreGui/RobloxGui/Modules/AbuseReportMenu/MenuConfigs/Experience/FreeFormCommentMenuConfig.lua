-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Experience.FreeFormCommentMenuConfig
-- Decompile time: 0.57 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)

return {
    componentType = "freeComments",
    componentName = "FreeComments",
    getIsVisible = function(a1) -- Line: 7
        return true
    end,
    onUpdate = function(a1, a2, a3, a4) -- Line: 10; upvalues: Constants (val); types: a1: string
        a4.analyticsDispatch({type = Constants.AnalyticsActions.SetCommentAdded, commentAdded = #a1 > 0})
        a3({type = Constants.PlayerMenuActions.UpdateComment, comment = a1})
    end,
}