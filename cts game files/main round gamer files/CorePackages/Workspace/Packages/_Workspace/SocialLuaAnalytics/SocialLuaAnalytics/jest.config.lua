-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics["jest.config"]
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SocialLuaAnalytics",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}