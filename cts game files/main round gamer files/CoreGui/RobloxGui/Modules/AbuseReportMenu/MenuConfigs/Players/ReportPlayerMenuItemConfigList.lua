-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Players.ReportPlayerMenuItemConfigList
-- Decompile time: 1.04 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
require(AbuseReportMenu.Components.Types)

local MenuConfigs = AbuseReportMenu.MenuConfigs
local MethodOfAbuseModalMenuConfig = require(MenuConfigs.Players.MethodOfAbuseModalMenuConfig)
local OptionalAttachScreenshotMenuConfig = require(MenuConfigs.Players.OptionalAttachScreenshotMenuConfig)
local PlayerModalSelectorMenuConfig = require(MenuConfigs.Players.PlayerModalSelectorMenuConfig)
local AbuseReasonModalSelectorMenuConfig = require(MenuConfigs.Players.AbuseReasonModalSelectorMenuConfig)
local SubmitReportButtonMenuConfig = require(MenuConfigs.Players.SubmitReportButtonMenuConfig)

return {
    MethodOfAbuseModalMenuConfig,
    PlayerModalSelectorMenuConfig,
    AbuseReasonModalSelectorMenuConfig,
    OptionalAttachScreenshotMenuConfig,
    require(MenuConfigs.Players.FreeFormCommentMenuConfig),
    SubmitReportButtonMenuConfig,
}