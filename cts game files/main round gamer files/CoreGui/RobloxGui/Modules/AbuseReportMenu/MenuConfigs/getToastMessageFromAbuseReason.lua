-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.getToastMessageFromAbuseReason
-- Decompile time: 1.14 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local Constants = require(AbuseReportMenu.Components.Constants)
local ReportSuccessToast = Constants.ReportSuccessToast
local PlayerAbuseTypes = Constants.PlayerAbuseTypes

return function(a1, a2)
    -- Line: 6
    -- upvalues: ReportSuccessToast (val), PlayerAbuseTypes (val), Constants (val)
    -- types: a1: string, a2: boolean?
    local ChatGeneric = ReportSuccessToast.ChatGeneric

    if a1 == PlayerAbuseTypes.Cheating then
        ChatGeneric = ReportSuccessToast.Cheating
    elseif a1 == PlayerAbuseTypes.Username then
        ChatGeneric = ReportSuccessToast.BadUserName
    elseif a1 == PlayerAbuseTypes.Links or a1 == Constants.InappropriateContentAbuseReason then
        ChatGeneric = ReportSuccessToast.Place
    end

    if a2 then
        ChatGeneric = ReportSuccessToast.ReportAnythingGeneric
    end

    return ChatGeneric
end