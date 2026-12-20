-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageSessionRodux.PageSessionRodux["jest.config"]
-- Decompile time: 0.89 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PageSessionRodux",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}