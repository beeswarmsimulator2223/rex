-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Reducers.reportPersonUIStateReducer
-- Decompile time: 2.23 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local Constants = require(AbuseReportMenu.Components.Constants)

require(AbuseReportMenu.Components.Types)

local PlayerMenuActions = Constants.PlayerMenuActions

return function(a1, a2) -- Line: 7; upvalues: PlayerMenuActions (val), Constants (val)
    local v1 = table.clone(a1)
    local type = a2.type

    if type == PlayerMenuActions.UpdateAbuseReason then
        v1.abuseReason = a2.abuseReason
        return v1
    end

    if type == PlayerMenuActions.UpdateComment then
        v1.comment = a2.comment
        return v1
    end

    if type == PlayerMenuActions.UpdateMethodOfAbuse then
        v1.playerObjects = {}
        v1.abuseReason = nil
        v1.methodOfAbuse = a2.methodOfAbuse

        return v1
    end

    if type == PlayerMenuActions.UpdateAbuser then
        v1.allegedAbuserId = a2.abuseId
        v1.allegedAbuser = a2.abuser

        return v1
    end

    if type == PlayerMenuActions.UpdatePlayerNameMap then
        v1.playerObjects = a2.playerObjects
        return v1
    end

    if type == PlayerMenuActions.SetVoiceEnabled then
        v1.isVoiceEnabled = a2.enabled
        return v1
    end

    if type == PlayerMenuActions.SetMenuOpenTimestamp then
        v1.menuOpenedUnixTimestampMilliseconds = a2.timestamp
        return v1
    end

    if type == PlayerMenuActions.ClearState then
        return (table.clone(Constants.InitPersonUIState))
    end

    if type == PlayerMenuActions.SetShowModalSelector then
        v1.isModalSelectorShown = a2.isShown
        v1.modalSelectorCellData = a2.cellData

        return v1
    end

    if type == PlayerMenuActions.SetPreselectedPlayer then
        v1.preselectedPlayer = a2.player
    end

    return v1
end