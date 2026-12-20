-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StartupStore.StartupStore["jest.config"]
-- Decompile time: 0.52 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    mockDataModel = true,
    displayName = "StartupStore",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}