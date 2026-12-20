-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCompatibility.VrCompatibility["jest.config"]
-- Decompile time: 1.09 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "VrCompatibility",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}