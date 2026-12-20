-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagFilterSecurityAlertsVRToastEnabled
-- Decompile time: 0.52 ms

game:DefineFastFlag("FilterSecurityAlertsVRToastEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("FilterSecurityAlertsVRToastEnabled")
end