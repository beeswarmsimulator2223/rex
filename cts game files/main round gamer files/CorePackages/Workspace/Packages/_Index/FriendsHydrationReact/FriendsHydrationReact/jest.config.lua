-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsHydrationReact.FriendsHydrationReact["jest.config"]
-- Decompile time: 0.41 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "FriendsHydrationReact",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}