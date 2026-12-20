-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataModelStreaming.DataModelStreaming["jest.config"]
-- Decompile time: 0.66 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "DataModelStreaming",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}