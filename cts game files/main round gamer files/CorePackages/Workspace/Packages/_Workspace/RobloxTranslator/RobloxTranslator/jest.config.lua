-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxTranslator.RobloxTranslator["jest.config"]
-- Decompile time: 1.61 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "RobloxTranslator",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(10, 10),
        JestConfigs.setupFiles.RetryTimes,
    },
}