-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging["jest.config"]
-- Decompile time: 0.76 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "UnifiedLogging",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}