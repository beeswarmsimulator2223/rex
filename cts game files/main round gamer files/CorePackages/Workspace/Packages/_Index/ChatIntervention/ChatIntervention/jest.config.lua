-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatIntervention.ChatIntervention["jest.config"]
-- Decompile time: 0.64 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ChatIntervention",
    passWithNoTests = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}