-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.isSpatial
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("AppCommonLib")).Parent
local VRService = require(Parent.MockableProxyServices).VRService
local isVRModeInStudio = require(script.Parent.isVRModeInStudio)

return function() -- Line: 7; upvalues: isVRModeInStudio (val), VRService (val)
    if isVRModeInStudio() then
        return true
    end

    return VRService.VREnabled
end