-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Reducers.reportExperienceUIStateReducer
-- Decompile time: 0.70 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local Constants = require(AbuseReportMenu.Components.Constants)

require(AbuseReportMenu.Components.Types)

local PlayerMenuActions = Constants.PlayerMenuActions

return function(a1, a2) -- Line: 6; upvalues: PlayerMenuActions (val)
    local v1 = table.clone(a1)

    if a2.type == PlayerMenuActions.UpdateComment then
        v1.comment = a2.comment
    end

    return v1
end