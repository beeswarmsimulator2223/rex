-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SpawnEffectTooltip["jest.config"]
-- Decompile time: 0.73 ms

local CorePackages = game:GetService("CorePackages")
local JestConfigs = require(CorePackages.Workspace.Packages.JestConfigs)

return {
    displayName = "SpawnEffectTooltip",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(10, 10),
    },
}