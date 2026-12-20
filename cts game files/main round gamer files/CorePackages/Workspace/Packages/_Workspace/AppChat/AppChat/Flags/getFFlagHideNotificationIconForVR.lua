-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.getFFlagHideNotificationIconForVR
-- Decompile time: 0.36 ms

game:DefineFastFlag("HideNotificationIconForVR", false)
return function() -- Line: 3
    return game:GetFastFlag("HideNotificationIconForVR")
end