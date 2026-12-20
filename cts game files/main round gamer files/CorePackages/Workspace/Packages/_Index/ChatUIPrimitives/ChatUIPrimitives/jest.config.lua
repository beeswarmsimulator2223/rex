-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives["jest.config"]
-- Decompile time: 0.39 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ChatUIPrimitives",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
        Parent_2.TestHelpers.collisionMatchersSetup,
    },
}