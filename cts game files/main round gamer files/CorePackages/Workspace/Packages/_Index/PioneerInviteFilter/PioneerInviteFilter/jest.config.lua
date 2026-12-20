-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PioneerInviteFilter.PioneerInviteFilter["jest.config"]
-- Decompile time: 1.01 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PioneerInviteFilter",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}