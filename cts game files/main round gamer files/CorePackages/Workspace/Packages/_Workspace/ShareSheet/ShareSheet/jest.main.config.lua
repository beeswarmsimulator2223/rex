-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet["jest.main.config"]
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ShareSheet",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {"/telemetry/"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}