-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppHeaderBar.AppHeaderBar["jest.config"]
-- Decompile time: 5.61 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AppHeaderBar",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}