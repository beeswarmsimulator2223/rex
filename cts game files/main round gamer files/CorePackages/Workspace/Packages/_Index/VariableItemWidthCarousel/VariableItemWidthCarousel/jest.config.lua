-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VariableItemWidthCarousel.VariableItemWidthCarousel["jest.config"]
-- Decompile time: 1.32 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "VariableItemWidthCarousel",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}