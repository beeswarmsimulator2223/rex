-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Stores["jest.config"]
-- Decompile time: 1.55 ms

local Parent = (script:FindFirstAncestor("UserProfiles")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "UserProfilesStores",
    mockDataModel = true,
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}