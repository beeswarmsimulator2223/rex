-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew["jest.main.config"]
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("WhatsNew")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "WhatsNew",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {"/storage/", "/telemetry/", "createWhatsNewStore.test", "createInGameWhatsNewHost.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}