-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.WebViewUtils.WebViewUtils["jest.config"]
-- Decompile time: 0.71 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    mockDataModel = true,
    displayName = "WebViewUtils",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}