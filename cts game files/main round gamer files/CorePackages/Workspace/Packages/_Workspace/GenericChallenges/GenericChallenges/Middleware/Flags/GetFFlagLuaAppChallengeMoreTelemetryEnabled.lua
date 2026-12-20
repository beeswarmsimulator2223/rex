-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Flags.GetFFlagLuaAppChallengeMoreTelemetryEnabled
-- Decompile time: 0.36 ms

game:DefineFastFlag("EnableNativeToWebviewMiddleware", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableNativeToWebviewMiddleware")
end