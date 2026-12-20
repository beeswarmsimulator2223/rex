-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Flags.GetFFlagFullscreenTitleBarInjectGameServices
-- Decompile time: 0.24 ms

game:DefineFastFlag("FullscreenTitleBarInjectGameServices", false)
return function() -- Line: 3
    return game:GetFastFlag("FullscreenTitleBarInjectGameServices")
end