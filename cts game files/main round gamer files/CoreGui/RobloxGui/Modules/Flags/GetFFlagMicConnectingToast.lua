-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagMicConnectingToast
-- Decompile time: 0.22 ms

game:DefineFastFlag("MicConnectingToast", false)
return function() -- Line: 3
    return game:GetFastFlag("MicConnectingToast")
end