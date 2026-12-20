-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore.getSideSheetVisibility
-- Decompile time: 0.40 ms

local Parent = script:FindFirstAncestor("InExperienceSideSheetStore").Parent
require(Parent.Signals)

local GetDrawerVisibleStore = require(Parent.Drawer.GetDrawerVisibleStore)

return function(a1) -- Line: 9; upvalues: GetDrawerVisibleStore (val)
    return GetDrawerVisibleStore(a1).getDrawerVisible(a1)
end