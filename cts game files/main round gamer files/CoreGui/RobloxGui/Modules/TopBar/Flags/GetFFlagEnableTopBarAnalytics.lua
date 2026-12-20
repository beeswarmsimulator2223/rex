-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Flags.GetFFlagEnableTopBarAnalytics
-- Decompile time: 0.30 ms

game:DefineFastFlag("EnableTopBarAnalytics", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableTopBarAnalytics")
end