-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarContextMenu["jest.config"]
-- Decompile time: 0.68 ms

local CorePackages = game:GetService("CorePackages")
local JestConfigs = require(CorePackages.Workspace.Packages.JestConfigs)

return {
    displayName = "AvatarContextMenu",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {"ContextMenuItems.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(10, 10),
        JestConfigs.setupFiles.RetryTimes,
    },
}