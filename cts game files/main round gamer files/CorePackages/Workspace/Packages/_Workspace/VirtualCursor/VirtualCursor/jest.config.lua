-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursor.VirtualCursor["jest.config"]
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "VirtualCursor",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}