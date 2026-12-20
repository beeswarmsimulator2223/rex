-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.getSideSheetDrawerWidth
-- Decompile time: 0.68 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent

require(Parent.Signals)

local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)

return function(a1) -- Line: 10; upvalues: GetSideSheetConfigStore (val)
    return GetSideSheetConfigStore(a1).getSideSheetDrawerWidth(a1)
end