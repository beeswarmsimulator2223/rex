-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagSingleUserInvitePageKeybind
-- Decompile time: 0.40 ms

game:DefineFastFlag("SingleUserInvitePageKeybind", false)
return function() -- Line: 3
    return game:GetFastFlag("SingleUserInvitePageKeybind")
end