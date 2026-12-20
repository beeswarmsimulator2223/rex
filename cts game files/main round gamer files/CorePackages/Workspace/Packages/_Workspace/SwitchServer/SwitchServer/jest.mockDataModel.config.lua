-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SwitchServer.SwitchServer["jest.mockDataModel.config"]
-- Decompile time: 0.80 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SwitchServer-MockDataModel",
    mockDataModel = true,
    testMatch = {"**/createSwitchServerStore.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}