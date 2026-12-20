-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IntervalPerformanceTracker.IntervalPerformanceTracker["jest.config"]
-- Decompile time: 0.92 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "IntervalPerformanceTracker",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}