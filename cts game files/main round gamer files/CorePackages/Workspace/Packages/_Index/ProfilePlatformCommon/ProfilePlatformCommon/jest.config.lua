-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfilePlatformCommon.ProfilePlatformCommon["jest.config"]
-- Decompile time: 1.07 ms

local Parent = (script:FindFirstAncestor("ProfilePlatformCommon")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ProfilePlatformCommon",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}