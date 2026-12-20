-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagEnableExplicitSettingsChangeAnalytics
-- Decompile time: 0.37 ms

game:DefineFastFlag("EnableExplicitSettingsChangeAnalytics", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableExplicitSettingsChangeAnalytics")
end