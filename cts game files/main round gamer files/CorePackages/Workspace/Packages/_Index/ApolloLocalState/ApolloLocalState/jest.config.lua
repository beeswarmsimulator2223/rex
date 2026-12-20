-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState["jest.config"]
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("ApolloLocalState")).Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ApolloLocalState",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}