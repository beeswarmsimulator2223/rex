-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EconomyCommonCoreScriptHooks.EconomyCommonCoreScriptHooks["jest.config"]
-- Decompile time: 0.41 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "EconomyCommonCoreScriptHooks",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}