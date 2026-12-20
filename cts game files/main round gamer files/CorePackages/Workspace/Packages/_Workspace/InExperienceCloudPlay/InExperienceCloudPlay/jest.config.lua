-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay["jest.config"]
-- Decompile time: 1.06 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InExperienceCloudPlay",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}