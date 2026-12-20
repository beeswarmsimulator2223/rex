-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatMute.ChatMute["jest.config"]
-- Decompile time: 0.38 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ChatMute",
    mockDataModel = true,
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}