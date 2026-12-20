-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialBlockingModal.SocialBlockingModal["jest.config"]
-- Decompile time: 0.50 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SocialBlockingModal",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RemoveLeakedScreenGuis,
        JestConfigs.setupFiles.RetryTimes,
    },
}