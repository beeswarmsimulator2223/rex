-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicContentsRodux.TopicContentsRodux["jest.config"]
-- Decompile time: 0.86 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "TopicContentsRodux",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}