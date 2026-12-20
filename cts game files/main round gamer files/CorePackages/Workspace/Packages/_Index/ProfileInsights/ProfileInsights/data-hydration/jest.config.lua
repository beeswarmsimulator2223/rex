-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileInsights.ProfileInsights["data-hydration"]["jest.config"]
-- Decompile time: 0.49 ms

local Parent_3 = script.Parent.Parent.Parent
local JestConfigs = require(Parent_3.Dev.JestConfigs)

return {
    displayName = "ProfileInsightsDataHydration",
    mockDataModel = true,
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}