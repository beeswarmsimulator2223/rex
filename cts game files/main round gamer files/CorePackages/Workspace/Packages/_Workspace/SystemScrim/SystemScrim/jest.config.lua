-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SystemScrim.SystemScrim["jest.config"]
-- Decompile time: 1.34 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SystemScrim",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}