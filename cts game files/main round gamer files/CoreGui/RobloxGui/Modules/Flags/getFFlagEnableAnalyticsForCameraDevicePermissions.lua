-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.getFFlagEnableAnalyticsForCameraDevicePermissions
-- Decompile time: 0.44 ms

game:DefineFastFlag("EnableAnalyticsForCameraDevicePermissions", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableAnalyticsForCameraDevicePermissions")
end