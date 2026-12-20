-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagChatTranslationHoldoutEnabled
-- Decompile time: 0.25 ms

game:DefineFastFlag("ChatTranslationHoldoutEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("ChatTranslationHoldoutEnabled")
end