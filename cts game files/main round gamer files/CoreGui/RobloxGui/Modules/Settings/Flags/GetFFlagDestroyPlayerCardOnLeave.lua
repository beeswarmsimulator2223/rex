-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagDestroyPlayerCardOnLeave
-- Decompile time: 0.27 ms

game:DefineFastFlag("DestroyPlayerCardOnLeave", false)
return function() -- Line: 3
    return game:GetFastFlag("DestroyPlayerCardOnLeave")
end