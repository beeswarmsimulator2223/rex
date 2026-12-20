-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew["jest.mockDataModel.config"]
-- Decompile time: 6.11 ms

local Parent = (script:FindFirstAncestor("WhatsNew")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "WhatsNew-MockDataModel",
    mockDataModel = true,
    testMatch = {
        "**/storage/**/*.test",
        "**/telemetry/**/*.test",
        "**/createWhatsNewStore.test",
        "**/createInGameWhatsNewHost.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}