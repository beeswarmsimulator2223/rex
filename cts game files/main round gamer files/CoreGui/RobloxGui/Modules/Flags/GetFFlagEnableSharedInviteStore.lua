-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagEnableSharedInviteStore
-- Decompile time: 0.31 ms

game:DefineFastFlag("EnableSharedInviteStore", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableSharedInviteStore")
end