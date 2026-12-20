-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DeviceOrientationStore.DeviceOrientationStore["jest.config"]
-- Decompile time: 0.68 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    mockDataModel = true,
    displayName = "DeviceOrientationStore",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}