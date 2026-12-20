-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ScrollTelemetry.ScrollTelemetry["jest.config"]
-- Decompile time: 0.54 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ScrollTelemetry",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}