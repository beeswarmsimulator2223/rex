-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ScrollIntervalTracker.ScrollIntervalTracker["jest.config"]
-- Decompile time: 0.83 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ScrollIntervalTracker",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}