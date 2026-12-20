-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections["jest.mockDataModel.config"]
-- Decompile time: 0.59 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "GameCollections-MockDataModel",
    mockDataModel = true,
    testMatch = {"**/SendGameImpressions.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}