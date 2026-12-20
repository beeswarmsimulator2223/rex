-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText["jest.config"]
-- Decompile time: 0.35 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InlineRichText",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}