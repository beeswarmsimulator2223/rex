-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui["jest.config"]
-- Decompile time: 0.49 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "GroupPeekSdui",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}