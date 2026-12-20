-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore.releaseWindowBesideSideSheet
-- Decompile time: 1.24 ms

local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local Parent = InExperienceSideSheetStore.Parent
local GetDrawerVisibleStore = require(Parent.Drawer.GetDrawerVisibleStore)
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags.FFlagKeepSideSheetOpenBesideMenu)
local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)
local SidesheetAnalytics = require(InExperienceSideSheetStore.Analytics.SidesheetAnalytics)

return function(a1, a2)
    -- Line: 16
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), GetSideSheetStore (val), GetDrawerVisibleStore (val)
    -- upvalues: SidesheetAnalytics (val)
    -- types: a1: string, a2: string
    if not FFlagKeepSideSheetOpenBesideMenu then
        return false
    end

    local v1 = GetSideSheetStore(false)

    if v1.getWindowShownBesideSideSheet(false) ~= a1 then
        return false
    end

    v1.setWindowShownBesideSideSheet(nil)

    local v2 = GetDrawerVisibleStore(false)

    if not v2.getDrawerVisible(false) then
        return true
    end

    v2.setDrawerVisible(false)
    SidesheetAnalytics.logSidesheetClosed(a2)

    return true
end