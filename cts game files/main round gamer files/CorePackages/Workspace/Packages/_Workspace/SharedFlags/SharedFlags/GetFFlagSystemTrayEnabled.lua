-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagSystemTrayEnabled
-- Decompile time: 0.85 ms

game:DefineFastFlag("SystemTrayDeviceSettings2", false)
return function() -- Line: 3
    return game:GetEngineFeature("EnableSystemTray") and game:GetFastFlag("SystemTrayDeviceSettings2")
end