-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt["jest.mockDataModel.config"]
-- Decompile time: 1.43 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "PurchasePrompt-MockDataModel",
    mockDataModel = true,
    testMatch = {
        "**/launchRobuxPackagePurchase.test",
        "**/NativePurchaseFinishedConnector.test",
        "**/NativePurchaseFinishedConnectorFlagOff.test",
        "**/Network.getPlayerOwns.test",
        "**/Network.engineGcsChallengeHandling.test",
        "**/Network.engineGcsChallengeHandlingRentalAndDeepLinkOff.test",
        "**/ProductPurchaseContainerGameplayPaused.test",
        "**/ProductPurchaseContainerDidMount.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
    coveragePathIgnorePatterns = {"Localization/Locales/.*%.lua$"},
}