-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatJoinIntent.ExpChatJoinIntent["jest.config"]
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ExpChatJoinIntent",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {JestConfigs.setupFiles.LogHandler, JestConfigs.setupFiles.RetryTimes},
}