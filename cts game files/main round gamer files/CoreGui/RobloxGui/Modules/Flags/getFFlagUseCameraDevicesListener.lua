-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.getFFlagUseCameraDevicesListener
-- Decompile time: 0.23 ms

game:DefineFastFlag("UseCameraDevicesListener", false)
return function() -- Line: 3
    return game:GetFastFlag("UseCameraDevicesListener")
end