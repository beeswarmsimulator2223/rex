-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR["jest.config"]
-- Decompile time: 0.43 ms

local CorePackages = game:GetService("CorePackages")
return {
    displayName = "VR",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        (require(CorePackages.Workspace.Packages.JestConfigs)).setupFiles.createPromiseRejectionHandler(10, 10),
    },
}