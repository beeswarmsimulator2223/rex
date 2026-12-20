-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsClient.PlatformLeaderboardsClient["jest.config"]
-- Decompile time: 0.92 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PlatformLeaderboardsClient",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}