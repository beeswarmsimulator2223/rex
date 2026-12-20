-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerIconInfoStore.PlayerIconInfoStore["jest.config"]
-- Decompile time: 1.17 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PlayerIconInfoStore",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}