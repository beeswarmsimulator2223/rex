-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SignalsUtils.SignalsUtils["jest.config"]
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    mockDataModel = true,
    displayName = "SignalsUtils",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}