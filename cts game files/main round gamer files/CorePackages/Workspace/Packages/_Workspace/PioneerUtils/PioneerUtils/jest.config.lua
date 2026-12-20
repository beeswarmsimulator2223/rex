-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PioneerUtils.PioneerUtils["jest.config"]
-- Decompile time: 0.81 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PioneerUtils",
    mockDataModel = true,
    setupFilesAfterEnv = {JestConfigs.setupFiles.LogHandler, JestConfigs.setupFiles.RetryTimes},
}