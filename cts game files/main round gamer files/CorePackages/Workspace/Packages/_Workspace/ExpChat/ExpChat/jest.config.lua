-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat["jest.config"]
-- Decompile time: 1.30 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)
local setupJest = script.Parent.setupJest

return {
    displayName = "ExpChat",
    mockDataModel = false,
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {"GetChatModerationStore", "GetUserChatSettingsStore", "useDictationAudioPipeline.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.ErrorLogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
        setupJest,
    },
}