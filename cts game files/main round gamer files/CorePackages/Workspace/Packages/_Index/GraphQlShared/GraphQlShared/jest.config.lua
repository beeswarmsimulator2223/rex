-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GraphQlShared.GraphQlShared["jest.config"]
-- Decompile time: 0.35 ms

local Parent_2 = script.Parent.Parent
local JestConfigs = require(Parent_2.Dev.JestConfigs)

return {
    displayName = "GraphQlSharedJest3",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}