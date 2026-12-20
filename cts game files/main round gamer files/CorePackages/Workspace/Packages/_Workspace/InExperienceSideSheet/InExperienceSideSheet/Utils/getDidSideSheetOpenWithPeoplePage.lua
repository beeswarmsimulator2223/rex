-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage
-- Decompile time: 0.72 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent

require(Parent.Signals)

local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)

return function(a1) -- Line: 10; upvalues: GetSideSheetConfigStore (val)
    return GetSideSheetConfigStore(a1).getDidSideSheetOpenWithPeoplePage(a1)
end