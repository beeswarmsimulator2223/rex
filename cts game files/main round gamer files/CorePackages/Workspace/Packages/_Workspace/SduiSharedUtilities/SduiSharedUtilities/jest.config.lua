-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities["jest.config"]
-- Decompile time: 0.86 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SduiSharedUtilities",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {
        "SduiImagePreload.test",
        "SduiPageAnalytics.test",
        "createSduiApiStore.test",
        "captureScreenshotToShareableFileAsync.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}