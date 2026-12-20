-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppObservability.AppObservability["jest.config"]
-- Decompile time: 1.23 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AppObservability",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}