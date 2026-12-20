-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask.isAvailable
-- Decompile time: 0.73 ms

local VrCommon = script:FindFirstAncestor("VrCommon")
local Parent = VrCommon.Parent
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local FFlagEnableQuestWebTasks = require(VrCommon.Flags.FFlagEnableQuestWebTasks)

return function() -- Line: 9; upvalues: FFlagEnableQuestWebTasks (val), IsVRAppBuild (val)
    return FFlagEnableQuestWebTasks and IsVRAppBuild()
end