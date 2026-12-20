-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileCard.ProfileCard["jest.config"]
-- Decompile time: 0.57 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ProfileCard",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}