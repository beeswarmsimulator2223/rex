-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections["jest.main.config"]
-- Decompile time: 0.50 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "GameCollections",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {"SendGameImpressions.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}