-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Flags.GetFFlagTruncateDeviceSelection
-- Decompile time: 0.22 ms

game:DefineFastFlag("TruncateDeviceSelection", false)
return function() -- Line: 3
    return game:GetFastFlag("TruncateDeviceSelection")
end