-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DeviceOrientationRodux.DeviceOrientationRodux["jest.config"]
-- Decompile time: 0.90 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "DeviceOrientationRodux",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}