-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredAdViewability.SponsoredAdViewability["jest.config"]
-- Decompile time: 0.47 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "SponsoredAdViewability",
    mockDataModel = true,
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}