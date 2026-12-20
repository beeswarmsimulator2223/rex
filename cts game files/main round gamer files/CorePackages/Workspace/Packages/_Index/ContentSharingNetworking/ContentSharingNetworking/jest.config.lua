-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContentSharingNetworking.ContentSharingNetworking["jest.config"]
-- Decompile time: 0.72 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ContentSharingNetworking",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}