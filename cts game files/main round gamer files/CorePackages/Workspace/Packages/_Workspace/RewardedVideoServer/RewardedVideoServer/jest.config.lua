-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RewardedVideoServer.RewardedVideoServer["jest.config"]
-- Decompile time: 2.44 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "RewardedVideoServer",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
    testMatch = {"**/*.test"},
}