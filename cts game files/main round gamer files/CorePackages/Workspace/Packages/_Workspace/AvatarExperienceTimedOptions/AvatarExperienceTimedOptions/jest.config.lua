-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions["jest.config"]
-- Decompile time: 0.88 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "AvatarExperienceTimedOptions",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}