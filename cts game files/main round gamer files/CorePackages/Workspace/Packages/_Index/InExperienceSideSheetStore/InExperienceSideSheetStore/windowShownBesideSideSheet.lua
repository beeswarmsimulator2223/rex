-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore.windowShownBesideSideSheet
-- Decompile time: 0.57 ms

local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local Parent = InExperienceSideSheetStore.Parent

require(Parent.Signals)

local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)

return {
    getWindowShownBesideSideSheet = function(a1) -- Line: 10; upvalues: GetSideSheetStore (val)
        return GetSideSheetStore(false).getWindowShownBesideSideSheet(a1)
    end,
    setWindowShownBesideSideSheet = function(a1) -- Line: 17; upvalues: GetSideSheetStore (val); types: a1: string?
        GetSideSheetStore(false).setWindowShownBesideSideSheet(a1)
    end,
}