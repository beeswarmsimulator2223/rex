-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet["jest.mockDataModel.config"]
-- Decompile time: 1.53 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ShareSheet-MockDataModel",
    mockDataModel = true,
    testMatch = {"**/telemetry/**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}