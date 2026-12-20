-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SnapScroll.SnapScroll["jest.config"]
-- Decompile time: 0.56 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SnapScroll",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}