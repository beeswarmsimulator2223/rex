-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.MockableProxyServices.MockableProxyServices["jest.config"]
-- Decompile time: 0.74 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "MockableProxyServices",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}