-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator["jest.config"]
-- Decompile time: 0.98 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "NotificationsOrchestrator",
    mockDataModel = true,
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}