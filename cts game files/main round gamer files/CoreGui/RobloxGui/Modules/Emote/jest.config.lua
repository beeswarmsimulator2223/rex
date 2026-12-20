-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Emote["jest.config"]
-- Decompile time: 0.50 ms

local CorePackages = game:GetService("CorePackages")
return {
    displayName = "Emote",
    testMatch = {"**/*.test"},
    setupFilesAfterEnv = {
        (require(CorePackages.Workspace.Packages.JestConfigs)).setupFiles.createPromiseRejectionHandler(10, 10),
    },
}