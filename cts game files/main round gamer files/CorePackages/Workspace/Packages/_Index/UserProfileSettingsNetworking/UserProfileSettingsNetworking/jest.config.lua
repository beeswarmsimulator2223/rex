-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserProfileSettingsNetworking.UserProfileSettingsNetworking["jest.config"]
-- Decompile time: 1.00 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "UserProfileSettingsNetworking",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}