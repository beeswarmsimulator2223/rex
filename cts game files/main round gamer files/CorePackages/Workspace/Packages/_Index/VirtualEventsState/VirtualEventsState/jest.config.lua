-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VirtualEventsState.VirtualEventsState["jest.config"]
-- Decompile time: 0.76 ms

local VirtualEventsState = script:FindFirstAncestor("VirtualEventsState")
local JestConfigs = require(VirtualEventsState.Parent.Dev.JestConfigs)

return {
    displayName = "VirtualEventsState",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}