-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter["jest.config"]
-- Decompile time: 0.83 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ContactImporter",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        Parent_2.TestHelpers.NetworkImplHandler,
        JestConfigs.setupFiles.RemoveLeakedScreenGuis,
        JestConfigs.setupFiles.RetryTimes,
    },
}