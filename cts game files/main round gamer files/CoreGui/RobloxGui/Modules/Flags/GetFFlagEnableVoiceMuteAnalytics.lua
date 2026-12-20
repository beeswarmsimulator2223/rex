-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagEnableVoiceMuteAnalytics
-- Decompile time: 0.22 ms

game:DefineFastFlag("EnableVoiceMuteAnalytics", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableVoiceMuteAnalytics")
end