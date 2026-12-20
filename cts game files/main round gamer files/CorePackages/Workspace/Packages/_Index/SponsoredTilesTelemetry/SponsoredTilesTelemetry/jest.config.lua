-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTilesTelemetry.SponsoredTilesTelemetry["jest.config"]
-- Decompile time: 0.95 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SponsoredTilesTelemetry",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}