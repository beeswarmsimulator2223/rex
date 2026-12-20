-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.GetDefaultQualityLevel
-- Decompile time: 0.47 ms

local IsVRAppBuild = require(script.Parent.IsVRAppBuild)
return function() -- Line: 3; upvalues: IsVRAppBuild (val)
    if IsVRAppBuild() then
        return Enum.QualityLevel.Level07
    end

    return Enum.QualityLevel.Automatic
end