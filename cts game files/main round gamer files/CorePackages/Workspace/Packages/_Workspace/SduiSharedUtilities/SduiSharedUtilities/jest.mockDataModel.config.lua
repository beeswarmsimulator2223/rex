-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities["jest.mockDataModel.config"]
-- Decompile time: 0.90 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SduiSharedUtilities-MockDataModel",
    mockDataModel = true,
    testMatch = {
        "**/SduiImagePreload.test",
        "**/SduiPageAnalytics.test",
        "**/createSduiApiStore.test",
        "**/captureScreenshotToShareableFileAsync.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}