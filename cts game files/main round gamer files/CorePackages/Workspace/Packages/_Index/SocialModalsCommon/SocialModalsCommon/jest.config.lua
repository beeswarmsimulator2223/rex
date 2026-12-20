-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialModalsCommon.SocialModalsCommon["jest.config"]
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("SocialModalsCommon")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SocialModalsCommon",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}