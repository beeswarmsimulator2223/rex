-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagEnablePlayerNamesEnabledSetting
-- Decompile time: 0.37 ms

game:DefineFastFlag("EnablePlayerNamesEnabledSetting", false)
return function() -- Line: 3
    return game:GetEngineFeature("EnablePlayerNamesEnabledSettingEngineFeature")
        and game:GetFastFlag("EnablePlayerNamesEnabledSetting")
end