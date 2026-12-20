-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TTINavigationTracking.TTINavigationTracking["jest.config"]
-- Decompile time: 0.70 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "TTINavigationTracking",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}