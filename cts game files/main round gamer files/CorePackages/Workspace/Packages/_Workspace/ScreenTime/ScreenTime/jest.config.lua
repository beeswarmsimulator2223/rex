-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ScreenTime.ScreenTime["jest.config"]
-- Decompile time: 0.82 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "Screentime",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}