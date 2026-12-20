-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SiteMessageStore.SiteMessageStore["jest.config"]
-- Decompile time: 0.36 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    mockDataModel = true,
    displayName = "SiteMessageStore",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
    },
}