-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer["jest.config"]
-- Decompile time: 0.80 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InterstitialAdPlayer",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}