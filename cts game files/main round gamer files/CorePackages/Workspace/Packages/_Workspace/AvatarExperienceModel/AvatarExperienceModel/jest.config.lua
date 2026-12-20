-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceModel.AvatarExperienceModel["jest.config"]
-- Decompile time: 2.17 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AvatarExperienceModel",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}