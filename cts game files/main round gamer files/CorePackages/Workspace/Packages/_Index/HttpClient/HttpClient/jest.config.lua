-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient["jest.config"]
-- Decompile time: 0.51 ms

local Parent_2 = script.Parent.Parent
local JestConfigs = require(Parent_2.Dev.JestConfigs)

return {
    displayName = "HttpClient",
    mockDataModel = true,
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}