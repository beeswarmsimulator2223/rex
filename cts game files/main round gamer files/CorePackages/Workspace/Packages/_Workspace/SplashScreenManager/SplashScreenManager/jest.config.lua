-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SplashScreenManager.SplashScreenManager["jest.config"]
-- Decompile time: 1.85 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SplashScreenManager",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}