-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsProfiler.CoreScriptsProfiler["jest.config"]
-- Decompile time: 0.73 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "CoreScriptsProfiler",
    mockDataModel = true,
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}