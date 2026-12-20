-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceClickout.InExperienceClickout["jest.config"]
-- Decompile time: 0.65 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InExperienceClickout",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}