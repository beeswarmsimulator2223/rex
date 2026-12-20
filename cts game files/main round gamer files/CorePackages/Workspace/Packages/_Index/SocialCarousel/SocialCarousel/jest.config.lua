-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel["jest.config"]
-- Decompile time: 0.71 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SocialCarousel",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        script.Parent.TestHelpers.collisionMatcherSetup,
        JestConfigs.setupFiles.RetryTimes,
    },
}