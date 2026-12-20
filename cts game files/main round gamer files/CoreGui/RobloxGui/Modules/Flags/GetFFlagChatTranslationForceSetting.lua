-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagChatTranslationForceSetting
-- Decompile time: 0.27 ms

game:DefineFastFlag("ChatTranslationForceSetting", false)
return function() -- Line: 3
    return game:GetFastFlag("ChatTranslationForceSetting")
end