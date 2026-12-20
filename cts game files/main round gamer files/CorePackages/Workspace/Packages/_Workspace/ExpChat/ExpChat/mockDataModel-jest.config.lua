-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat["mockDataModel-jest.config"]
-- Decompile time: 0.89 ms

local Parent_2 = script.Parent.Parent
local JestConfigs = require(Parent_2.Dev.JestConfigs)

return {
    displayName = "ExpChat-MockDataModel",
    mockDataModel = true,
    testMatch = {
        "**/GetChatModerationStore/**/*.test",
        "**/GetUserChatSettingsStore/**/*.test",
        "**/useDictationAudioPipeline.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}