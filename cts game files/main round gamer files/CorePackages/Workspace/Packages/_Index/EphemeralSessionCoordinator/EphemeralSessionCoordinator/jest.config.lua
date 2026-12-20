-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EphemeralSessionCoordinator.EphemeralSessionCoordinator["jest.config"]
-- Decompile time: 0.48 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "EphemeralSessionCoordinator",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}