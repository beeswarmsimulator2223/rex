-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore
-- Decompile time: 0.56 ms

require(script.Types)

local windowShownBesideSideSheet = require(script.windowShownBesideSideSheet)

return {
    Analytics = require(script.Analytics.AnalyticsConstants),
    Constants = require(script.Constants),
    GetSideSheetStore = require(script.Stores.GetSideSheetStore),
    getClaimedWindowAreaBesideSideSheet = require(script.getClaimedWindowAreaBesideSideSheet),
    getSideSheetVisibility = require(script.getSideSheetVisibility),
    getWindowShownBesideSideSheet = windowShownBesideSideSheet.getWindowShownBesideSideSheet,
    logSidesheetClosed = require(script.Analytics.SidesheetAnalytics).logSidesheetClosed,
    releaseWindowBesideSideSheet = require(script.releaseWindowBesideSideSheet),
    setWindowShownBesideSideSheet = windowShownBesideSideSheet.setWindowShownBesideSideSheet,
    ["jest.config"] = script["jest.config"],
}