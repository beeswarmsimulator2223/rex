-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserAccessStore.UserAccessStore["jest.config"]
-- Decompile time: 0.80 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    mockDataModel = true,
    displayName = "UserAccessStore",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}