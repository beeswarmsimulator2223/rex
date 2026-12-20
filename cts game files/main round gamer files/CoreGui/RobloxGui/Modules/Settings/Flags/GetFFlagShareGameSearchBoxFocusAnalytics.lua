-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagShareGameSearchBoxFocusAnalytics
-- Decompile time: 0.36 ms

game:DefineFastFlag("ShareGameSearchBoxFocusAnalytics", false)
return function() -- Line: 3
    return game:GetFastFlag("ShareGameSearchBoxFocusAnalytics")
end