-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.getIsSupportedOnPlatform
-- Decompile time: 0.40 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local AppCommonLib = require(Parent.AppCommonLib)
local IsVRAppBuild = AppCommonLib.IsVRAppBuild
local isTenFootInterface = AppCommonLib.isTenFootInterface

return function() -- Line: 8; upvalues: IsVRAppBuild (val), isTenFootInterface (val)
    return not IsVRAppBuild() and not isTenFootInterface()
end