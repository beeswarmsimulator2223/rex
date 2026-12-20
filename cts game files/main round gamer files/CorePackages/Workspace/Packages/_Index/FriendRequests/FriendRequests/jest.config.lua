-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendRequests.FriendRequests["jest.config"]
-- Decompile time: 0.67 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "FriendRequests",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}