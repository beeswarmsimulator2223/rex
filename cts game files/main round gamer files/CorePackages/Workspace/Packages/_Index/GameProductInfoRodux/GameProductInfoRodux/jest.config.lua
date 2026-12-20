-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameProductInfoRodux.GameProductInfoRodux["jest.config"]
-- Decompile time: 0.77 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "GameProductInfoRodux",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}