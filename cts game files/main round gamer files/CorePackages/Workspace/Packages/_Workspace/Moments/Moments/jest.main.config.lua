-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments["jest.main.config"]
-- Decompile time: 0.85 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "Moments",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {"/Analytics/", "/Upload/postLifecycleSubscription.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}