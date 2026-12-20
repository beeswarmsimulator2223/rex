-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HomePageLoadTracker.HomePageLoadTracker["jest.config"]
-- Decompile time: 0.38 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "HomePageLoadTracker",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}