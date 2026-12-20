-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript["jest.config"]
-- Decompile time: 2.01 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ExperienceLoadingScript",
    setupFilesAfterEnv = {
        Parent_2.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}