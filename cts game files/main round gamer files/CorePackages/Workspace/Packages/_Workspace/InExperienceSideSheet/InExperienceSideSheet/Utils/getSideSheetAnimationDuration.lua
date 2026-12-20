-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.getSideSheetAnimationDuration
-- Decompile time: 0.46 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Constants = require(InExperienceSideSheet.Parent.Drawer).Constants

return function() -- Line: 7; upvalues: Constants (val)
    return Constants.DRAWER_ANIM_SETTINGS.duration
end