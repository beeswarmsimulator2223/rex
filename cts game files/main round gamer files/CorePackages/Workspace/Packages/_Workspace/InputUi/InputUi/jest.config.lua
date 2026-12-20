-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InputUi.InputUi["jest.config"]
-- Decompile time: 0.96 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InputUi",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}