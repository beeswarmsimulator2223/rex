-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore["jest.config"]
-- Decompile time: 0.67 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "LeaderboardStore",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}