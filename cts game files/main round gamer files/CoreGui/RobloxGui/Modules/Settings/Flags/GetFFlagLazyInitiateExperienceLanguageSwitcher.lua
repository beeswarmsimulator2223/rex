-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagLazyInitiateExperienceLanguageSwitcher
-- Decompile time: 0.69 ms

game:DefineFastFlag("LazyInitiateExperienceLanguageSwitcher", false)
return function() -- Line: 3
    return game:GetFastFlag("LazyInitiateExperienceLanguageSwitcher")
end