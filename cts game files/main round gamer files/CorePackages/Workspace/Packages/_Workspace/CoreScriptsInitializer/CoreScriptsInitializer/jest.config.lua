-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsInitializer.CoreScriptsInitializer["jest.config"]
-- Decompile time: 0.81 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "CoreScriptsInitializer",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}