-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode["jest.config"]
-- Decompile time: 0.70 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ProfileQRCode",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        script.Parent.TestHelpers.collisionMatcherSetup,
        script.Parent.TestHelpers.NetworkImplHandler,
        JestConfigs.setupFiles.RemoveLeakedScreenGuis,
        JestConfigs.setupFiles.RetryTimes,
    },
}