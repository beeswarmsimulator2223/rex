-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Flags.GetFFlagEnableNativeToWebviewMiddleware
-- Decompile time: 0.42 ms

game:DefineFastFlag("LuaAppChallengeMoreTelemetryEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("LuaAppChallengeMoreTelemetryEnabled")
end