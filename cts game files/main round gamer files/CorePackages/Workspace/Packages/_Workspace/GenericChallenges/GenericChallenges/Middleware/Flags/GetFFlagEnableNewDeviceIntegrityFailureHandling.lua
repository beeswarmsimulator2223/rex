-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Flags.GetFFlagEnableNewDeviceIntegrityFailureHandling
-- Decompile time: 0.40 ms

game:DefineFastFlag("EnableNewDeviceIntegrityFailureHandling", false)
return function() -- Line: 2
    return game:GetFastFlag("EnableNewDeviceIntegrityFailureHandling")
end