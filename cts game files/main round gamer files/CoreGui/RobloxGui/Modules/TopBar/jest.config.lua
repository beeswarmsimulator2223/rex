-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar["jest.config"]
-- Decompile time: 0.97 ms

local CorePackages = game:GetService("CorePackages")
local JestConfigs = require(CorePackages.Workspace.Packages.JestConfigs)

return {
    displayName = "TopBar",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        script.Parent.TestHelpers.JestSetupDummyInstances,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(10, 10),
        JestConfigs.setupFiles.RetryTimes,
    },
}