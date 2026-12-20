-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting["jest.main.config"]
-- Decompile time: 0.89 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)
local extendExpectations = Parent_2.extendExpectations

return {
    displayName = "GenericAbuseReporting",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {"analyticsService"},
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.ErrorLogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        extendExpectations,
        JestConfigs.setupFiles.RetryTimes,
    },
}