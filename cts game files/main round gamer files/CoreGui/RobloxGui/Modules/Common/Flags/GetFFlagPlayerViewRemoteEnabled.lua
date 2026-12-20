-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.Flags.GetFFlagPlayerViewRemoteEnabled
-- Decompile time: 0.23 ms

game:DefineFastFlag("PlayerViewRemoteEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("PlayerViewRemoteEnabled")
end