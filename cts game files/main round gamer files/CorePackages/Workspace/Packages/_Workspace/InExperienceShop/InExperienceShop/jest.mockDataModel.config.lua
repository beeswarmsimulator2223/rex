-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop["jest.mockDataModel.config"]
-- Decompile time: 0.96 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InExperienceShop-MockDataModel",
    mockDataModel = true,
    testMatch = {
        "**/Mocks/**/*.test",
        "**/Mocks/*.test",
        "**/Api/**/*.test",
        "**/Api/*.test",
        "**/Stores/**/*.test",
        "**/Stores/*.test",
        "**/Internal/whenJoinSettles.test",
        "**/Hooks/useCloseOnCoreMenu.test",
        "**/initShopGlobalIcon.test",
        "**/submitFreeTrialMenuBadge.test",
        "**/submitFreeTrialTooltips.test",
        "**/submitFreeTrialTopBarChip.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}