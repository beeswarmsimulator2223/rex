-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModalImpressions.ServerTriggeredModalImpressions["jest.config"]
-- Decompile time: 0.66 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ServerTriggeredModalImpressions",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}