-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias["jest.config"]
-- Decompile time: 0.42 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SetAlias",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}