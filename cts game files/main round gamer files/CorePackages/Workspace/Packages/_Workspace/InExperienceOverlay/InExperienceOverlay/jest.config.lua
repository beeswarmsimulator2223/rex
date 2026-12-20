-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOverlay.InExperienceOverlay["jest.config"]
-- Decompile time: 0.72 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InExperienceOverlay",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}