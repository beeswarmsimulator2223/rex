-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay["jest.config"]
-- Decompile time: 1.48 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PopLatencyOverlay",
    setupFilesAfterEnv = {JestConfigs.setupFiles.LogHandler, JestConfigs.setupFiles.RetryTimes},
}