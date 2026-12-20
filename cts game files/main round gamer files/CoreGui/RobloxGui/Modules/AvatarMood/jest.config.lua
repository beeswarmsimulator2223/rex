-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarMood["jest.config"]
-- Decompile time: 0.87 ms

local CorePackages = game:GetService("CorePackages")
local JestConfigs = require(CorePackages.Workspace.Packages.JestConfigs)

return {
    displayName = "AvatarMood",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.createPromiseRejectionHandler(10, 10),
        JestConfigs.setupFiles.RetryTimes,
    },
}