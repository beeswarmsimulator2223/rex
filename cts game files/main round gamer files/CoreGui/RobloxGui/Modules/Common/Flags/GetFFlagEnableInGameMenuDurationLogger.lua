-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.Flags.GetFFlagEnableInGameMenuDurationLogger
-- Decompile time: 0.22 ms

game:DefineFastFlag("EnableInGameMenuDurationLogger", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableInGameMenuDurationLogger")
end