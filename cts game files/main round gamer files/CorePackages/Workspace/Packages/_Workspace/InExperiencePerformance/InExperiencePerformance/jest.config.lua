-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperiencePerformance.InExperiencePerformance["jest.config"]
-- Decompile time: 1.01 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InExperiencePerformance",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}