-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground["jest.mockDataModel.config"]
-- Decompile time: 0.47 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "EditProfileBackground-MockDataModel",
    mockDataModel = true,
    testMatch = {
        "**/AvatarModelPrefetch.test",
        "**/DisplayBackground.test",
        "**/DisplayBackgroundSeamlessOnly.test",
        "**/EditProfileBackgroundPage.test",
        "**/StandInAvatar.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        script.Parent.TestHelpers.collisionMatcherSetup,
        JestConfigs.setupFiles.RetryTimes,
    },
}