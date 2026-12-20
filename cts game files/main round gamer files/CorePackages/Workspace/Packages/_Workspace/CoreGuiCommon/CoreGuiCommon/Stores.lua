-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Stores
-- Decompile time: 2.05 ms

local CoreGuiCommon = script:FindFirstAncestor("CoreGuiCommon")
local Parent = CoreGuiCommon.Parent
local FFlagAddUILessMode = (require(Parent.SharedFlags)).FFlagAddUILessMode
local FFlagTopBarSignalizeMenuOpen = require(CoreGuiCommon.Flags).FFlagTopBarSignalizeMenuOpen
local FFlagTopBarSignalizeKeepOutAreas = require(CoreGuiCommon.Flags).FFlagTopBarSignalizeKeepOutAreas
local FFlagTopBarSignalizeHealthBar = require(CoreGuiCommon.Flags).FFlagTopBarSignalizeHealthBar
local FFlagEnableUISelector = require(CoreGuiCommon.Flags).FFlagEnableUISelector

return {
    GetUILessStore = if not FFlagAddUILessMode then nil else require(script.GetUILessStore),
    GetInspectAndBuyStore = if not FFlagTopBarSignalizeMenuOpen then nil else require(script.GetInspectAndBuyStore),
    GetKeepOutAreasStore = if not FFlagTopBarSignalizeKeepOutAreas then nil else require(script.GetKeepOutAreasStore),
    GetLocalHumanoidStore = if not FFlagTopBarSignalizeHealthBar then nil else require(script.GetLocalHumanoidStore),
    GetUiSelectorSignalStore = if not FFlagEnableUISelector then nil else require(script.GetUiSelectorSignalStore),
}