-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.IsVRAppBuild
-- Decompile time: 0.75 ms

local VRService = game:GetService("VRService")
local isVRModeInStudio = require(script.Parent.isVRModeInStudio)

return function() -- Line: 5; upvalues: isVRModeInStudio (val), VRService (val)
    if isVRModeInStudio() then
        return true
    end

    return VRService:IsVRAppBuild()
end