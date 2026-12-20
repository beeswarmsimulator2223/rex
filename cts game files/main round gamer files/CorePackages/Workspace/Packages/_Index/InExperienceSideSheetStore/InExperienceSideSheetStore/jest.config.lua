-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore["jest.config"]
-- Decompile time: 0.51 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InExperienceSideSheetStore",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}