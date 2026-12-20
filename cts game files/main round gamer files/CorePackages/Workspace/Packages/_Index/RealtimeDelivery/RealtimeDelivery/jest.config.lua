-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RealtimeDelivery.RealtimeDelivery["jest.config"]
-- Decompile time: 0.47 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "RealtimeDelivery",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}