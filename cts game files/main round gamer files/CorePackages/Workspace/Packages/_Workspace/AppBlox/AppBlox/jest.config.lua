-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox["jest.config"]
-- Decompile time: 0.79 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AppBlox",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.ErrorLogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}