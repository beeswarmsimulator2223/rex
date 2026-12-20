-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicInfosRodux.TopicInfosRodux["jest.config"]
-- Decompile time: 1.19 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "TopicInfosRodux",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}