-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GuiObjectUtils.GuiObjectUtils["jest.config"]
-- Decompile time: 1.73 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "GuiObjectUtils",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}