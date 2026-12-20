-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style["jest.config"]
-- Decompile time: 0.51 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "Style",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.RetryTimes,
    },
}