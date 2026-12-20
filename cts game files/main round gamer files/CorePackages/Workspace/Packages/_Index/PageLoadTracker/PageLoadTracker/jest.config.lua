-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker["jest.config"]
-- Decompile time: 0.85 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PageLoadTracker",
    mockDataModel = true,
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}