-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableInAppBugReporting
-- Decompile time: 0.52 ms

local u5 = game:DefineFastFlag("EnableInAppBugReporting", false)
return function() -- Line: 3; upvalues: u5 (val)
    return u5 and game:GetEngineFeature("BugReporterProtocol")
end