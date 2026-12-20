-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SignalsMiddleware.SignalsMiddleware["jest.config"]
-- Decompile time: 0.42 ms

local Parent_2 = script.Parent.Parent
local JestConfigs = require(Parent_2.Dev.JestConfigs)

return {
    displayName = "SignalsMiddleware",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}