-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel["jest.mockDataModel.config"]
-- Decompile time: 0.56 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "FlyoutSidePanel-MockDataModel",
    mockDataModel = true,
    testMatch = {"**/FlyoutTooltipManager.test"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}