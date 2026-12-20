-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsRcc.PlatformLeaderboardsRcc["jest.config"]
-- Decompile time: 0.68 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PlatformLeaderboardsRcc",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}