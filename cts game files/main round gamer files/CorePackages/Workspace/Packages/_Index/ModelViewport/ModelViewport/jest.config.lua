-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport["jest.config"]
-- Decompile time: 0.54 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ModelViewport",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}