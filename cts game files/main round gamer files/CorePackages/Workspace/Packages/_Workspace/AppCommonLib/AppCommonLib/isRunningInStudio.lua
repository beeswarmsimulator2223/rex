-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.isRunningInStudio
-- Decompile time: 0.32 ms

return function() -- Line: 1
    return game:GetService("RunService"):IsStudio() and not _G.__TESTEZ_RUNNING_TEST__
end