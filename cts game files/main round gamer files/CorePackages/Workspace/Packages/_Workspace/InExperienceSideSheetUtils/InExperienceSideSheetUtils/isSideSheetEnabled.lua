-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheetUtils.InExperienceSideSheetUtils.isSideSheetEnabled
-- Decompile time: 1.58 ms

local Parent = (script:FindFirstAncestor("InExperienceSideSheetUtils")).Parent
local isPioneerLaunch = (require(Parent.PioneerUtils)).isPioneerLaunch

return game:DefineFastFlag("EnableSideSheet10", false) or isPioneerLaunch()