-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading["jest.mockDataModel.config"]
-- Decompile time: 0.92 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "ProgressLoading-MockDataModel",
    mockDataModel = true,
    testMatch = {
        "**/LoadingScreenMilestones/**/*.test",
        "**/RatingDisplay/RejoinHistory.test",
        "**/createJoiningUniverseId.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}