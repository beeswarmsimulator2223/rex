-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperimentLayers.ExperimentLayers["jest.config"]
-- Decompile time: 1.13 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ExperimentLayers",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}