-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Flags.GetFFlagEnableAmpUserMismatchTelemetry
-- Decompile time: 0.63 ms

game:DefineFastFlag("EnableAmpUserMismatchTelemetry", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableAmpUserMismatchTelemetry")
end