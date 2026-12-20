-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt["jest.main.config"]
-- Decompile time: 1.14 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PurchasePrompt",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {
        "launchRobuxPackagePurchase",
        "NativePurchaseFinishedConnector",
        "Network.getPlayerOwns.test",
        "Network.engineGcsChallengeHandling",
        "ProductPurchaseContainerGameplayPaused",
        "ProductPurchaseContainerDidMount",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
    coveragePathIgnorePatterns = {"Localization/Locales/.*%.lua$"},
}