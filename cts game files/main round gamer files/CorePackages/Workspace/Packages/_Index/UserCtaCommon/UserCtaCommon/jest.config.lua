-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserCtaCommon.UserCtaCommon["jest.config"]
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "UserCtaCommon",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}