-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.isAppChatShownBesideSideSheet
-- Decompile time: 0.72 ms

local CorePackages = game:GetService("CorePackages")
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local ConnectDropdown = InExperienceSideSheet.Constants.IntegrationIds.ConnectDropdown

return function()
    -- Line: 8
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), InExperienceSideSheet (val), ConnectDropdown (val)
    return FFlagKeepSideSheetOpenBesideMenu
        and (InExperienceSideSheet.getWindowShownBesideSideSheet(false)) == ConnectDropdown
end