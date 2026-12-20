-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.getSideSheetMenuPageHeight
-- Decompile time: 0.72 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Constants = require(InExperienceSideSheet.Common.Constants)

return function(a1, a2) -- Line: 9; upvalues: Constants (val); types: a1: number, a2: number
    return a1 - Constants.MenuScreenMargin * 2 - a2
end