-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetailTelemetry.GameDetailTelemetry["jest.config"]
-- Decompile time: 0.60 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "GameDetailTelemetry",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}