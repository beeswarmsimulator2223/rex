-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileInsights.ProfileInsights["jest.config"]
-- Decompile time: 0.56 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ProfileInsights",
    testMatch = {"**/*.test", "!**/data-hydration/**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}