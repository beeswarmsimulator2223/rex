-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBarStore.AppShortcutBarStore["jest.config"]
-- Decompile time: 0.46 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AppShortcutBarStore",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}