-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils["jest.config"]
-- Decompile time: 0.69 ms

_G.__TESTEZ_RUNNING_TEST__ = true
local Parent_2 = script.Parent.Parent
local JestConfigs = require(Parent_2.Dev.JestConfigs)

return {
    displayName = "FocusNavigationUtils",
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}