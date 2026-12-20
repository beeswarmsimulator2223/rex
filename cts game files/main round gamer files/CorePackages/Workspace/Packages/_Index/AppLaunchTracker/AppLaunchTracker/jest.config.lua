-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppLaunchTracker.AppLaunchTracker["jest.config"]
-- Decompile time: 0.62 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AppLaunchTracker",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}