-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DebugPanel.DebugPanel["jest.config"]
-- Decompile time: 0.41 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "DebugPanel",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}