-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DevShell.DevShell["jest.config"]
-- Decompile time: 0.38 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "DevShell",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}