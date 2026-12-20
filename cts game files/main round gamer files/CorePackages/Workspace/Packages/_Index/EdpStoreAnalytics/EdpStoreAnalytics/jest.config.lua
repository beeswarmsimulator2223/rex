-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EdpStoreAnalytics.EdpStoreAnalytics["jest.config"]
-- Decompile time: 0.42 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "EdpStoreAnalytics",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}