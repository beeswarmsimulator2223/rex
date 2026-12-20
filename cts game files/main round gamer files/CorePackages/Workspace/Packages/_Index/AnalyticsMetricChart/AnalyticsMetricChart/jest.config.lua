-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AnalyticsMetricChart.AnalyticsMetricChart["jest.config"]
-- Decompile time: 0.84 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AnalyticsMetricChart",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}