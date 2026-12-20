-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding["jest.config"]
-- Decompile time: 0.65 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "FriendsLanding",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        Parent_2.TestHelpers.CollisionMatchersSetup,
        Parent_2.TestHelpers.NetworkImplHandler,
        JestConfigs.setupFiles.RemoveLeakedScreenGuis,
        JestConfigs.setupFiles.RetryTimes,
    },
}