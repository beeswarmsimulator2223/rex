-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsErrorBoundary.CoreScriptsErrorBoundary["jest.config"]
-- Decompile time: 0.59 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "CoreScriptsErrorBoundary",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}