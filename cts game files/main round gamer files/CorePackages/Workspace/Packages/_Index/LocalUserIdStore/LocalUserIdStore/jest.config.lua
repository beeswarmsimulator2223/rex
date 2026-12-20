-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.LocalUserIdStore.LocalUserIdStore["jest.config"]
-- Decompile time: 0.97 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "LocalUserIdStore",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}