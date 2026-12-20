-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.closeWindowBesideSideSheet
-- Decompile time: 0.75 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local Service = require(Chrome.Service)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

return function(a1)
    -- Line: 14
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), InExperienceSideSheet (val), Service (val)
    -- types: a1: string
    local v1 = FFlagKeepSideSheetOpenBesideMenu
        and InExperienceSideSheet.getWindowShownBesideSideSheet(false) == a1

    if v1 then
        InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
    end

    Service:toggleWindow(a1)

    if v1 then
        InExperienceSideSheet.toggleSideSheet(false)
        InExperienceSideSheet.logSidesheetClosed(InExperienceSideSheet.Analytics.Source.WindowClosed)
    end
end