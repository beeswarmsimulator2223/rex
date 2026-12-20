-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksNetworking.ShareLinksNetworking["jest.config"]
-- Decompile time: 0.99 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ShareLinksNetworking",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}