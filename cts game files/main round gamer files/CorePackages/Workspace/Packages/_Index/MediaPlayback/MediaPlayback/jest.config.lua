-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback["jest.config"]
-- Decompile time: 0.63 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "MediaPlayback",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}