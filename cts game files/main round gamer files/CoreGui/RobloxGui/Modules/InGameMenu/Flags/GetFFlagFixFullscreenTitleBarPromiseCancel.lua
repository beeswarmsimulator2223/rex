-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Flags.GetFFlagFixFullscreenTitleBarPromiseCancel
-- Decompile time: 0.26 ms

game:DefineFastFlag("FixFullscreenTitleBarPromiseCancel", false)
return function() -- Line: 3
    return game:GetFastFlag("FixFullscreenTitleBarPromiseCancel")
end