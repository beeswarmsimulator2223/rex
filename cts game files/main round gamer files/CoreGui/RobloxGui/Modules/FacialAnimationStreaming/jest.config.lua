-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming["jest.config"]
-- Decompile time: 0.70 ms

local CorePackages = game:GetService("CorePackages")
return {
    displayName = "FacialAnimationStreaming",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        (require(CorePackages.Workspace.Packages.JestConfigs)).setupFiles.createPromiseRejectionHandler(10, 10),
    },
}