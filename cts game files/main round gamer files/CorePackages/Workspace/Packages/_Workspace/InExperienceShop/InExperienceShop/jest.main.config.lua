-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop["jest.main.config"]
-- Decompile time: 1.07 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "InExperienceShop",
    testMatch = {"**/*.test"},
    testPathIgnorePatterns = {
        "/Mocks/",
        "/Api/",
        "/Stores/",
        "whenJoinSettles",
        "initShopGlobalIcon",
        "useCloseOnCoreMenu",
        "submitFreeTrialMenuBadge",
        "submitFreeTrialTooltips",
        "submitFreeTrialTopBarChip",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.ErrorLogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}