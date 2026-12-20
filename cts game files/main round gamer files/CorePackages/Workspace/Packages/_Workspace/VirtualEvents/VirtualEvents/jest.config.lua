-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents["jest.config"]
-- Decompile time: 0.81 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local JestConfigs = require(VirtualEvents.Parent.Dev.JestConfigs)

return {
    displayName = "VirtualEvents",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}