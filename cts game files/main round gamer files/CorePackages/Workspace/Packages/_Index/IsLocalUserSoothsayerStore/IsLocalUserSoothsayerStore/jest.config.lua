-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IsLocalUserSoothsayerStore.IsLocalUserSoothsayerStore["jest.config"]
-- Decompile time: 0.39 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    mockDataModel = true,
    displayName = "IsLocalUserSoothsayerStore",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}