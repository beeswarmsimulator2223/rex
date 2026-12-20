-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ReactionsUserList.ReactionsUserList["jest.config"]
-- Decompile time: 0.76 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ReactionsUserList",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}