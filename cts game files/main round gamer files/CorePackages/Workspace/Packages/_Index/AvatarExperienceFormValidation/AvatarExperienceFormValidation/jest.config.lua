-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceFormValidation.AvatarExperienceFormValidation["jest.config"]
-- Decompile time: 0.61 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AvatarExperienceFormValidation",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}