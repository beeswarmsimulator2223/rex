-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsTypes.MomentsTypes["jest.config"]
-- Decompile time: 0.35 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "MomentsTypes",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}