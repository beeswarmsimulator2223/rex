-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageGate.PageGate["jest.config"]
-- Decompile time: 0.52 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PageGate",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}